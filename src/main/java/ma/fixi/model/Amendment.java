package ma.fixi.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/** Avenant à un devis accepté (table {@code quote_amendment}). Le montant peut être négatif (remise). */
public record Amendment(String id, String label, BigDecimal amount, Status status, LocalDateTime createdAt) {

    public enum Status {
        PENDING("En attente"), ACCEPTED("Accepté"), REFUSED("Refusé");

        private final String label;

        Status(String label) {
            this.label = label;
        }

        public String getLabel() {
            return label;
        }
    }
}
