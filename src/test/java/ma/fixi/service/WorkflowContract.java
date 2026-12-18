package ma.fixi.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.File;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.time.LocalDate;
import java.util.List;
import ma.fixi.dto.ArtisanProfileForm;
import ma.fixi.dto.ArtisanSearchCriteria;
import ma.fixi.dto.NewRequestForm;
import ma.fixi.dto.QuoteForm;
import ma.fixi.model.ArtisanDocument;
import ma.fixi.model.City;
import ma.fixi.model.Quote;
import ma.fixi.model.QuoteLine;
import ma.fixi.model.RequestDetails;
import ma.fixi.model.RequestStatus;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.TimeOff;
import ma.fixi.model.Trade;
import ma.fixi.model.Urgency;
import ma.fixi.model.VerificationStatus;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/** Parcours complet d'une demande : mêmes règles pour les services MySQL et fictifs. */
public abstract class WorkflowContract {

    private static final String CLIENT = "u-client-sarah";
    private static final String ARTISAN = "u-art-ahmed";
    private static final String OTHER = "u-art-hicham";
    /** Chaque test travaille sur sa propre semaine, loin des données de départ. */
    private static int week = 10;

    /** Installe les services à tester dans {@link Services}. */
    protected abstract void install();

    @BeforeEach
    void setUp() {
        install();
        week++;
    }

    private static LocalDate day() {
        return LocalDate.now().plusWeeks(week);
    }

    private static String newRequest() {
        Trade trade = Services.trades().findActive().stream().filter(t -> t.getNameFr().equals("Plomberie")).findFirst().orElseThrow();
        City city = Services.cities().findActive().stream().filter(c -> c.getNameFr().equals("Rabat")).findFirst().orElseThrow();
        return Services.requests().create(CLIENT, new NewRequestForm("Test fuite " + week, trade, "Une fuite à réparer.", city, null,
                new BigDecimal("500"), day(), Urgency.NORMAL, List.of(), ARTISAN)).getId();
    }

    private static QuoteForm quote(String price) {
        return new QuoteForm(List.of(new QuoteLine("Main-d'œuvre", new BigDecimal("2"), new BigDecimal(price)),
                new QuoteLine("Pièces", BigDecimal.ONE, new BigDecimal("50.50"))), 1, "Garantie 1 an");
    }

    private static ServiceRequest request(String id) {
        return Services.requests().findByClient(CLIENT).stream().filter(r -> r.getId().equals(id)).findFirst().orElseThrow();
    }

    private static void refused(org.junit.jupiter.api.function.Executable action) {
        assertNotNull(assertThrows(ServiceException.class, action).getMessage());
    }

    private static String acceptedRequest() {
        String id = newRequest();
        Services.quotes().send(ARTISAN, id, quote("100"));
        Services.quotes().accept(CLIENT, Services.quotes().findDetails(id).quotes().get(0).id());
        return id;
    }

