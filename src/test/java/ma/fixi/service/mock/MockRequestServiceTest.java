package ma.fixi.service.mock;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import ma.fixi.dto.NewRequestForm;
import ma.fixi.model.RequestStatus;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.Urgency;
import ma.fixi.service.ServiceException;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/** Tests unitaires de {@link MockRequestService} : création, annulation, date, validation, réception artisan. */
class MockRequestServiceTest {

    private static final String CANCEL_REFUSED = "Cette demande ne peut plus être annulée : les travaux ont commencé.";
    private static final String DATE_REFUSED = "La date ne peut plus être modifiée pour cette demande.";
    private static final String NOT_DONE = "L'artisan n'a pas encore déclaré les travaux terminés.";

    private MockStore store;
    private MockRequestService requests;
    private MockTradeService trades;
    private MockCityService cities;

    @BeforeEach
    void setUp() {
        store = new MockStore();
        requests = new MockRequestService(store);
        trades = new MockTradeService(store);
        cities = new MockCityService(store);
    }

    private NewRequestForm form(String title, String description) {
        return new NewRequestForm(title, trades.findActive().get(0), description, cities.findActive().get(0),
                "12 rue des Orangers", new BigDecimal("500"), LocalDate.now().plusDays(3), Urgency.URGENT,
                List.of(), null);
    }

    private ServiceRequest seeded(RequestStatus status) {
        return requests.findByClient(MockStore.CLIENT_ID).stream()
                .filter(r -> r.getStatus() == status).findFirst()
                .orElseThrow(() -> new AssertionError("Aucune demande de démonstration au statut " + status));
    }

    // ---------- création ----------

    @Test
    @DisplayName("création : titre et description sont nettoyés, les champs saisis sont conservés")
    void createKeepsAndTrimsFields() {
        ServiceRequest r = requests.create(MockStore.CLIENT_ID, form("  Prise cassée  ", "  Plus de courant.  "));
        assertEquals("Prise cassée", r.getTitle());
        assertEquals("Plus de courant.", r.getDescription());
        assertEquals(Urgency.URGENT, r.getUrgency());
        assertEquals(new BigDecimal("500"), r.getBudget());
        assertEquals("12 rue des Orangers", r.getAddressLine());
        assertEquals(MockStore.CLIENT_ID, r.getClientId());
        assertEquals("Sarah Benali", r.getClientName());
        assertNotNull(r.getCreatedAt());
    }

    @Test
    @DisplayName("création : statut SENT, aucun artisan assigné, aucun devis")
    void createStartsAtSentWithoutArtisanOrQuote() {
        ServiceRequest r = requests.create(MockStore.CLIENT_ID, form("Fuite", "Robinet qui fuit"));
        assertEquals(RequestStatus.SENT, r.getStatus());
        assertNull(r.getAssignedArtisan());
        assertNull(r.getAcceptedQuoteTotal());
        assertEquals(0, r.getQuoteCount());
    }

    @Test
    @DisplayName("création : références uniques, au format D-n et croissantes")
    void createGeneratesIncreasingUniqueReferences() {
        ServiceRequest a = requests.create(MockStore.CLIENT_ID, form("A", "a"));
        ServiceRequest b = requests.create(MockStore.CLIENT_ID, form("B", "b"));
        assertTrue(a.getReference().matches("^D-\\d+$"), a.getReference());
        assertTrue(b.getReference().matches("^D-\\d+$"), b.getReference());
        assertNotEquals(a.getReference(), b.getReference());
        assertNotEquals(a.getId(), b.getId());
        int na = Integer.parseInt(a.getReference().substring(2));
        int nb = Integer.parseInt(b.getReference().substring(2));
        assertEquals(na + 1, nb);
    }

    @Test
    @DisplayName("création : la demande apparaît en premier dans la liste du client")
    void createdRequestIsListedFirst() {
        int before = requests.findByClient(MockStore.CLIENT_ID).size();
        ServiceRequest r = requests.create(MockStore.CLIENT_ID, form("Nouvelle", "desc"));
        List<ServiceRequest> after = requests.findByClient(MockStore.CLIENT_ID);
        assertEquals(before + 1, after.size());
        assertEquals(r.getId(), after.get(0).getId());
    }

