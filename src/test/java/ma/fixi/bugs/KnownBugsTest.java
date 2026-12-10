package ma.fixi.bugs;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import ma.fixi.dto.NewRequestForm;
import ma.fixi.dto.RegistrationForm;
import ma.fixi.model.ClientType;
import ma.fixi.model.Conversation;
import ma.fixi.model.Role;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.Urgency;
import ma.fixi.service.ServiceException;
import ma.fixi.service.mock.MockArtisanService;
import ma.fixi.service.mock.MockAuthService;
import ma.fixi.service.mock.MockCityService;
import ma.fixi.service.mock.MockMessageService;
import ma.fixi.service.mock.MockRequestService;
import ma.fixi.service.mock.MockStore;
import ma.fixi.service.mock.MockTradeService;
import ma.fixi.util.Validators;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Anomalies confirmées. Chaque test décrit le comportement ATTENDU : il ÉCHOUE tant que le bug n'est pas corrigé,
 * puis passe au vert après correction (non-régression). Voir docs/tests/BUG_REPORT.md.
 *
 * <p>Pour une build verte pendant la correction : {@code mvn test -DexcludedGroups=known-bug}.
 * Pour reproduire les bugs : {@code mvn test -Dgroups=known-bug}.</p>
 */
@Tag("known-bug")
class KnownBugsTest {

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

    private NewRequestForm form(String title, LocalDate date, String targetArtisanId) {
        return new NewRequestForm(title, trades.findActive().get(0), "Description", cities.findActive().get(0),
                null, null, date, Urgency.NORMAL, List.of(), targetArtisanId);
    }

    @Test
    @DisplayName("BUG-01 : créer une demande avec une date souhaitée passée devrait être refusé")
    void bug01_createRefusesPastPreferredDate() {
        assertThrows(ServiceException.class,
                () -> requests.create(MockStore.CLIENT_ID, form("Fuite", LocalDate.now().minusDays(10), null)),
                "changePreferredDate refuse les dates passées, create devrait faire de même");
    }

    @Test
    @DisplayName("BUG-02 : créer une demande avec un titre vide devrait lever une ServiceException")
    void bug02_createRefusesBlankTitle() {
        assertThrows(ServiceException.class,
                () -> requests.create(MockStore.CLIENT_ID, form("   ", LocalDate.now().plusDays(1), null)),
                "JdbcRequestService refuse le titre vide, le service fictif devrait faire de même");
    }

    @Test
    @DisplayName("BUG-03 : changer la date avec null devrait lever une ServiceException, pas une NullPointerException")
    void bug03_changeDateWithNull() {
        String id = requests.findByClient(MockStore.CLIENT_ID).get(0).getId();
        assertThrows(ServiceException.class, () -> requests.changePreferredDate(id, null));
    }

    @Test
    @DisplayName("BUG-04 : se connecter avec un e-mail null devrait afficher « E-mail ou mot de passe incorrect. »")
    void bug04_loginWithNullEmail() {
        ServiceException e = assertThrows(ServiceException.class, () -> auth.login(null, "fixi1234"));
        assertEquals("E-mail ou mot de passe incorrect.", e.getMessage());
    }

    @Test
    @DisplayName("BUG-05 : un artisan sans rendez-vous ne devrait voir aucun rendez-vous")
    void bug05_appointmentsAreNotFilteredByArtisan() {
        assertTrue(artisans.findUpcomingAppointments("u-art-fatima", 10).isEmpty(),
                "les rendez-vous d'Ahmed sont renvoyés à une autre artisane");
    }

    @Test
    @DisplayName("BUG-06 : les interventions planifiées d'un artisan inconnu ou sans rendez-vous devraient valoir 0")
    void bug06_plannedCountIsNotPerArtisan() {
        assertEquals(0, artisans.getStats("u-art-fatima").getPlannedInterventions());
    }

    @Test
    @DisplayName("BUG-07 : envoyer un message dans une conversation inexistante devrait être refusé")
    void bug07_sendToUnknownConversation() {
        assertThrows(ServiceException.class,
                () -> messages.send("conversation-inexistante", MockStore.CLIENT_ID, "Bonjour", null));
    }

