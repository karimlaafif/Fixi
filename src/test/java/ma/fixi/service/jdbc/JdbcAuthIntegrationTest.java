package ma.fixi.service.jdbc;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayList;
import java.util.List;
import ma.fixi.dto.RegistrationForm;
import ma.fixi.model.AccountStatus;
import ma.fixi.model.ClientType;
import ma.fixi.model.Role;
import ma.fixi.model.User;
import ma.fixi.service.ServiceException;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Tests d'intégration de {@link JdbcAuthService} contre MySQL : unicité, hachage, suspension, rôles, profil.
 * Ignorés si la base est indisponible. Les comptes créés sont supprimés après chaque test.
 */
class JdbcAuthIntegrationTest {

    private static final String BAD_CREDENTIALS = "E-mail ou mot de passe incorrect.";

    private JdbcAuthService auth;
    private final List<String> createdUserIds = new ArrayList<>();

    @BeforeEach
    void setUp() {
        DbTestSupport.assumeDatabase();
        auth = new JdbcAuthService();
    }

    @AfterEach
    void cleanUp() {
        if (!DbTestSupport.databaseReady()) {
            return;
        }
        for (String id : createdUserIds) {
            DbTestSupport.execute("DELETE FROM user WHERE id = ?", id);
        }
    }

    private String uniqueEmail(String prefix) {
        return prefix + System.nanoTime() + "@test.ma";
    }

    private String uniquePhone() {
        return "+2126" + String.format("%08d", System.nanoTime() % 100_000_000L);
    }

    private User register(String email, String phone, Role role) {
        User u = auth.register(new RegistrationForm("Compte Test", email, phone, "motdepasse1", role,
                role == Role.CLIENT ? ClientType.PARTICULIER : null));
        createdUserIds.add(u.getId());
        return u;
    }

    @Test
    @DisplayName("inscription : e-mail enregistré en minuscules, connexion possible quelle que soit la casse")
    void registerNormalizesEmail() {
        String email = uniqueEmail("MixedCase");
        User u = register(email, uniquePhone(), Role.CLIENT);
        assertEquals(email.toLowerCase(), u.getEmail());
        assertEquals(u.getId(), auth.login(email.toUpperCase(), "motdepasse1").getId());
    }

    @Test
    @DisplayName("inscription : le mot de passe est haché BCrypt en base")
    void passwordIsHashed() {
        User u = register(uniqueEmail("hash"), uniquePhone(), Role.CLIENT);
        String hash = DbTestSupport.string("SELECT password_hash FROM user WHERE id = ?", u.getId());
        assertNotEquals("motdepasse1", hash);
        assertTrue(hash.startsWith("$2"), hash);
    }

    @Test
    @DisplayName("inscription : le rôle est enregistré dans user_role")
    void roleIsStored() {
        User u = register(uniqueEmail("role"), uniquePhone(), Role.CLIENT);
        assertEquals("CLIENT", DbTestSupport.string("SELECT role_code FROM user_role WHERE user_id = ?", u.getId()));
        assertTrue(auth.login(u.getEmail(), "motdepasse1").hasRole(Role.CLIENT));
    }

    @Test
    @DisplayName("inscription artisan : un profil artisan « PENDING » est créé dans la même transaction")
    void artisanGetsInitialProfile() {
        User u = register(uniqueEmail("artisan"), uniquePhone(), Role.ARTISAN);
        assertEquals(1, DbTestSupport.count("SELECT COUNT(*) FROM artisan_profile WHERE user_id = ?", u.getId()));
        assertEquals("PENDING",
                DbTestSupport.string("SELECT verification_status FROM artisan_profile WHERE user_id = ?", u.getId()));
    }

    @Test
    @DisplayName("inscription : e-mail déjà utilisé refusé (casse ignorée) et aucun compte supplémentaire créé")
    void duplicateEmailRefused() {
        String email = uniqueEmail("dup");
        register(email, uniquePhone(), Role.CLIENT);
        long before = DbTestSupport.count("SELECT COUNT(*) FROM user");
        ServiceException e = assertThrows(ServiceException.class,
                () -> register(email.toUpperCase(), uniquePhone(), Role.CLIENT));
        assertEquals("Cet e-mail est déjà utilisé.", e.getMessage());
        assertEquals(before, DbTestSupport.count("SELECT COUNT(*) FROM user"));
    }

