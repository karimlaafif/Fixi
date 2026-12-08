package ma.fixi.service.jdbc;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;

/**
 * Package-private JDBC utilities for transaction rollback and MySQL/MariaDB error classification.
 */
final class JdbcHelper {

    private JdbcHelper() {
    }

    static void rollbackQuietly(Connection conn) {
        if (conn != null) {
            try {
                conn.rollback();
            } catch (SQLException ignored) {
                // Best-effort rollback when handling an earlier exception.
            }
        }
    }

    static void restoreAutoCommit(Connection conn) {
        if (conn != null) {
            try {
                conn.setAutoCommit(true);
            } catch (SQLException ignored) {
                // Connection will be closed right after.
            }
        }
    }

    static boolean isDuplicateKey(SQLException e) {
        return e instanceof SQLIntegrityConstraintViolationException && e.getErrorCode() == 1062;
    }

    static boolean isForeignKeyViolation(SQLException e) {
        int code = e.getErrorCode();
        return e instanceof SQLIntegrityConstraintViolationException && (code == 1451 || code == 1452);
    }

    static boolean isCheckViolation(SQLException e) {
        int code = e.getErrorCode();
        return code == 4025 || code == 3819;
    }
}
