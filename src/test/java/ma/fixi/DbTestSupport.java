package ma.fixi.service.jdbc;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import ma.fixi.util.DBConnection;
import org.junit.jupiter.api.Assumptions;

/**
 * Outils communs aux tests d'intégration MySQL.
 * Les tests sont IGNORÉS (et non en échec) quand la base n'est pas joignable ou que les tables
 * de l'itération 2 n'existent pas : le build Maven reste utilisable sans MySQL.
 */
final class DbTestSupport {

    private static Boolean ready;

    private DbTestSupport() {
    }

    /** Vrai si MySQL répond et que les tables de demandes existent (schema.sql + SQL de la section 8). */
    static synchronized boolean databaseReady() {
        if (ready == null) {
            try (Connection c = DBConnection.getConnection();
                 PreparedStatement ps = c.prepareStatement("SELECT 1 FROM service_request LIMIT 1");
                 ResultSet rs = ps.executeQuery()) {
                ready = true;
            } catch (SQLException e) {
                ready = false;
            }
        }
        return ready;
    }

    static void assumeDatabase() {
        Assumptions.assumeTrue(databaseReady(),
                "Base MySQL « fixi » indisponible ou incomplète : test d'intégration ignoré.");
    }

    /** Exécute une requête de comptage / valeur numérique. */
    static long count(String sql, Object... params) {
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            bind(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getLong(1) : 0;
            }
        } catch (SQLException e) {
            throw new IllegalStateException("Requête de test impossible : " + sql, e);
        }
    }

    /** Lit une valeur texte (première colonne de la première ligne), ou {@code null}. */
    static String string(String sql, Object... params) {
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            bind(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getString(1) : null;
            }
        } catch (SQLException e) {
            throw new IllegalStateException("Requête de test impossible : " + sql, e);
        }
    }

    /** Exécute un INSERT / UPDATE / DELETE de préparation ou de nettoyage. */
    static void execute(String sql, Object... params) {
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            bind(ps, params);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Requête de test impossible : " + sql, e);
        }
    }

    private static void bind(PreparedStatement ps, Object[] params) throws SQLException {
        for (int i = 0; i < params.length; i++) {
            ps.setObject(i + 1, params[i]);
        }
    }
}