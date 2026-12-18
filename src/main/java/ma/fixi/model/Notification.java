package ma.fixi.model;

import java.time.LocalDateTime;

/** Notification affichée dans la cloche de la barre du haut (table {@code notification}). */
public record Notification(String id, String title, String body, LocalDateTime createdAt, boolean read) {
}
