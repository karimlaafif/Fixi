package ma.fixi.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

/** Une version d'un devis (table {@code quote_version}). Une révision ajoute une version, sans effacer la précédente. */
public record QuoteVersion(int number, BigDecimal total, int durationDays, String note, LocalDateTime createdAt,
                           List<QuoteLine> lines) {
}