    @Test
    @DisplayName("BUG-08 : la notation scientifique (« 1e3 ») ne devrait pas être acceptée comme montant")
    void bug08_amountScientificNotation() {
        assertNull(Validators.parseAmount("1e3"));
        assertTrue(Validators.optionalAmount("1e3") != null, "« 1e3 » n'est pas un montant saisissable en chiffres");
    }

    @Test
    @DisplayName("BUG-09 : un montant supérieur à la capacité DECIMAL(12,2) devrait être refusé à la saisie")
    void bug09_amountExceedsColumnCapacity() {
        BigDecimal tooBig = new BigDecimal("99999999999.99"); // 11 chiffres avant la virgule, colonne max = 10
        assertTrue(Validators.optionalAmount(tooBig.toPlainString()) != null,
                "le montant dépasse la colonne budget DECIMAL(12,2) et ferait échouer l'INSERT");
    }

    @Test
    @DisplayName("BUG-10 : le service d'inscription devrait refuser un mot de passe de moins de 8 caractères")
    void bug10_registerAcceptsWeakPassword() {
        RegistrationForm weak = new RegistrationForm("Test", "faible@test.ma", null, "abc", Role.CLIENT,
                ClientType.PARTICULIER);
        assertThrows(ServiceException.class, () -> auth.register(weak));
    }

    @Test
    @DisplayName("BUG-11 : l'inscription avec un téléphone déjà utilisé devrait être refusée")
    void bug11_registerAcceptsDuplicatePhone() {
        auth.register(new RegistrationForm("Premier", "premier@test.ma", "+212612000099", "motdepasse1",
                Role.CLIENT, ClientType.PARTICULIER));
        ServiceException e = assertThrows(ServiceException.class,
                () -> auth.register(new RegistrationForm("Second", "second@test.ma", "+212612000099", "motdepasse1",
                        Role.CLIENT, ClientType.PARTICULIER)));
        assertEquals("Ce numéro de téléphone est déjà utilisé.", e.getMessage());
    }

    @Test
    @DisplayName("BUG-12 : un mot de passe fait uniquement d'espaces ne devrait pas être valide")
    void bug12_passwordOfSpacesIsAccepted() {
        assertTrue(Validators.password("        ") != null, "8 espaces acceptés par Validators.password");
    }

    @Test
    @DisplayName("BUG-13 : (mode démo) une demande adressée à un artisan devrait apparaître dans ses demandes reçues")
    void bug13_targetedRequestNeverReachesArtisan() {
        int before = requests.findIncomingForArtisan(MockStore.ARTISAN_ID).size();
        ServiceRequest r = requests.create(MockStore.CLIENT_ID,
                form("Chauffe-eau", LocalDate.now().plusDays(2), MockStore.ARTISAN_ID));
        List<ServiceRequest> after = requests.findIncomingForArtisan(MockStore.ARTISAN_ID);
        assertEquals(before + 1, after.size());
        assertTrue(after.stream().anyMatch(x -> x.getId().equals(r.getId())));
    }

    @Test
    @DisplayName("BUG-14 : lire une conversation dont on n'est pas participant ne devrait pas marquer ses messages comme lus")
    void bug14_strangerMarksMessagesAsRead() {
        Conversation c = messages.findConversations(MockStore.CLIENT_ID).stream()
                .filter(x -> MockStore.ARTISAN_ID.equals(x.getOtherPartyId())).findFirst().orElseThrow();
        assertEquals(1, c.getUnreadCount());
        try {
            messages.findMessages(c.getId(), "un-intrus");
        } catch (ServiceException refused) {
            // comportement acceptable : accès refusé
        }
        Conversation after = messages.findConversations(MockStore.CLIENT_ID).stream()
                .filter(x -> MockStore.ARTISAN_ID.equals(x.getOtherPartyId())).findFirst().orElseThrow();
        assertEquals(1, after.getUnreadCount(), "le message de l'artisan a été marqué lu par un tiers");
    }
}