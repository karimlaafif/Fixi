package ma.fixi.model;

import java.util.List;

/**
 * Devis d'un artisan pour une demande (table {@code quote}).
 *
 * @param versions de la plus récente à la plus ancienne ; la première est la version en vigueur
 */
public record Quote(String id, ServiceRequest request, Artisan artisan, Status status, List<QuoteVersion> versions) {

    public enum Status {
        SENT("En attente de réponse"), ACCEPTED("Accepté"), REFUSED("Refusé");

        private final String label;

        Status(String label) {
            this.label = label;
        }

        public String getLabel() {
            return label;
        }
    }

    public QuoteVersion current() {
        return versions.get(0);
    }
}
