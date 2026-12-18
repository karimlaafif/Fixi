package ma.fixi.model;

import java.time.LocalDateTime;
import java.util.List;

/** Dossier d'un artisan vu par l'administrateur : profil, coordonnées et justificatifs. */
public record ArtisanApplication(Artisan artisan, VerificationStatus status, String email, String phone,
                                 LocalDateTime registeredAt, List<ArtisanDocument> documents) {

    public ArtisanDocument document(ArtisanDocument.Type type) {
        return documents.stream().filter(d -> d.type() == type).findFirst().orElse(null);
    }
}
