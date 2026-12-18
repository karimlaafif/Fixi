package ma.fixi.dto;

import java.math.BigDecimal;
import java.util.List;
import ma.fixi.model.QuoteLine;
import ma.fixi.service.ServiceException;

/** Devis saisi par l'artisan. */
public record QuoteForm(List<QuoteLine> lines, int durationDays, String note) {

    private static final BigDecimal MAX_TOTAL = new BigDecimal("9999999999.99");

    public BigDecimal total() {
        return lines.stream().map(QuoteLine::total).reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    /** Règles communes à toutes les implémentations du service. */
    public void validate() {
        if (lines == null || lines.isEmpty()) {
            throw new ServiceException("Ajoutez au moins une ligne au devis.");
        }
        for (QuoteLine l : lines) {
            if (l.label() == null || l.label().isBlank() || l.label().length() > 200) {
                throw new ServiceException("Chaque ligne doit avoir une description (200 caractères maximum).");
            }
            if (l.quantity() == null || l.quantity().signum() <= 0 || l.unitPrice() == null || l.unitPrice().signum() < 0) {
                throw new ServiceException("Vérifiez la quantité et le prix de « " + l.label() + " ».");
            }
        }
        if (total().signum() <= 0 || total().compareTo(MAX_TOTAL) > 0) {
            throw new ServiceException("Le total du devis n'est pas valide.");
        }
        if (durationDays < 1 || durationDays > 365) {
            throw new ServiceException("La durée doit être comprise entre 1 et 365 jours.");
        }
        if (note != null && note.length() > 500) {
            throw new ServiceException("La note dépasse 500 caractères.");
        }
    }
}