    // ---------- lecture ----------

    @Test
    @DisplayName("liste client : de la plus récente à la plus ancienne")
    void findByClientIsSortedNewestFirst() {
        List<ServiceRequest> list = requests.findByClient(MockStore.CLIENT_ID);
        assertFalse(list.isEmpty());
        for (int i = 1; i < list.size(); i++) {
            assertFalse(list.get(i - 1).getCreatedAt().isBefore(list.get(i).getCreatedAt()));
        }
    }

    @Test
    @DisplayName("liste client : un client inconnu n'a aucune demande, et chacun ne voit que les siennes")
    void findByClientIsolation() {
        assertTrue(requests.findByClient("inconnu").isEmpty());
        for (ServiceRequest r : requests.findByClient(MockStore.CLIENT_ID)) {
            assertEquals(MockStore.CLIENT_ID, r.getClientId());
        }
    }

    // ---------- annulation ----------

    @Test
    @DisplayName("annulation : une demande envoyée passe à CANCELLED et le changement est conservé")
    void cancelSentRequest() {
        ServiceRequest sent = seeded(RequestStatus.SENT);
        assertEquals(RequestStatus.CANCELLED, requests.cancel(sent.getId()).getStatus());
        assertEquals(RequestStatus.CANCELLED, requests.findByClient(MockStore.CLIENT_ID).stream()
                .filter(r -> r.getId().equals(sent.getId())).findFirst().orElseThrow().getStatus());
    }

    @Test
    @DisplayName("annulation : suit exactement RequestStatus.canBeCancelledByClient() pour chaque statut de démo")
    void cancelFollowsStatusRule() {
        for (ServiceRequest r : requests.findByClient(MockStore.CLIENT_ID)) {
            if (r.getStatus().canBeCancelledByClient()) {
                assertEquals(RequestStatus.CANCELLED, requests.cancel(r.getId()).getStatus(), r.getReference());
            } else {
                ServiceException e = assertThrows(ServiceException.class, () -> requests.cancel(r.getId()),
                        r.getReference() + " (" + r.getStatus() + ")");
                assertEquals(CANCEL_REFUSED, e.getMessage());
            }
        }
    }

    @Test
    @DisplayName("annulation : une seconde annulation est refusée")
    void cancelTwiceIsRefused() {
        ServiceRequest sent = seeded(RequestStatus.SENT);
        requests.cancel(sent.getId());
        ServiceException e = assertThrows(ServiceException.class, () -> requests.cancel(sent.getId()));
        assertEquals(CANCEL_REFUSED, e.getMessage());
    }

    @Test
    @DisplayName("annulation : identifiant inconnu → « Demande introuvable. »")
    void cancelUnknownRequest() {
        ServiceException e = assertThrows(ServiceException.class, () -> requests.cancel("n-existe-pas"));
        assertEquals("Demande introuvable.", e.getMessage());
    }

    // ---------- date souhaitée ----------

    @Test
    @DisplayName("date : aujourd'hui et le futur sont acceptés")
    void changeDateAcceptsTodayAndFuture() {
        ServiceRequest sent = seeded(RequestStatus.SENT);
        assertEquals(LocalDate.now(), requests.changePreferredDate(sent.getId(), LocalDate.now()).getPreferredDate());
        LocalDate future = LocalDate.now().plusMonths(2);
        assertEquals(future, requests.changePreferredDate(sent.getId(), future).getPreferredDate());
    }

    @Test
    @DisplayName("date : une date passée est refusée et l'ancienne date est conservée")
    void changeDateRefusesPast() {
        ServiceRequest sent = seeded(RequestStatus.SENT);
        LocalDate original = sent.getPreferredDate();
        ServiceException e = assertThrows(ServiceException.class,
                () -> requests.changePreferredDate(sent.getId(), LocalDate.now().minusDays(1)));
        assertEquals("Choisissez une date à partir d'aujourd'hui.", e.getMessage());
        assertEquals(original, seeded(RequestStatus.SENT).getPreferredDate());
    }