    @Test
    void fullJourneyFromQuoteToReview() {
        String id = newRequest();
        refused(() -> Services.quotes().send(OTHER, id, quote("10")));
        refused(() -> Services.quotes().send(ARTISAN, id, new QuoteForm(List.of(), 1, null)));

        Services.quotes().send(ARTISAN, id, quote("100"));
        assertEquals(RequestStatus.QUOTE_RECEIVED, request(id).getStatus());
        assertEquals(1, request(id).getQuoteCount());
        assertTrue(Services.requests().findIncomingForArtisan(ARTISAN).stream().noneMatch(r -> r.getId().equals(id)));
        assertTrue(Services.quotes().findOpenByArtisan(ARTISAN).stream().anyMatch(q -> q.request().getId().equals(id)));

        // Révision : la version 1 reste consultable.
        Services.quotes().send(ARTISAN, id, quote("120"));
        Quote q = Services.quotes().findDetails(id).quotes().get(0);
        assertEquals(2, q.versions().size());
        assertEquals(0, new BigDecimal("290.50").compareTo(q.current().total()));
        assertEquals(2, q.current().lines().size());

        refused(() -> Services.quotes().accept("u-inconnu", q.id()));
        Services.quotes().accept(CLIENT, q.id());
        ServiceRequest accepted = request(id);
        assertEquals(RequestStatus.QUOTE_ACCEPTED, accepted.getStatus());
        assertEquals(ARTISAN, accepted.getAssignedArtisan().getId());
        refused(() -> Services.quotes().accept(CLIENT, q.id()));
        refused(() -> Services.quotes().send(ARTISAN, id, quote("90")));

        refused(() -> Services.agenda().startWork(ARTISAN, id));
        Services.agenda().schedule(ARTISAN, id, day().atTime(9, 0), day().atTime(11, 0));
        Services.agenda().schedule(ARTISAN, id, day().atTime(10, 0), day().atTime(12, 0));
        assertEquals(1, Services.agenda().findAppointments(ARTISAN, day(), day()).size());
        Services.agenda().startWork(ARTISAN, id);

        Services.quotes().proposeAmendment(ARTISAN, id, "Tuyau supplémentaire", new BigDecimal("100"));
        refused(() -> Services.quotes().proposeAmendment(ARTISAN, id, "Encore", BigDecimal.TEN));
        refused(() -> Services.agenda().finishWork(ARTISAN, id));
        Services.quotes().decideAmendment(CLIENT, Services.quotes().findDetails(id).pendingAmendment().id(), true);
        assertEquals(0, new BigDecimal("390.50").compareTo(request(id).getAcceptedQuoteTotal()));
        refused(() -> Services.quotes().proposeAmendment(ARTISAN, id, "Remise", new BigDecimal("-390.50")));

        refused(() -> Services.quotes().issueInvoice(ARTISAN, id));
        Services.agenda().finishWork(ARTISAN, id);
        Services.requests().confirmCompletion(id);
        String number = Services.quotes().issueInvoice(ARTISAN, id).number();
        assertEquals(number, Services.quotes().issueInvoice(ARTISAN, id).number());

        int reviews = Services.artisans().findById(ARTISAN).orElseThrow().getReviewCount();
        refused(() -> Services.requests().review(CLIENT, id, 6, null));
        Services.requests().review(CLIENT, id, 5, "Très bien");
        assertEquals(RequestStatus.CLOSED, request(id).getStatus());
        assertEquals(reviews + 1, Services.artisans().findById(ARTISAN).orElseThrow().getReviewCount());
        refused(() -> Services.requests().review(CLIENT, id, 5, null));

        RequestDetails d = Services.quotes().findDetails(id);
        assertEquals(0, new BigDecimal("390.50").compareTo(d.invoice().total()));
        assertTrue(Services.notifications().countUnread(CLIENT) > 0);
        Services.notifications().markAllRead(CLIENT);
        assertEquals(0, Services.notifications().countUnread(CLIENT));
    }

    @Test
    void refusingTheOnlyQuoteReopensTheRequest() {
        String id = newRequest();
        Services.quotes().send(ARTISAN, id, quote("100"));
        Services.quotes().refuse(CLIENT, Services.quotes().findDetails(id).quotes().get(0).id());
        assertEquals(RequestStatus.SENT, request(id).getStatus());
        Services.quotes().send(ARTISAN, id, quote("80"));
        assertEquals(RequestStatus.QUOTE_RECEIVED, request(id).getStatus());
    }

    @Test
    void agendaRefusesOverlapsAndTimeOff() {
        String first = acceptedRequest();
        String second = acceptedRequest();
        LocalDate d = day();
        Services.agenda().schedule(ARTISAN, first, d.atTime(9, 0), d.atTime(12, 0));
        refused(() -> Services.agenda().schedule(ARTISAN, second, d.atTime(11, 0), d.atTime(13, 0)));
        refused(() -> Services.agenda().schedule(ARTISAN, second, d.atTime(13, 0), d.atTime(13, 0)));
        refused(() -> Services.agenda().schedule(OTHER, second, d.atTime(15, 0), d.atTime(16, 0)));
        refused(() -> Services.agenda().addTimeOff(ARTISAN, d, d.plusDays(1), null));
        Services.agenda().schedule(ARTISAN, second, d.atTime(12, 0), d.atTime(13, 0));

        Services.agenda().addTimeOff(ARTISAN, d.plusDays(2), d.plusDays(3), "Congés");
        refused(() -> Services.agenda().schedule(ARTISAN, second, d.plusDays(3).atTime(9, 0), d.plusDays(3).atTime(10, 0)));
        TimeOff off = Services.agenda().findTimeOff(ARTISAN).stream().filter(t -> t.covers(d.plusDays(2))).findFirst().orElseThrow();
        Services.agenda().removeTimeOff(ARTISAN, off.id());
        assertFalse(Services.agenda().findTimeOff(ARTISAN).contains(off));

        // Annulation : le créneau est libéré.
        Services.requests().cancel(first);
        assertNull(Services.quotes().findDetails(first).appointment());
    }

