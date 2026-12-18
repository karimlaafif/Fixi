package ma.fixi.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/** Facture émise après validation des travaux (table {@code invoice}). */
public record Invoice(String number, BigDecimal total, LocalDateTime issuedAt) {
}
