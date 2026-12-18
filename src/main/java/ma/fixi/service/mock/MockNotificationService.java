package ma.fixi.service.mock;

import java.util.List;
import ma.fixi.model.Notification;
import ma.fixi.service.NotificationService;

/** Notifications fictives en mémoire. */
public class MockNotificationService implements NotificationService {

    private final MockStore store;

    public MockNotificationService(MockStore store) {
        this.store = store;
    }

    @Override
    public List<Notification> findRecent(String userId) {
        synchronized (store.notifications) {
            return store.notifications.getOrDefault(userId, List.of()).stream().limit(30).toList();
        }
    }

    @Override
    public int countUnread(String userId) {
        return (int) findRecent(userId).stream().filter(n -> !n.read()).count();
    }

    @Override
    public void markAllRead(String userId) {
        synchronized (store.notifications) {
            if (store.notifications.containsKey(userId)) {
                store.notifications.get(userId).replaceAll(n ->
                        new Notification(n.id(), n.title(), n.body(), n.createdAt(), true));
            }
        }
    }
}
