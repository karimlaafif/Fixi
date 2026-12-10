package ma.fixi.service.jdbc;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import ma.fixi.dto.NewRequestForm;
import ma.fixi.model.City;
import ma.fixi.model.RequestStatus;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.Trade;
import ma.fixi.model.Urgency;
import ma.fixi.service.ServiceException;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Tests d'intégration de {@link JdbcRequestService} contre MySQL : persistance, transactions, intégrité
 * des relations (destinataires, historique). Nécessitent la base « fixi » avec seed.sql, seed_iteration2.sql
 * et le SQL de docs/INTEGRATION_BACKEND.md §8 ; sinon ils sont ignorés.
 * Chaque test nettoie les demandes qu'il a créées.
 */
class JdbcRequestIntegrationTest {

    private static final String CLIENT = "u-client-sarah";
    private static final String ARTISAN = "u-art-ahmed";

    private JdbcRequestService requests;
    private Trade plomberie;
    private City rabat;
    private final List<String> createdIds = new ArrayList<>();

    @BeforeEach
    void setUp() {
        DbTestSupport.assumeDatabase();
        requests = new JdbcRequestService();
        plomberie = new JdbcTradeService().findActive().stream()
                .filter(t -> "Plomberie".equals(t.getNameFr())).findFirst().orElseThrow();
        rabat = new JdbcCityService().findActive().stream()
                .filter(c -> "Rabat".equals(c.getNameFr())).findFirst().orElseThrow();
    }

    @AfterEach
    void cleanUp() {
        if (!DbTestSupport.databaseReady()) {
            return;
        }
        for (String id : createdIds) {
            DbTestSupport.execute("DELETE FROM service_request WHERE id = ?", id);
        }
    }

    private String uniqueTitle(String prefix) {
        return prefix + " " + System.nanoTime();
    }

    private NewRequestForm form(String title, String targetArtisanId) {
        return new NewRequestForm(title, plomberie, "Description de test", rabat, "1 rue du Test",
                new BigDecimal("300"), LocalDate.now().plusDays(3), Urgency.NORMAL, List.of(), targetArtisanId);
    }

    private ServiceRequest create(String title, String targetArtisanId) {
        ServiceRequest r = requests.create(CLIENT, form(title, targetArtisanId));
        createdIds.add(r.getId());
        return r;
    }

    private ServiceRequest reload(String id) {
        return requests.findByClient(CLIENT).stream().filter(r -> r.getId().equals(id)).findFirst().orElseThrow();
    }

    // ---------- enregistrement et relecture ----------

    @Test
    @DisplayName("création : la demande est enregistrée avec le statut SENT et relue à l'identique")
    void createIsPersisted() {
        String title = uniqueTitle("  Fuite test  ");
        ServiceRequest created = create(title, null);
        ServiceRequest read = reload(created.getId());
        assertEquals(RequestStatus.SENT, read.getStatus());
        assertEquals(title.trim(), read.getTitle());
        assertEquals(plomberie.getId(), read.getTrade().getId());
        assertEquals(rabat.getId(), read.getCity().getId());
        assertEquals(CLIENT, read.getClientId());
        assertTrue(read.getReference().matches("^D-\\d+$"), read.getReference());
        assertEquals(0, new BigDecimal("300").compareTo(read.getBudget()));
    }

    @Test
    @DisplayName("création : deux demandes successives ont des références différentes")
    void referencesAreUnique() {
        ServiceRequest a = create(uniqueTitle("Ref A"), null);
        ServiceRequest b = create(uniqueTitle("Ref B"), null);
        assertNotEquals(a.getReference(), b.getReference());
        assertEquals(Integer.parseInt(a.getReference().substring(2)) + 1,
                Integer.parseInt(b.getReference().substring(2)));
    }

    @Test
    @DisplayName("création : un événement d'historique « → SENT » est écrit (status_event)")
    void createWritesInitialStatusEvent() {
        ServiceRequest r = create(uniqueTitle("Historique"), null);
        assertEquals(1, DbTestSupport.count("SELECT COUNT(*) FROM status_event WHERE request_id = ?", r.getId()));
        assertEquals("SENT", DbTestSupport.string("SELECT to_status FROM status_event WHERE request_id = ?", r.getId()));
    }

    // ---------- validation ----------

