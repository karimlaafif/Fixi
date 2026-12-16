package ma.fixi.service.jdbc;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.EnumSet;
import java.util.Set;
import java.util.UUID;
import ma.fixi.dto.RegistrationForm;
import ma.fixi.model.AccountStatus;
import ma.fixi.model.ClientType;
import ma.fixi.model.Role;
import ma.fixi.model.User;
import ma.fixi.service.AuthService;
import ma.fixi.service.ServiceException;
import ma.fixi.util.DBConnection;
import ma.fixi.util.Validators;
import org.mindrot.jbcrypt.BCrypt;

/** Authentification et gestion de compte basées sur les tables MySQL {@code user} et {@code user_role}. */
public class JdbcAuthService implements AuthService {

    @Override
    public User login(String email, String password) {
        if (email == null || email.isBlank() || password == null || password.isBlank()) {
            throw new ServiceException("E-mail ou mot de passe incorrect.");
        }

        String sqlUser = "SELECT id, full_name, client_type, email, phone, password_hash, account_status "
                + "FROM user WHERE LOWER(email) = LOWER(?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sqlUser)) {
            ps.setString(1, email.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    throw new ServiceException("E-mail ou mot de passe incorrect.");
                }

                String hash = rs.getString("password_hash");
                if (hash == null || !BCrypt.checkpw(password, hash)) {
                    throw new ServiceException("E-mail ou mot de passe incorrect.");
                }

                String statusStr = rs.getString("account_status");
                AccountStatus status = statusStr == null ? AccountStatus.ACTIVE : AccountStatus.valueOf(statusStr);
                if (status == AccountStatus.SUSPENDED) {
                    throw new ServiceException("Ce compte est suspendu. Contactez le support Fixi.");
                }

                User user = new User();
                user.setId(rs.getString("id"));
                user.setFullName(rs.getString("full_name"));
                String ct = rs.getString("client_type");
                if (ct != null && !ct.isBlank()) {
                    user.setClientType(ClientType.valueOf(ct));
                }
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setAccountStatus(status);

                loadRoles(c, user);
                return user;
            }
        } catch (SQLException e) {
            throw new ServiceException("Impossible de se connecter. Vérifiez la connexion à la base.", e);
        }
    }

    @Override
    public User register(RegistrationForm form) {
        if (form == null) {
            throw new ServiceException("Les données d'inscription sont obligatoires.");
        }
        if (form.fullName() == null || form.fullName().isBlank()) {
            throw new ServiceException("Le nom complet est obligatoire.");
        }
        if (form.email() == null || form.email().isBlank()) {
            throw new ServiceException("L'adresse e-mail est obligatoire.");
        }
        String passwordError = Validators.password(form.password());
        if (passwordError != null) {
            throw new ServiceException(passwordError);
        }
        if (form.role() == null) {
            throw new ServiceException("Le rôle du compte est obligatoire.");
        }

        String normalizedEmail = form.email().trim().toLowerCase();
        String normalizedPhone = normalizePhone(form.phone());
        String fullName = form.fullName().trim();

        ensureUniqueEmail(normalizedEmail, null);

        String userId = UUID.randomUUID().toString();
        String hash = BCrypt.hashpw(form.password(), BCrypt.gensalt(10));
        String clientTypeStr = (form.role() == Role.CLIENT && form.clientType() != null)
                ? form.clientType().name()
                : null;

        String insertUser = "INSERT INTO user (id, full_name, client_type, email, phone, password_hash, account_status) "
                + "VALUES (?, ?, ?, ?, ?, ?, 'ACTIVE')";
        String insertRole = "INSERT INTO user_role (user_id, role_code) VALUES (?, ?)";

        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                try (PreparedStatement ps = c.prepareStatement(insertUser)) {
                    ps.setString(1, userId);
                    ps.setString(2, fullName);
                    ps.setString(3, clientTypeStr);
                    ps.setString(4, normalizedEmail);
                    ps.setString(5, normalizedPhone);
                    ps.setString(6, hash);
                    ps.executeUpdate();
                }

                try (PreparedStatement ps = c.prepareStatement(insertRole)) {
                    ps.setString(1, userId);
                    ps.setString(2, form.role().name());
                    ps.executeUpdate();
                }

                if (form.role() == Role.ARTISAN) {
                    createInitialArtisanProfile(c, userId, fullName);
                }

                c.commit();

                User user = new User();
                user.setId(userId);
                user.setFullName(fullName);
                user.setEmail(normalizedEmail);
                user.setPhone(normalizedPhone);
                user.setClientType(form.role() == Role.CLIENT ? form.clientType() : null);
                user.setRoles(EnumSet.of(form.role()));
                user.setAccountStatus(AccountStatus.ACTIVE);
                return user;
            } catch (SQLIntegrityConstraintViolationException e) {
                JdbcHelper.rollbackQuietly(c);
                if (e.getMessage() != null && e.getMessage().toLowerCase().contains("phone")) {
                    throw new ServiceException("Ce numéro de téléphone est déjà utilisé.", e);
                }
                throw new ServiceException("Cet e-mail est déjà utilisé.", e);
            } catch (SQLException e) {
                JdbcHelper.rollbackQuietly(c);
                throw new ServiceException("Impossible de créer le compte.", e);
            } finally {
                JdbcHelper.restoreAutoCommit(c);
            }
        } catch (SQLException e) {
            throw new ServiceException("Impossible d'accéder à la base de données.", e);
        }
    }

    @Override
    public User updateProfile(User user) {
        if (user == null || user.getId() == null || user.getId().isBlank()) {
            throw new ServiceException("Identifiant utilisateur manquant.");
        }
        if (user.getEmail() == null || user.getEmail().isBlank()) {
            throw new ServiceException("L'adresse e-mail est obligatoire.");
        }

        String normalizedEmail = user.getEmail().trim().toLowerCase();
        String normalizedPhone = normalizePhone(user.getPhone());
        String fullName = user.getFullName() == null ? "" : user.getFullName().trim();

        ensureUniqueEmail(normalizedEmail, user.getId());

        String sql = "UPDATE user SET full_name = ?, email = ?, phone = ?, client_type = ? WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, fullName);
            ps.setString(2, normalizedEmail);
            ps.setString(3, normalizedPhone);
            ps.setString(4, user.getClientType() == null ? null : user.getClientType().name());
            ps.setString(5, user.getId());
            if (ps.executeUpdate() == 0) {
                throw new ServiceException("Ce compte n'existe plus.");
            }
            user.setFullName(fullName);
            user.setEmail(normalizedEmail);
            user.setPhone(normalizedPhone);
            return user;
        } catch (SQLIntegrityConstraintViolationException e) {
            if (e.getMessage() != null && e.getMessage().toLowerCase().contains("phone")) {
                throw new ServiceException("Ce numéro de téléphone est déjà utilisé par un autre compte.", e);
            }
            throw new ServiceException("Cet e-mail est déjà utilisé par un autre compte.", e);
        } catch (SQLException e) {
            throw new ServiceException("Impossible de mettre à jour le profil.", e);
        }
    }

    private String normalizePhone(String phone) {
        if (phone == null || phone.isBlank()) {
            return null;
        }
        return phone.trim();
    }

    private void ensureUniqueEmail(String email, String excludeUserId) {
        String sql = "SELECT 1 FROM user WHERE LOWER(email) = LOWER(?)"
                + (excludeUserId != null ? " AND id <> ?" : "") + " LIMIT 1";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            if (excludeUserId != null) {
                ps.setString(2, excludeUserId);
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    if (excludeUserId != null) {
                        throw new ServiceException("Cet e-mail est déjà utilisé par un autre compte.");
                    }
                    throw new ServiceException("Cet e-mail est déjà utilisé.");
                }
            }
        } catch (SQLException e) {
            throw new ServiceException("Impossible de vérifier l'adresse e-mail.", e);
        }
    }

    private void loadRoles(Connection c, User user) throws SQLException {
        String sqlRoles = "SELECT role_code FROM user_role WHERE user_id = ?";
        try (PreparedStatement ps = c.prepareStatement(sqlRoles)) {
            ps.setString(1, user.getId());
            try (ResultSet rs = ps.executeQuery()) {
                Set<Role> roles = EnumSet.noneOf(Role.class);
                while (rs.next()) {
                    roles.add(Role.valueOf(rs.getString("role_code")));
                }
                user.setRoles(roles);
            }
        }
    }

    private void createInitialArtisanProfile(Connection c, String userId, String displayName) throws SQLException {
        String findCity = "SELECT id FROM city WHERE is_active = TRUE ORDER BY name_fr LIMIT 1";
        String insertProfile = "INSERT INTO artisan_profile "
                + "(user_id, display_name, city_id, years_of_experience, verification_status, average_rating, review_count) "
                + "VALUES (?, ?, ?, 0, 'PENDING', 0, 0)";
        try (PreparedStatement psCity = c.prepareStatement(findCity);
             ResultSet rsCity = psCity.executeQuery()) {
            if (!rsCity.next()) {
                throw new ServiceException("Aucune ville active disponible pour créer le profil artisan.");
            }
            String cityId = rsCity.getString("id");
            try (PreparedStatement psProfile = c.prepareStatement(insertProfile)) {
                psProfile.setString(1, userId);
                psProfile.setString(2, displayName);
                psProfile.setString(3, cityId);
                psProfile.executeUpdate();
            }
        }
    }
}
