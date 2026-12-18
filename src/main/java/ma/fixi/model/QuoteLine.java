package ma.fixi.model;

import java.math.BigDecimal;
import java.math.RoundingMode;

/** Ligne d'un devis (table {@code quote_line}). Prix TTC en MAD. */
public record QuoteLine(String label, BigDecimal quantity, BigDecimal unitPrice) {

    public BigDecimal total() {
        return quantity.multiply(unitPrice).setScale(2, RoundingMode.HALF_UP);
    }
}