    @Test
    @DisplayName("création : titre vide, métier ou ville manquants refusés, sans rien enregistrer")
    void createRefusesIncompleteForms() {
        long before = DbTestSupport.count("SELECT COUNT(*) FROM service_request WHERE client_id = ?", CLIENT);

        ServiceException noTitle = assertThrows(ServiceException.class,
                () -> requests.create(CLIENT, new NewRequestForm("  ", plomberie, "d", rabat, null, null,
                        LocalDate.now(), Urgency.NORMAL, List.of(), null)));
        assertEquals("Le titre de la demande est obligatoire.", noTitle.getMessage());

        ServiceException noTrade = assertThrows(ServiceException.class,
                () -> requests.create(CLIENT, new NewRequestForm("Titre", null, "d", rabat, null, null,
                        LocalDate.now(), Urgency.NORMAL, List.of(), null)));
        assertEquals("Le métier est obligatoire.", noTrade.getMessage());

        ServiceException noCity = assertThrows(ServiceException.class,
                () -> requests.create(CLIENT, new NewRequestForm("Titre", plomberie, "d", null, null, null,
                        LocalDate.now(), Urgency.NORMAL, List.of(), null)));
        assertEquals("La ville est obligatoire.", noCity.getMessage());

        assertEquals(before, DbTestSupport.count("SELECT COUNT(*) FROM service_request WHERE client_id = ?", CLIENT));
    }

    @Test
    @DisplayName("lecture : la demande d'un client inconnu n'existe pas ; annuler un id inconnu → « Demande introuvable. »")
    void unknownIds() {
        assertTrue(requests.findByClient("client-inconnu").isEmpty());
        assertEquals("Demande introuvable.",
                assertThrows(ServiceException.class, () -> requests.cancel("n-existe-pas")).getMessage());
    }

    // ---------- destinataires et transaction ----------

    @Test
    @DisplayName("destinataires : une demande ciblée n'est envoyée qu'à l'artisan choisi, et il la reçoit")
    void targetedRequestReachesOnlyChosenArtisan() {
        ServiceRequest r = create(uniqueTitle("Ciblée"), ARTISAN);
        assertEquals(1, DbTestSupport.count("SELECT COUNT(*) FROM request_recipient WHERE request_id = ?", r.getId()));
        assertTrue(requests.findIncomingForArtisan(ARTISAN).stream().anyMatch(x -> x.getId().equals(r.getId())));
    }

    @Test
    @DisplayName("destinataires : une demande ouverte est envoyée aux artisans du métier et de la ville")
    void openRequestReachesMatchingArtisans() {
        ServiceRequest r = create(uniqueTitle("Ouverte"), null);
        assertTrue(DbTestSupport.count("SELECT COUNT(*) FROM request_recipient WHERE request_id = ?", r.getId()) >= 1);
        assertTrue(requests.findIncomingForArtisan(ARTISAN).stream().anyMatch(x -> x.getId().equals(r.getId())),
                "Ahmed (plombier à Rabat) devrait recevoir la demande");
    }

    @Test
    @DisplayName("transaction : un destinataire invalide annule toute la création (aucune demande orpheline)")
    void invalidRecipientRollsBackWholeCreation() {
        String title = uniqueTitle("Rollback");
        assertThrows(ServiceException.class, () -> requests.create(CLIENT, form(title, "artisan-inexistant")));
        assertEquals(0, DbTestSupport.count("SELECT COUNT(*) FROM service_request WHERE title = ?", title),
                "la demande a été enregistrée malgré l'échec de l'insertion du destinataire");
    }

    // ---------- changements de statut ----------

    @Test
    @DisplayName("annulation : le statut CANCELLED est enregistré en base, une seconde annulation est refusée")
    void cancelIsPersisted() {
        ServiceRequest r = create(uniqueTitle("Annulation"), null);
        assertEquals(RequestStatus.CANCELLED, requests.cancel(r.getId()).getStatus());
        assertEquals("CANCELLED", DbTestSupport.string("SELECT status FROM service_request WHERE id = ?", r.getId()));
        assertThrows(ServiceException.class, () -> requests.cancel(r.getId()));
    }

    @Test
    @DisplayName("validation : confirmer une demande qui n'est pas « à valider » est refusé et ne change rien")
    void confirmCompletionRefusedWhenNotDone() {
        ServiceRequest r = create(uniqueTitle("Validation"), null);
        ServiceException e = assertThrows(ServiceException.class, () -> requests.confirmCompletion(r.getId()));
        assertEquals("L'artisan n'a pas encore déclaré les travaux terminés.", e.getMessage());
        assertEquals("SENT", DbTestSupport.string("SELECT status FROM service_request WHERE id = ?", r.getId()));
    }

