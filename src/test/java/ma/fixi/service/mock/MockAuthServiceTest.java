package ma.fixi.service.mock;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import ma.fixi.dto.RegistrationForm;
import ma.fixi.model.AccountStatus;
import ma.fixi.model.ClientType;
import ma.fixi.model.Role;
import ma.fixi.model.User;
import ma.fixi.service.ServiceException;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/** Tests unitaires de {@link MockAuthService} : connexion, inscription, mise à jour du profil. */
class MockAuthServiceTest {

    private static final String BAD_CREDENTIALS = "E-mail ou mot de passe incorrect.";

    private MockStore store;
    private MockAuthService auth;

    @BeforeEach
    void setUp() {
        store = new MockStore();
        auth = new MockAuthService(store);
    }

    private RegistrationForm client(String email, String phone) {
        return new RegistrationForm("Nadia Test", email, phone, "motdepasse1", Role.CLIENT, ClientType.PARTICULIER);
    }

    // ---------- connexion ----------

    @Test
    @DisplayName("connexion : les 4 comptes de démonstration ont le bon rôle principal")
    void demoAccountsHaveExpectedRoles() {
        assertEquals(Role.CLIENT, auth.login("client@fixi.ma", MockStore.DEMO_PASSWORD).getPrimaryRole());
        assertEquals(Role.ARTISAN, auth.login("artisan@fixi.ma", MockStore.DEMO_PASSWORD).getPrimaryRole());
        assertEquals(Role.ADMINISTRATOR, auth.login("admin@fixi.ma", MockStore.DEMO_PASSWORD).getPrimaryRole());
        assertEquals(Role.OPERATOR, auth.login("operateur@fixi.ma", MockStore.DEMO_PASSWORD).getPrimaryRole());
    }

    @Test
    @DisplayName("connexion : e-mail insensible à la casse et aux espaces autour")
    void loginIgnoresCaseAndSurroundingSpaces() {
        assertEquals(MockStore.CLIENT_ID, auth.login("  CLIENT@Fixi.MA  ", MockStore.DEMO_PASSWORD).getId());
    }

    @Test
    @DisplayName("connexion : mot de passe sensible à la casse")
    void passwordIsCaseSensitive() {
        assertEquals(BAD_CREDENTIALS,
                assertThrows(ServiceException.class, () -> auth.login("client@fixi.ma", "FIXI1234")).getMessage());
    }

    @Test
    @DisplayName("connexion : e-mail inconnu et mauvais mot de passe donnent le même message (pas de fuite d'information)")
    void unknownEmailAndWrongPasswordLookTheSame() {
        String unknown = assertThrows(ServiceException.class, () -> auth.login("personne@fixi.ma", "fixi1234"))
                .getMessage();
        String wrong = assertThrows(ServiceException.class, () -> auth.login("client@fixi.ma", "faux")).getMessage();
        assertEquals(BAD_CREDENTIALS, unknown);
        assertEquals(unknown, wrong);
    }

    @Test
    @DisplayName("connexion : mot de passe vide refusé")
    void emptyPasswordRefused() {
        assertEquals(BAD_CREDENTIALS,
                assertThrows(ServiceException.class, () -> auth.login("client@fixi.ma", "")).getMessage());
    }

    @Test
    @DisplayName("connexion : un compte suspendu est refusé avec un message clair")
    void suspendedAccountIsRefused() {
        store.users.get(MockStore.CLIENT_ID).setAccountStatus(AccountStatus.SUSPENDED);
        ServiceException e = assertThrows(ServiceException.class,
                () -> auth.login("client@fixi.ma", MockStore.DEMO_PASSWORD));
        assertTrue(e.getMessage().startsWith("Ce compte est suspendu."), e.getMessage());
    }

    @Test
    @DisplayName("connexion : un compte suspendu avec un mauvais mot de passe ne révèle pas sa suspension")
    void suspendedAccountWithWrongPasswordLooksLikeBadCredentials() {
        store.users.get(MockStore.CLIENT_ID).setAccountStatus(AccountStatus.SUSPENDED);
        assertEquals(BAD_CREDENTIALS,
                assertThrows(ServiceException.class, () -> auth.login("client@fixi.ma", "faux")).getMessage());
    }

