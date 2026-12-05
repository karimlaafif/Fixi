package ma.fixi.bugs;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import ma.fixi.model.AccountStatus;
import ma.fixi.model.ClientType;
import ma.fixi.model.Role;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Cohérence entre le code Java et les scripts SQL du dépôt. Lit {@code src/main/resources/db/schema.sql}
 * (le répertoire de travail de Maven est la racine du projet).
 */
class DatabaseSchemaConsistencyTest {

    private static final Path SCHEMA = Path.of("src/main/resources/db/schema.sql");

    /** Tables utilisées par les requêtes SQL des services JDBC. */
    private static final List<String> TABLES_USED_BY_JDBC = List.of(
            "user", "user_role", "trade", "city", "artisan_profile", "artisan_trade", "artisan_coverage",
            "service_request", "request_recipient", "request_attachment", "status_event", "review", "appointment",
            "conversation", "message");

    private static String schema() throws IOException {
        return Files.readString(SCHEMA);
    }

    /** Valeurs de l'ENUM SQL de la colonne donnée, ex. {@code enumValues(sql, "role_code")}. */
    private static List<String> enumValues(String sql, String column) {
        Matcher m = Pattern.compile(column + "\\s+ENUM\\(([^)]*)\\)").matcher(sql);
        assertTrue(m.find(), "colonne ENUM introuvable : " + column);
        List<String> values = new ArrayList<>();
        Matcher v = Pattern.compile("'([^']+)'").matcher(m.group(1));
        while (v.find()) {
            values.add(v.group(1));
        }
        return values;
    }

    @Test
    @DisplayName("user.account_status : l'ENUM SQL correspond à AccountStatus")
    void accountStatusMatches() throws IOException {
        List<String> expected = new ArrayList<>();
        for (AccountStatus s : AccountStatus.values()) {
            expected.add(s.name());
        }
        assertEquals(expected, enumValues(schema(), "account_status"));
    }

    @Test
    @DisplayName("user.client_type : l'ENUM SQL correspond à ClientType")
    void clientTypeMatches() throws IOException {
        List<String> expected = new ArrayList<>();
        for (ClientType t : ClientType.values()) {
            expected.add(t.name());
        }
        assertEquals(expected, enumValues(schema(), "client_type"));
    }

    @Test
    @Tag("known-bug")
    @DisplayName("BUG-15 : user_role.role_code doit accepter tous les rôles de l'enum Role (OPERATOR manquant)")
    void bug15_roleEnumMatchesSchema() throws IOException {
        List<String> sqlRoles = enumValues(schema(), "role_code");
        for (Role r : Role.values()) {
            assertTrue(sqlRoles.contains(r.name()),
                    "Rôle " + r.name() + " absent de l'ENUM role_code : INSERT impossible pour ce rôle");
        }
    }

    @Test
    @Tag("known-bug")
    @DisplayName("BUG-16 : schema.sql doit créer toutes les tables utilisées par les services JDBC")
    void bug16_schemaDefinesAllTables() throws IOException {
        String sql = schema().toLowerCase();
        List<String> missing = new ArrayList<>();
        for (String table : TABLES_USED_BY_JDBC) {
            if (!Pattern.compile("create table if not exists\\s+" + table + "\\s*\\(").matcher(sql).find()) {
                missing.add(table);
            }
        }
        assertTrue(missing.isEmpty(), "Tables absentes de schema.sql : " + missing
                + " (le SQL existe seulement dans docs/INTEGRATION_BACKEND.md, section 8)");
    }
}