package ma.fixi.service.jdbc;

import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;
import ma.fixi.model.Notification;
import ma.fixi.service.NotificationService;

/** Notifications enregistrées dans la table {@code notification}. */
public class JdbcNotificationService implements NotificationService {

    /** Ajoute une notification dans la transaction de l'action qui la provoque. Ignore une répétition non lue. */
    static void push(Connection c, String userId, String title, String body) throws SQLException {
        String text = body.length() > 500 ? body.substring(0, 497) + "…" : body;
        if (Db.count(c, "SELECT COUNT(*) FROM notification WHERE user_id = ? AND title = ? AND body = ? AND read_at IS NULL",
                userId, title, text) == 0) {
            Db.update(c, "INSERT INTO notification (id, user_id, title, body, created_at) VALUES (?, ?, ?, ?, ?)",
                    Db.newId(), userId, title, text, LocalDateTime.now());
        }
    }

    @Override
    public List<Notification> findRecent(String userId) {
        return Db.read("Impossible de charger les notifications.", c -> Db.list(c, rs -> new Notification(
                        rs.getString("id"), rs.getString("title"), rs.getString("body"),
                        rs.getObject("created_at", LocalDateTime.class), rs.getObject("read_at") != null),
                "SELECT id, title, body, created_at, read_at FROM notification WHERE user_id = ? "
                        + "ORDER BY created_at DESC LIMIT 30", userId));
    }

    @Override
    public int countUnread(String userId) {
        return Db.read("Impossible de charger les notifications.",
                c -> Db.count(c, "SELECT COUNT(*) FROM notification WHERE user_id = ? AND read_at IS NULL", userId));
    }

    @Override
    public void markAllRead(String userId) {
        Db.run("Impossible de mettre à jour les notifications.",
                c -> Db.update(c, "UPDATE notification SET read_at = NOW() WHERE user_id = ? AND read_at IS NULL", userId));
    }
}