    // ---------- inscription ----------

    @Test
    @DisplayName("inscription : e-mail normalisé en minuscules, nom nettoyé, compte actif")
    void registerNormalizesFields() {
        User u = auth.register(new RegistrationForm("  Nadia Test  ", "  Nadia@Test.MA ", null, "motdepasse1",
                Role.CLIENT, ClientType.SYNDIC));
        assertEquals("nadia@test.ma", u.getEmail());
        assertEquals("Nadia Test", u.getFullName());
        assertEquals(AccountStatus.ACTIVE, u.getAccountStatus());
        assertEquals(ClientType.SYNDIC, u.getClientType());
        assertTrue(u.hasRole(Role.CLIENT));
    }

    @Test
    @DisplayName("inscription : le mot de passe est haché (jamais stocké en clair) et permet la connexion")
    void registerHashesPassword() {
        User u = auth.register(client("hash@test.ma", null));
        String stored = store.passwordHashes.get(u.getId());
        assertNotEquals("motdepasse1", stored);
        assertTrue(stored.startsWith("$2"), "hash BCrypt attendu : " + stored);
        assertEquals(u.getId(), auth.login("hash@test.ma", "motdepasse1").getId());
        assertThrows(ServiceException.class, () -> auth.login("hash@test.ma", "autre-mot-de-passe"));
    }

    @Test
    @DisplayName("inscription artisan : pas de type de client")
    void registerArtisanHasNoClientType() {
        User u = auth.register(new RegistrationForm("Karim Plombier", "karim@test.ma", null, "motdepasse1",
                Role.ARTISAN, ClientType.PARTICULIER));
        assertNull(u.getClientType());
        assertTrue(u.hasRole(Role.ARTISAN));
        assertEquals(Role.ARTISAN, u.getPrimaryRole());
    }

    @Test
    @DisplayName("inscription : e-mail déjà utilisé refusé, quelle que soit la casse ou les espaces")
    void registerRefusesDuplicateEmailInAnyCase() {
        for (String email : new String[] {"client@fixi.ma", "CLIENT@FIXI.MA", "  client@fixi.ma "}) {
            ServiceException e = assertThrows(ServiceException.class, () -> auth.register(client(email, null)),
                    email);
            assertEquals("Cet e-mail est déjà utilisé.", e.getMessage());
        }
    }

    @Test
    @DisplayName("inscription : deux comptes créés ont des identifiants différents")
    void registerGeneratesDistinctIds() {
        User a = auth.register(client("a@test.ma", null));
        User b = auth.register(client("b@test.ma", null));
        assertNotEquals(a.getId(), b.getId());
    }

    // ---------- mise à jour du profil ----------

    @Test
    @DisplayName("profil : un utilisateur peut garder son propre e-mail")
    void updateProfileKeepsOwnEmail() {
        User sarah = store.users.get(MockStore.CLIENT_ID);
        sarah.setPhone("+212600000000");
        assertEquals("+212600000000", auth.updateProfile(sarah).getPhone());
    }

    @Test
    @DisplayName("profil : l'e-mail d'un autre compte est refusé")
    void updateProfileRefusesOtherUsersEmail() {
        User sarah = store.users.get(MockStore.CLIENT_ID);
        sarah.setEmail("artisan@fixi.ma");
        ServiceException e = assertThrows(ServiceException.class, () -> auth.updateProfile(sarah));
        assertEquals("Cet e-mail est déjà utilisé par un autre compte.", e.getMessage());
    }

    @Test
    @DisplayName("profil : un nouvel e-mail permet ensuite la connexion")
    void updateProfileNewEmailAllowsLogin() {
        User sarah = store.users.get(MockStore.CLIENT_ID);
        sarah.setEmail("sarah.nouvelle@fixi.ma");
        auth.updateProfile(sarah);
        assertEquals(MockStore.CLIENT_ID,
                auth.login("sarah.nouvelle@fixi.ma", MockStore.DEMO_PASSWORD).getId());
    }
}