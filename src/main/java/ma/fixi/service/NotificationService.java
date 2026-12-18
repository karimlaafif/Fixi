package ma.fixi.service;

import java.util.List;
import ma.fixi.model.Notification;

/** Notifications dans l'application. Table : {@code notification}. */
public interface NotificationService {

    /** Les 30 dernières, de la plus récente à la plus ancienne. */
    List<Notification> findRecent(String userId);

    int countUnread(String userId);

    void markAllRead(String userId);
}
