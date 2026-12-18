package ma.fixi.service.jdbc;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import ma.fixi.service.ServiceException;
import ma.fixi.util.DBConnection;

/** Raccourcis JDBC partagés : requêtes préparées et transactions. Aucune valeur n'est concaténée dans le SQL. */
final class Db {

    @FunctionalInterface
    interface Work<T> {
        T run(Connection c) throws SQLException;
    }

    @FunctionalInterface
    interface Action {
        void run(Connection c) throws SQLException;
    }

    @FunctionalInterface
    interface Mapper<T> {
        T map(ResultSet rs) throws SQLException;
    }

    private Db() {
    }

    static String newId() {
        return UUID.randomUUID().toString();
    }

    /** Lecture. {@code error} est le message montré à l'utilisateur si la base ne répond pas. */
    static <T> T read(String error, Work<T> work) {
        try (Connection c = DBConnection.getConnection()) {
            return work.run(c);
        } catch (SQLException e) {
            throw new ServiceException(error, e);
        }
    }

    /** Écriture dans une transaction : tout est enregistré, ou rien. */
    static <T> T tx(String error, Work<T> work) {
        try (Connection c = DBConnection.getConnection()) {
            c.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
            c.setAutoCommit(false);
            try {
                T result = work.run(c);
                c.commit();
                return result;
            } catch (SQLException | RuntimeException e) {
                c.rollback();
                throw e;
            }
        } catch (SQLException e) {
            throw new ServiceException(error, e);
        }
    }

    static void run(String error, Action action) {
        tx(error, c -> {
            action.run(c);
            return null;
        });
    }

    static <T> List<T> list(Connection c, Mapper<T> mapper, String sql, Object... args) throws SQLException {
        try (PreparedStatement ps = prepare(c, sql, args); ResultSet rs = ps.executeQuery()) {
            List<T> out = new ArrayList<>();
            while (rs.next()) {
                out.add(mapper.map(rs));
            }
            return out;
        }
    }

    /** Première ligne, ou {@code null}. */
    static <T> T one(Connection c, Mapper<T> mapper, String sql, Object... args) throws SQLException {
        List<T> rows = list(c, mapper, sql, args);
        return rows.isEmpty() ? null : rows.get(0);
    }

    static int count(Connection c, String sql, Object... args) throws SQLException {
        return one(c, rs -> rs.getInt(1), sql, args);
    }

    static int update(Connection c, String sql, Object... args) throws SQLException {
        try (PreparedStatement ps = prepare(c, sql, args)) {
            return ps.executeUpdate();
        }
    }

    private static PreparedStatement prepare(Connection c, String sql, Object... args) throws SQLException {
        PreparedStatement ps = c.prepareStatement(sql);
        for (int i = 0; i < args.length; i++) {
            ps.setObject(i + 1, args[i] instanceof Enum<?> e ? e.name() : args[i]);
        }
        return ps;
    }
}
