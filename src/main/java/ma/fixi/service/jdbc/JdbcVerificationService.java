package ma.fixi.service.jdbc;

import java.io.File;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import ma.fixi.model.Artisan;
import ma.fixi.model.ArtisanApplication;
import ma.fixi.model.ArtisanDocument;
import ma.fixi.model.City;
import ma.fixi.model.Trade;
import ma.fixi.model.VerificationStatus;
import ma.fixi.service.ServiceException;
import ma.fixi.service.VerificationService;
import ma.fixi.util.FileStorage;

/** Dossiers des artisans et décisions de l'administrateur dans MySQL. */
public class JdbcVerificationService implements VerificationService {

    @Override
    public List<ArtisanApplication> findAll() {
        return Db.read("Impossible de charger les dossiers.", c -> load(c, ""));
    }

    @Override
    public Optional<ArtisanApplication> find(String artisanId) {
        return Db.read("Impossible de charger le dossier.", c -> load(c, "WHERE ap.user_id = ? ", artisanId).stream().findFirst());
    }

    private static List<ArtisanApplication> load(Connection c, String where, Object... args) throws SQLException {
        return Db.list(c, rs -> {
            Artisan a = new Artisan();
            a.setId(rs.getString("user_id"));
            a.setDisplayName(rs.getString("display_name"));
            a.setDescription(rs.getString("description"));
            a.setYearsOfExperience(rs.getInt("years_of_experience"));
            a.setAverageRating(rs.getDouble("average_rating"));
            a.setReviewCount(rs.getInt("review_count"));
            City city = new City();
            city.setId(rs.getString("city_id"));
            city.setNameFr(rs.getString("city_name"));
            a.setCity(city);
            if (rs.getString("trade_id") != null) {
                a.setTrade(new Trade(rs.getString("trade_id"), rs.getString("trade_name"), rs.getString("trade_name_ar"), true));
            }
            a.setPriceFrom(rs.getBigDecimal("rate"));
            VerificationStatus status = VerificationStatus.valueOf(rs.getString("verification_status"));
            a.setVerified(status == VerificationStatus.VERIFIED);
            List<ArtisanDocument> documents = Db.list(c, d -> new ArtisanDocument(
                            ArtisanDocument.Type.valueOf(d.getString("document_type")), d.getString("file_name"),
                            Path.of(d.getString("file_path")), d.getObject("uploaded_at", LocalDateTime.class)),
                    "SELECT document_type, file_name, file_path, uploaded_at FROM artisan_document WHERE artisan_id = ? "
                            + "ORDER BY document_type", a.getId());
            return new ArtisanApplication(a, status, rs.getString("email"), rs.getString("phone"),
                    rs.getObject("created_at", LocalDateTime.class), documents);
        }, "SELECT ap.user_id, ap.display_name, ap.description, ap.years_of_experience, ap.verification_status, "
                + "ap.average_rating, ap.review_count, u.email, u.phone, u.created_at, c.id AS city_id, c.name_fr AS city_name, "
                + "t.id AS trade_id, t.name_fr AS trade_name, t.name_ar AS trade_name_ar, at.indicative_rate_min AS rate "
                + "FROM artisan_profile ap JOIN user u ON u.id = ap.user_id JOIN city c ON c.id = ap.city_id "
                + "LEFT JOIN artisan_trade at ON at.artisan_id = ap.user_id AND at.trade_id = "
                + "(SELECT MIN(x.trade_id) FROM artisan_trade x WHERE x.artisan_id = ap.user_id) "
                + "LEFT JOIN trade t ON t.id = at.trade_id " + where
                + "ORDER BY FIELD(ap.verification_status, 'PENDING', 'VERIFIED', 'REJECTED', 'SUSPENDED'), u.created_at DESC, ap.display_name", args);
    }

    @Override
    public void decide(String artisanId, VerificationStatus status, String reason) {
        checkReason(status, reason);
        Db.run("Impossible d'enregistrer la décision.", c -> {
            if (Db.count(c, "SELECT COUNT(*) FROM artisan_profile WHERE user_id = ?", artisanId) == 0) {
                throw new ServiceException("Ce profil n'existe plus.");
            }
            Db.update(c, "UPDATE artisan_profile SET verification_status = ? WHERE user_id = ?", status, artisanId);
            JdbcNotificationService.push(c, artisanId, title(status), message(status, reason));
        });
    }

    /** Textes et règles communs aux implémentations JDBC et fictive. */
    public static void checkReason(VerificationStatus status, String reason) {
        if (!status.canWork() && (reason == null || reason.isBlank())) {
            throw new ServiceException("Indiquez le motif : l'artisan le recevra.");
        }
    }

    public static String title(VerificationStatus status) {
        return switch (status) {
            case VERIFIED -> "Profil validé";
            case REJECTED -> "Profil refusé";
            case SUSPENDED -> "Profil suspendu";
            case PENDING -> "Profil en cours de vérification";
        };
    }

    public static String message(VerificationStatus status, String reason) {
        return switch (status) {
            case VERIFIED -> "Votre profil est vérifié. Les clients voient maintenant le badge « Vérifié ».";
            case REJECTED -> "Motif : " + reason.trim() + ". Déposez un nouveau justificatif dans « Mon profil ».";
            case SUSPENDED -> "Motif : " + reason.trim() + ". Vous ne recevez plus de demandes.";
            case PENDING -> "L'équipe Fixi examine vos justificatifs.";
        };
    }

    @Override
    public void addDocument(String artisanId, ArtisanDocument.Type type, File file) {
        Path stored = FileStorage.store(file);
        Db.run("Impossible d'enregistrer le justificatif.", c -> {
            Db.update(c, "INSERT INTO artisan_document (id, artisan_id, document_type, file_name, file_path, uploaded_at) "
                            + "VALUES (?, ?, ?, ?, ?, ?) ON DUPLICATE KEY UPDATE file_name = VALUES(file_name), "
                            + "file_path = VALUES(file_path), uploaded_at = VALUES(uploaded_at)",
                    Db.newId(), artisanId, type, file.getName(), stored.toString(), LocalDateTime.now());
            Db.update(c, "UPDATE artisan_profile SET verification_status = 'PENDING' WHERE user_id = ? "
                    + "AND verification_status = 'REJECTED'", artisanId);
        });
    }
}
