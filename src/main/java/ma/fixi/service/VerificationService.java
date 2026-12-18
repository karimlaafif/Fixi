package ma.fixi.service;

import java.io.File;
import java.util.List;
import java.util.Optional;
import ma.fixi.model.ArtisanApplication;
import ma.fixi.model.ArtisanDocument;
import ma.fixi.model.VerificationStatus;

/** Vérification des artisans. Tables : {@code artisan_profile}, {@code artisan_document}. */
public interface VerificationService {

    /** Tous les dossiers, ceux à vérifier en premier. */
    List<ArtisanApplication> findAll();

    Optional<ArtisanApplication> find(String artisanId);

    /**
     * Décision de l'administrateur. L'artisan est prévenu par une notification.
     *
     * @param reason obligatoire pour un refus ou une suspension
     */
    void decide(String artisanId, VerificationStatus status, String reason);

    /** Dépose ou remplace un justificatif. Un dossier refusé repasse « à vérifier ». */
    void addDocument(String artisanId, ArtisanDocument.Type type, File file);
}