    @Test
    @DisplayName("date : refusée une fois les travaux commencés ou la demande terminée")
    void changeDateRefusedAfterWorkStarted() {
        for (RequestStatus s : List.of(RequestStatus.IN_PROGRESS, RequestStatus.DONE_BY_ARTISAN,
                RequestStatus.CLOSED, RequestStatus.CANCELLED)) {
            ServiceRequest r = seeded(s);
            ServiceException e = assertThrows(ServiceException.class,
                    () -> requests.changePreferredDate(r.getId(), LocalDate.now().plusDays(5)), "statut " + s);
            assertEquals(DATE_REFUSED, e.getMessage());
        }
    }

    @Test
    @DisplayName("date : identifiant inconnu → « Demande introuvable. »")
    void changeDateUnknownRequest() {
        ServiceException e = assertThrows(ServiceException.class,
                () -> requests.changePreferredDate("n-existe-pas", LocalDate.now()));
        assertEquals("Demande introuvable.", e.getMessage());
    }

    // ---------- validation de fin de travaux ----------

    @Test
    @DisplayName("fin de travaux : DONE_BY_ARTISAN → VALIDATED, puis une seconde validation est refusée")
    void confirmCompletionOnce() {
        ServiceRequest done = seeded(RequestStatus.DONE_BY_ARTISAN);
        assertEquals(RequestStatus.VALIDATED, requests.confirmCompletion(done.getId()).getStatus());
        ServiceException e = assertThrows(ServiceException.class, () -> requests.confirmCompletion(done.getId()));
        assertEquals(NOT_DONE, e.getMessage());
    }

    @Test
    @DisplayName("fin de travaux : refusée pour tout statut autre que DONE_BY_ARTISAN")
    void confirmCompletionRefusedForOtherStatuses() {
        for (ServiceRequest r : requests.findByClient(MockStore.CLIENT_ID)) {
            if (r.getStatus() == RequestStatus.DONE_BY_ARTISAN) {
                continue;
            }
            assertThrows(ServiceException.class, () -> requests.confirmCompletion(r.getId()),
                    r.getReference() + " (" + r.getStatus() + ")");
        }
    }

    @Test
    @DisplayName("fin de travaux : identifiant inconnu → « Demande introuvable. »")
    void confirmCompletionUnknownRequest() {
        assertEquals("Demande introuvable.",
                assertThrows(ServiceException.class, () -> requests.confirmCompletion("x")).getMessage());
    }

    // ---------- côté artisan ----------

    @Test
    @DisplayName("artisan : 3 demandes reçues pour l'artisan de démo, aucune pour un artisan inconnu")
    void incomingForArtisan() {
        assertEquals(3, requests.findIncomingForArtisan(MockStore.ARTISAN_ID).size());
        assertTrue(requests.findIncomingForArtisan("inconnu").isEmpty());
    }

    @Test
    @DisplayName("artisan : décliner retire uniquement la demande choisie")
    void declineRemovesOnlyChosenRequest() {
        List<ServiceRequest> before = requests.findIncomingForArtisan(MockStore.ARTISAN_ID);
        ServiceRequest target = before.get(1);
        requests.decline(MockStore.ARTISAN_ID, target.getId());
        List<ServiceRequest> after = requests.findIncomingForArtisan(MockStore.ARTISAN_ID);
        assertEquals(before.size() - 1, after.size());
        assertTrue(after.stream().noneMatch(r -> r.getId().equals(target.getId())));
        assertTrue(after.contains(before.get(0)));
    }

    @Test
    @DisplayName("artisan : décliner une demande inconnue ne casse rien et ne retire rien")
    void declineUnknownRequestIsHarmless() {
        int before = requests.findIncomingForArtisan(MockStore.ARTISAN_ID).size();
        requests.decline(MockStore.ARTISAN_ID, "n-existe-pas");
        requests.decline("artisan-inconnu", "n-existe-pas");
        assertEquals(before, requests.findIncomingForArtisan(MockStore.ARTISAN_ID).size());
    }
}