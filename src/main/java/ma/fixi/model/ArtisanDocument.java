package ma.fixi.model;

import java.nio.file.Path;
import java.time.LocalDateTime;

/** Justificatif déposé par un artisan (table {@code artisan_document}). */
public record ArtisanDocument(Type type, String fileName, Path path, LocalDateTime uploadedAt) {

    public enum Type {
        IDENTITY("Pièce d'identité"),
        ICE("ICE ou statut d'auto-entrepreneur"),
        INSURANCE("Attestation d'assurance");

        private final String label;

        Type(String label) {
            this.label = label;
        }

        public String getLabel() {
            return label;
        }
    }
}
