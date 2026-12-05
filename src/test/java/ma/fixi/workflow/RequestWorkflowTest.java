package ma.fixi.workflow;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import ma.fixi.dto.ArtisanSearchCriteria;
import ma.fixi.dto.NewRequestForm;
import ma.fixi.model.Artisan;
import ma.fixi.model.Conversation;
import ma.fixi.model.RequestStatus;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.Trade;
import ma.fixi.model.Urgency;
import ma.fixi.model.User;
import ma.fixi.service.ServiceException;
import ma.fixi.service.mock.MockArtisanService;
import ma.fixi.service.mock.MockAuthService;
import ma.fixi.service.mock.MockCityService;
import ma.fixi.service.mock.MockMessageService;
import ma.fixi.service.mock.MockRequestService;
import ma.fixi.service.mock.MockStore;
import ma.fixi.service.mock.MockTradeService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Parcours métier complets, de bout en bout, sur les services fictifs :
 * demande client → réception artisan → devis → suivi d'intervention → validation.
 *
 * <p>Le README §16.3 demande de valider « Connexion → Demande → Devis → Acceptation → Intervention →
 * Clôture → Avis ». Les services actuels n'exposent pas encore d'opérations de devis ni de planification
 * (voir {@link #requestServiceExposesQuoteOperations()}) : ces étapes sont donc vérifiées à travers les
 * données de démonstration et les règles de statut, en attendant l'API correspondante.</p>
 */
class RequestWorkflowTest {

    private MockStore store;
    private MockAuthService auth;
    private MockRequestService requests;
    private MockArtisanService artisans;
    private MockMessageService messages;
    private MockTradeService trades;
    private MockCityService cities;

    @BeforeEach
    void setUp() {
        store = new MockStore();
        auth = new MockAuthService(store);
        requests = new MockRequestService(store);
        artisans = new MockArtisanService(store);
        messages = new MockMessageService(store);
        trades = new MockTradeService(store);
        cities = new MockCityService(store);
    }

    private ServiceRequest seeded(RequestStatus status) {
        return requests.findByClient(MockStore.CLIENT_ID).stream()
                .filter(r -> r.getStatus() == status).findFirst().orElseThrow();
    }

    // ------------------------------------------------------------------ parcours client

    @Test
    @DisplayName("Parcours client : connexion → recherche d'artisan → contact → demande → changement de date → annulation")
    void clientJourney() {
        User client = auth.login("client@fixi.ma", MockStore.DEMO_PASSWORD);
        assertEquals(MockStore.CLIENT_ID, client.getId());

        Trade plomberie = trades.findActive().stream().filter(t -> t.getNameFr().equals("Plomberie"))
                .findFirst().orElseThrow();
        var rabat = cities.findActive().stream().filter(c -> c.getNameFr().equals("Rabat")).findFirst().orElseThrow();
        List<Artisan> found = artisans.search(
                new ArtisanSearchCriteria(null, plomberie, rabat, 0, null, true, ArtisanSearchCriteria.Sort.RATING));
        assertEquals(1, found.size());
        Artisan ahmed = found.get(0);

        Conversation conversation = messages.openWithArtisan(client.getId(), ahmed.getId());
        assertNotNull(messages.send(conversation.getId(), client.getId(), "Bonjour, êtes-vous disponible ?", null));

        NewRequestForm form = new NewRequestForm("Fuite sous l'évier", plomberie, "Le siphon fuit.", rabat,
                "5 avenue Hassan II", new BigDecimal("400"), LocalDate.now().plusDays(2), Urgency.NORMAL, List.of(),
                ahmed.getId());
        ServiceRequest created = requests.create(client.getId(), form);
        assertEquals(RequestStatus.SENT, created.getStatus());
        assertEquals(created.getId(), requests.findByClient(client.getId()).get(0).getId());

        LocalDate newDate = LocalDate.now().plusDays(7);
        assertEquals(newDate, requests.changePreferredDate(created.getId(), newDate).getPreferredDate());

        assertEquals(RequestStatus.CANCELLED, requests.cancel(created.getId()).getStatus());
        assertThrows(ServiceException.class, () -> requests.cancel(created.getId()));
        assertThrows(ServiceException.class, () -> requests.changePreferredDate(created.getId(), newDate));
        assertThrows(ServiceException.class, () -> requests.confirmCompletion(created.getId()));
    }

    // ------------------------------------------------------------------ parcours artisan

    @Test
    @DisplayName("Parcours artisan : connexion → demandes reçues → refus d'une demande → tableau de bord à jour")
    void artisanJourney() {
        User artisan = auth.login("artisan@fixi.ma", MockStore.DEMO_PASSWORD);
        assertEquals(3, artisans.getStats(artisan.getId()).getNewRequests());

        List<ServiceRequest> incoming = requests.findIncomingForArtisan(artisan.getId());
        assertEquals(3, incoming.size());
        assertTrue(incoming.stream().allMatch(r -> r.getStatus() == RequestStatus.SENT));

        requests.decline(artisan.getId(), incoming.get(0).getId());

        assertEquals(2, requests.findIncomingForArtisan(artisan.getId()).size());
        assertEquals(2, artisans.getStats(artisan.getId()).getNewRequests());
    }

    // ------------------------------------------------------------------ sélection de devis

    @Test
    @DisplayName("Sélection de devis : demande avec plusieurs devis reçus, pas encore d'artisan retenu")
    void requestWithQuotesHasNoAssignedArtisanYet() {
        ServiceRequest r = seeded(RequestStatus.QUOTE_RECEIVED);
        assertTrue(r.getQuoteCount() >= 2, "plusieurs devis à comparer");
        assertNull(r.getAssignedArtisan());
        assertNull(r.getAcceptedQuoteTotal());
        assertTrue(r.getStatus().canBeCancelledByClient(), "le client peut encore refuser / annuler");
        assertTrue(r.getStatus().canChangeDate());
    }

    @Test
    @DisplayName("Sélection de devis : tout statut à partir de « devis accepté » a un artisan et un montant retenus")
    void acceptedQuoteImpliesAssignedArtisanAndTotal() {
        List<RequestStatus> afterAcceptance = List.of(RequestStatus.QUOTE_ACCEPTED, RequestStatus.SCHEDULED,
                RequestStatus.IN_PROGRESS, RequestStatus.DONE_BY_ARTISAN, RequestStatus.VALIDATED,
                RequestStatus.CLOSED);
        for (ServiceRequest r : requests.findByClient(MockStore.CLIENT_ID)) {
            if (afterAcceptance.contains(r.getStatus())) {
                assertNotNull(r.getAssignedArtisan(), r.getReference() + " : artisan retenu manquant");
                assertNotNull(r.getAcceptedQuoteTotal(), r.getReference() + " : montant du devis manquant");
                assertTrue(r.getAcceptedQuoteTotal().signum() > 0, r.getReference() + " : montant nul");
            }
        }
    }

    @Test
    @DisplayName("Sélection de devis : une demande tout juste envoyée n'a ni devis ni artisan retenu")
    void sentRequestHasNoQuote() {
        ServiceRequest r = seeded(RequestStatus.SENT);
        assertEquals(0, r.getQuoteCount());
        assertNull(r.getAssignedArtisan());
    }

    // ------------------------------------------------------------------ suivi d'intervention

    @Test
    @DisplayName("Suivi d'intervention : planifiée → modifiable ; en cours → plus d'annulation ni de changement de date")
    void interventionLockedOnceStarted() {
        ServiceRequest scheduled = seeded(RequestStatus.SCHEDULED);
        assertTrue(scheduled.getStatus().canBeCancelledByClient());
        assertNotNull(scheduled.getAssignedArtisan());

        ServiceRequest inProgress = seeded(RequestStatus.IN_PROGRESS);
        assertThrows(ServiceException.class, () -> requests.cancel(inProgress.getId()));
        assertThrows(ServiceException.class,
                () -> requests.changePreferredDate(inProgress.getId(), LocalDate.now().plusDays(3)));
        assertThrows(ServiceException.class, () -> requests.confirmCompletion(inProgress.getId()));
    }

    @Test
    @DisplayName("Suivi d'intervention : l'artisan déclare terminé → le client valide → plus aucune action possible")
    void completionAndValidation() {
        ServiceRequest done = seeded(RequestStatus.DONE_BY_ARTISAN);
        int stepBefore = done.getStatus().getTimelineStep();

        ServiceRequest validated = requests.confirmCompletion(done.getId());
        assertEquals(RequestStatus.VALIDATED, validated.getStatus());
        assertTrue(validated.getStatus().isFinished());
        assertTrue(validated.getStatus().getTimelineStep() >= stepBefore);

        assertThrows(ServiceException.class, () -> requests.cancel(done.getId()));
        assertThrows(ServiceException.class, () -> requests.confirmCompletion(done.getId()));
        assertThrows(ServiceException.class,
                () -> requests.changePreferredDate(done.getId(), LocalDate.now().plusDays(1)));
    }

    @Test
    @DisplayName("Suivi d'intervention : une demande clôturée reste consultable mais n'est plus modifiable")
    void closedRequestIsReadOnly() {
        ServiceRequest closed = seeded(RequestStatus.CLOSED);
        assertTrue(requests.findByClient(MockStore.CLIENT_ID).stream().anyMatch(r -> r.getId().equals(closed.getId())));
        assertThrows(ServiceException.class, () -> requests.cancel(closed.getId()));
        assertFalse(closed.getStatus().isActive());
    }

    // ------------------------------------------------------------------ non-régression

    @Test
    @DisplayName("Non-régression : créer / annuler une demande ne modifie pas les autres demandes du client")
    void otherRequestsAreUntouched() {
        List<ServiceRequest> before = requests.findByClient(MockStore.CLIENT_ID);
        ServiceRequest sent = seeded(RequestStatus.SENT);
        requests.cancel(sent.getId());
        for (ServiceRequest b : before) {
            if (!b.getId().equals(sent.getId())) {
                ServiceRequest now = requests.findByClient(MockStore.CLIENT_ID).stream()
                        .filter(r -> r.getId().equals(b.getId())).findFirst().orElseThrow();
                assertEquals(b.getStatus(), now.getStatus(), b.getReference());
            }
        }
    }

    // ------------------------------------------------------------------ couverture manquante

    @Test
    @Tag("pending-feature")
    @DisplayName("FONCTIONNALITÉ ATTENDUE : RequestService expose des opérations de devis (accepter, refuser, planifier)")
    void requestServiceExposesQuoteOperations() {
        boolean hasQuoteApi = java.util.Arrays.stream(ma.fixi.service.RequestService.class.getMethods())
                .anyMatch(m -> m.getName().toLowerCase().matches(".*(quote|devis).*"));
        assertTrue(hasQuoteApi, "Aucune méthode de devis dans RequestService : impossible de tester "
                + "l'acceptation / le refus d'un devis, ni la planification d'une intervention.");
    }
}