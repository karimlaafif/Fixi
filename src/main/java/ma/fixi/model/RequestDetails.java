package ma.fixi.model;

import java.util.List;

/**
 * Tout ce qui entoure une demande : devis, avenants, facture, rendez-vous et photos.
 *
 * @param quotes      devis reçus, du moins cher au plus cher
 * @param invoice     {@code null} tant que l'artisan ne l'a pas émise
 * @param appointment {@code null} tant que l'intervention n'est pas planifiée
 */
public record RequestDetails(List<Quote> quotes, List<Amendment> amendments, Invoice invoice,
                             Appointment appointment, List<Attachment> attachments) {

    /** Devis accepté, ou {@code null}. */
    public Quote acceptedQuote() {
        return quotes.stream().filter(q -> q.status() == Quote.Status.ACCEPTED).findFirst().orElse(null);
    }

    /** Avenant qui attend la réponse du client, ou {@code null}. */
    public Amendment pendingAmendment() {
        return amendments.stream().filter(a -> a.status() == Amendment.Status.PENDING).findFirst().orElse(null);
    }
}
