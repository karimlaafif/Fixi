package ma.fixi.service.jdbc;

import java.time.LocalDate;
import java.util.List;
import ma.fixi.model.ClientType;
import ma.fixi.model.RequestStatus;
import ma.fixi.model.Urgency;
import ma.fixi.service.AnalyticsService;
import ma.fixi.view.operator.OpsRecord;

/** Lit l'activité réelle de la plateforme pour le portail opérateur. */
public class JdbcAnalyticsService implements AnalyticsService {

    private static final String RECORDS = """
            SELECT sr.reference, DATE(sr.created_at) AS created_on, c.name_fr AS city, t.name_fr AS trade, sr.status, sr.urgency,
                   u.client_type, u.full_name AS client,
                   IF(sr.status IN ('CANCELLED', 'EXPIRED'), 0, COALESCE(sr.accepted_quote_total, 0)) AS amount,
                   COALESCE(q.quotes, 0) AS quotes,
                   TIMESTAMPDIFF(MINUTE, sr.created_at, q.first_at) / 60 AS response_hours,
                   rv.rating, ap.display_name AS artisan, ap.verification_status
            FROM service_request sr
            JOIN user u ON u.id = sr.client_id
            JOIN city c ON c.id = sr.city_id
            JOIN trade t ON t.id = sr.trade_id
            LEFT JOIN (SELECT request_id, COUNT(*) AS quotes, MIN(created_at) AS first_at, MIN(artisan_id) AS any_artisan
                       FROM quote GROUP BY request_id) q ON q.request_id = sr.id
            LEFT JOIN review rv ON rv.request_id = sr.id
            LEFT JOIN artisan_profile ap ON ap.user_id = COALESCE(sr.assigned_artisan_id, IF(q.quotes = 1, q.any_artisan, NULL))
            ORDER BY sr.created_at DESC
            """;

    @Override
    public Snapshot load() {
        return Db.read("Impossible de charger les indicateurs. Vérifiez la connexion à la base.", c -> {
            List<OpsRecord> records = Db.list(c, rs -> {
                int quotes = rs.getInt("quotes");
                String type = rs.getString("client_type");
                String artisan = rs.getString("artisan");
                return new OpsRecord(rs.getString("reference"), rs.getObject("created_on", LocalDate.class),
                        rs.getString("city"), rs.getString("trade"), RequestStatus.valueOf(rs.getString("status")),
                        Urgency.valueOf(rs.getString("urgency")),
                        type == null ? ClientType.PARTICULIER : ClientType.valueOf(type), rs.getDouble("amount"), quotes,
                        quotes == 0 ? -1 : Math.max(0, rs.getDouble("response_hours")), rs.getInt("rating"),
                        artisan == null ? "—" : artisan, "VERIFIED".equals(rs.getString("verification_status")),
                        rs.getString("client"));
            }, RECORDS);
            return new Snapshot(records, names(c, "city"), names(c, "trade"));
        });
    }

    /** Noms proposés dans les filtres ; un nom désactivé reste présent s'il a déjà servi. */
    private static List<String> names(java.sql.Connection c, String table) throws java.sql.SQLException {
        String sql = table.equals("city")
                ? "SELECT DISTINCT name_fr FROM city x WHERE is_active OR EXISTS (SELECT 1 FROM service_request WHERE city_id = x.id) ORDER BY name_fr"
                : "SELECT DISTINCT name_fr FROM trade x WHERE is_active OR EXISTS (SELECT 1 FROM service_request WHERE trade_id = x.id) ORDER BY name_fr";
        return Db.list(c, rs -> rs.getString(1), sql);
    }
}