    @Test
    @DisplayName("validation : DONE_BY_ARTISAN → VALIDATED est enregistré")
    void confirmCompletionIsPersisted() {
        ServiceRequest r = create(uniqueTitle("Validation OK"), null);
        DbTestSupport.execute("UPDATE service_request SET status = 'DONE_BY_ARTISAN' WHERE id = ?", r.getId());
        assertEquals(RequestStatus.VALIDATED, requests.confirmCompletion(r.getId()).getStatus());
        assertEquals("VALIDATED", DbTestSupport.string("SELECT status FROM service_request WHERE id = ?", r.getId()));
    }

    @Test
    @DisplayName("date souhaitée : changement enregistré ; date passée refusée ; demande en cours refusée")
    void changePreferredDate() {
        ServiceRequest r = create(uniqueTitle("Date"), null);
        LocalDate newDate = LocalDate.now().plusDays(10);
        assertEquals(newDate, requests.changePreferredDate(r.getId(), newDate).getPreferredDate());
        assertEquals(newDate, reload(r.getId()).getPreferredDate());

        assertEquals("Choisissez une date à partir d'aujourd'hui.", assertThrows(ServiceException.class,
                () -> requests.changePreferredDate(r.getId(), LocalDate.now().minusDays(1))).getMessage());

        DbTestSupport.execute("UPDATE service_request SET status = 'IN_PROGRESS' WHERE id = ?", r.getId());
        assertEquals("La date ne peut plus être modifiée pour cette demande.", assertThrows(ServiceException.class,
                () -> requests.changePreferredDate(r.getId(), newDate)).getMessage());
    }

    // ---------- côté artisan ----------

    @Test
    @DisplayName("artisan : décliner retire la demande de la liste reçue et marque le destinataire DECLINED")
    void declineIsPersisted() {
        ServiceRequest r = create(uniqueTitle("Refus"), ARTISAN);
        requests.decline(ARTISAN, r.getId());
        assertTrue(requests.findIncomingForArtisan(ARTISAN).stream().noneMatch(x -> x.getId().equals(r.getId())));
        assertEquals("DECLINED", DbTestSupport.string(
                "SELECT response_status FROM request_recipient WHERE request_id = ? AND artisan_id = ?",
                r.getId(), ARTISAN));
    }

    @Test
    @DisplayName("données chargées : la demande relue contient son artisan nul tant qu'aucun devis n'est accepté")
    void freshRequestHasNoAssignedArtisan() {
        ServiceRequest r = reload(create(uniqueTitle("Sans artisan"), null).getId());
        assertEquals(null, r.getAssignedArtisan());
        assertNotNull(r.getAttachmentNames());
    }

    // ---------- bugs connus ----------

    @Test
    @Tag("known-bug")
    @DisplayName("BUG-17 : chaque changement de statut devrait écrire un événement dans status_event (annulation)")
    void bug17_cancelShouldRecordStatusEvent() {
        ServiceRequest r = create(uniqueTitle("Historique annulation"), null);
        requests.cancel(r.getId());
        assertEquals(2, DbTestSupport.count("SELECT COUNT(*) FROM status_event WHERE request_id = ?", r.getId()),
                "seul l'événement initial « → SENT » existe : l'annulation n'est pas tracée");
    }

    @Test
    @Tag("known-bug")
    @DisplayName("BUG-01 (JDBC) : créer une demande avec une date souhaitée passée devrait être refusé")
    void bug01_createRefusesPastDate() {
        NewRequestForm past = new NewRequestForm(uniqueTitle("Date passée"), plomberie, "d", rabat, null, null,
                LocalDate.now().minusDays(30), Urgency.NORMAL, List.of(), null);
        try {
            ServiceRequest r = requests.create(CLIENT, past);
            createdIds.add(r.getId());
        } catch (ServiceException refused) {
            return;
        }
        throw new AssertionError("Une demande avec une date souhaitée dans le passé a été enregistrée");
    }

    @Test
    @Tag("known-bug")
    @DisplayName("BUG-18 : annuler la demande d'un autre client ne devrait pas être possible (aucun contrôle de propriétaire)")
    void bug18_cancelDoesNotCheckOwner() {
        ServiceRequest r = create(uniqueTitle("Propriétaire"), null);
        // L'API cancel(requestId) ne reçoit pas l'identité de l'appelant : n'importe quel utilisateur connecté
        // qui connaît l'id peut annuler la demande de Sarah.
        boolean signatureHasActor = java.util.Arrays.stream(ma.fixi.service.RequestService.class.getMethods())
                .filter(m -> m.getName().equals("cancel"))
                .anyMatch(m -> m.getParameterCount() >= 2);
        assertTrue(signatureHasActor, "RequestService.cancel(requestId) ne permet pas de vérifier le propriétaire");
    }
}