    @Test
    @DisplayName("inscription : téléphone déjà utilisé refusé avec le bon message")
    void duplicatePhoneRefused() {
        String phone = uniquePhone();
        register(uniqueEmail("tel1"), phone, Role.CLIENT);
        ServiceException e = assertThrows(ServiceException.class,
                () -> register(uniqueEmail("tel2"), phone, Role.CLIENT));
        assertEquals("Ce numéro de téléphone est déjà utilisé.", e.getMessage());
    }

    @Test
    @DisplayName("connexion : e-mail inconnu, mot de passe faux, champs vides ou null donnent le même message")
    void badCredentialsAreAllTheSame() {
        User u = register(uniqueEmail("cred"), uniquePhone(), Role.CLIENT);
        assertEquals(BAD_CREDENTIALS, assertThrows(ServiceException.class,
                () -> auth.login("personne@inconnu.ma", "motdepasse1")).getMessage());
        assertEquals(BAD_CREDENTIALS, assertThrows(ServiceException.class,
                () -> auth.login(u.getEmail(), "faux")).getMessage());
        assertEquals(BAD_CREDENTIALS, assertThrows(ServiceException.class, () -> auth.login("", "x")).getMessage());
        assertEquals(BAD_CREDENTIALS, assertThrows(ServiceException.class, () -> auth.login(null, null)).getMessage());
        assertEquals(BAD_CREDENTIALS, assertThrows(ServiceException.class,
                () -> auth.login(u.getEmail(), "  ")).getMessage());
    }

    @Test
    @DisplayName("connexion : un compte suspendu est refusé ; avec un mauvais mot de passe, la suspension n'est pas révélée")
    void suspendedAccount() {
        User u = register(uniqueEmail("susp"), uniquePhone(), Role.CLIENT);
        DbTestSupport.execute("UPDATE user SET account_status = 'SUSPENDED' WHERE id = ?", u.getId());
        ServiceException e = assertThrows(ServiceException.class, () -> auth.login(u.getEmail(), "motdepasse1"));
        assertTrue(e.getMessage().startsWith("Ce compte est suspendu."), e.getMessage());
        assertEquals(BAD_CREDENTIALS,
                assertThrows(ServiceException.class, () -> auth.login(u.getEmail(), "faux")).getMessage());

        DbTestSupport.execute("UPDATE user SET account_status = 'ACTIVE' WHERE id = ?", u.getId());
        assertEquals(AccountStatus.ACTIVE, auth.login(u.getEmail(), "motdepasse1").getAccountStatus());
    }

    @Test
    @DisplayName("profil : les modifications sont enregistrées ; l'e-mail d'un autre compte est refusé")
    void updateProfile() {
        User a = register(uniqueEmail("pa"), uniquePhone(), Role.CLIENT);
        User b = register(uniqueEmail("pb"), uniquePhone(), Role.CLIENT);

        a.setFullName("  Nouveau Nom ");
        a.setPhone(uniquePhone());
        auth.updateProfile(a);
        assertEquals("Nouveau Nom", DbTestSupport.string("SELECT full_name FROM user WHERE id = ?", a.getId()));

        a.setEmail(b.getEmail());
        ServiceException e = assertThrows(ServiceException.class, () -> auth.updateProfile(a));
        assertEquals("Cet e-mail est déjà utilisé par un autre compte.", e.getMessage());
    }

    @Test
    @DisplayName("inscription : un mot de passe trop court ou vide est refusé")
    void weakPasswordRefused() {
        assertThrows(ServiceException.class, () -> auth.register(new RegistrationForm(
                "Faible", uniqueEmail("weak"), uniquePhone(), "abc", Role.CLIENT, ClientType.PARTICULIER)));
        assertThrows(ServiceException.class, () -> auth.register(new RegistrationForm(
                "Espaces", uniqueEmail("spaces"), uniquePhone(), "        ", Role.CLIENT, ClientType.PARTICULIER)));
    }

    @Test
    @DisplayName("profil : un compte supprimé → « Ce compte n'existe plus. »")
    void updateProfileOfDeletedAccount() {
        User ghost = new User("compte-fantome", "Fantôme", uniqueEmail("ghost"), Role.CLIENT);
        assertEquals("Ce compte n'existe plus.",
                assertThrows(ServiceException.class, () -> auth.updateProfile(ghost)).getMessage());
    }
}