    @Test
    void verificationControlsWhoIsVisible() throws Exception {
        refused(() -> Services.verification().decide(OTHER, VerificationStatus.SUSPENDED, " "));
        Services.verification().decide(OTHER, VerificationStatus.SUSPENDED, "Assurance expirée");
        assertTrue(visible().stream().noneMatch(OTHER::equals));
        Services.verification().decide(OTHER, VerificationStatus.VERIFIED, null);
        assertTrue(visible().stream().anyMatch(OTHER::equals));

        Services.verification().decide(OTHER, VerificationStatus.REJECTED, "Document illisible");
        File file = Files.writeString(Files.createTempFile("piece", ".pdf"), "test").toFile();
        Services.verification().addDocument(OTHER, ArtisanDocument.Type.IDENTITY, file);
        var app = Services.verification().find(OTHER).orElseThrow();
        assertEquals(VerificationStatus.PENDING, app.status());
        assertTrue(Files.exists(app.document(ArtisanDocument.Type.IDENTITY).path()));
        Services.verification().decide(OTHER, VerificationStatus.VERIFIED, null);
    }

    private static List<String> visible() {
        return Services.artisans().search(new ArtisanSearchCriteria("", null, null, 0, null, false, null)).stream()
                .map(a -> a.getId()).toList();
    }

    @Test
    void artisanEditsProfile() {
        Trade trade = Services.trades().findActive().get(0);
        List<City> cities = Services.cities().findActive();
        Services.artisans().updateProfile(OTHER, new ArtisanProfileForm(trade, cities.get(0), 12, new BigDecimal("210"),
                "Présentation", List.of(cities.get(1))));
        var a = Services.artisans().findById(OTHER).orElseThrow();
        assertEquals(trade, a.getTrade());
        assertEquals(cities.get(0), a.getCity());
        assertEquals(12, a.getYearsOfExperience());
        assertEquals(0, new BigDecimal("210").compareTo(a.getPriceFrom()));
        assertTrue(a.getCoveredAreas().contains(cities.get(1).getNameFr()));
    }

    @Test
    void citiesCrud() {
        City c = new City(null, "Ville test", "مدينة", 33.5, -7.6);
        City saved = Services.cities().save(c);
        assertNotNull(saved.getId());
        refused(() -> Services.cities().save(new City(null, "ville TEST", "x", 1, 1)));
        saved.setActive(false);
        Services.cities().save(saved);
        assertFalse(Services.cities().findActive().contains(saved));
        assertTrue(Services.cities().findAll().contains(saved));
        Services.cities().delete(saved.getId());
        assertFalse(Services.cities().findAll().contains(saved));
        City rabat = Services.cities().findAll().stream().filter(x -> x.getNameFr().equals("Rabat")).findFirst().orElseThrow();
        refused(() -> Services.cities().delete(rabat.getId()));
    }

    @Test
    void operatorSeesEveryRequest() {
        assertFalse(Services.analytics().load().records().isEmpty());
        assertFalse(Services.analytics().load().cities().isEmpty());
    }

    @Test
    void messageWithFile() throws Exception {
        File file = Files.writeString(Files.createTempFile("photo", ".png"), "x").toFile();
        var conversation = Services.messages().openWithArtisan(CLIENT, ARTISAN);
        Services.messages().sendFile(conversation.getId(), CLIENT, "", file);
        var messages = Services.messages().findMessages(conversation.getId(), ARTISAN);
        assertTrue(Files.exists(messages.get(messages.size() - 1).getAttachmentPath()));
    }
}
