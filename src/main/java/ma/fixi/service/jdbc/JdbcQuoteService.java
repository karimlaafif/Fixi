package ma.fixi.service.jdbc;

import java.math.BigDecimal;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import ma.fixi.dto.QuoteForm;
import ma.fixi.model.Amendment;
import ma.fixi.model.Artisan;
import ma.fixi.model.Attachment;
import ma.fixi.model.Invoice;
import ma.fixi.model.Quote;
import ma.fixi.model.QuoteLine;
import ma.fixi.model.QuoteVersion;
import ma.fixi.model.RequestDetails;
import ma.fixi.model.RequestStatus;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.VerificationStatus;
import ma.fixi.service.QuoteService;
import ma.fixi.service.ServiceException;
import ma.fixi.util.Formats;

/** Devis versionnés, avenants et factures dans MySQL. */
public class JdbcQuoteService implements QuoteService {

    private static final String QUOTE = "SELECT q.id, q.request_id, q.artisan_id, q.status, ap.display_name, "
            + "ap.average_rating, ap.review_count, ap.verification_status, ap.years_of_experience "
            + "FROM quote q JOIN artisan_profile ap ON ap.user_id = q.artisan_id ";

    @Override
    public RequestDetails findDetails(String requestId) {
        return Db.read("Impossible de charger le détail de la demande.", c -> {
            ServiceRequest request = JdbcRequestService.get(c, requestId, false);
            List<Quote> quotes = new ArrayList<>(quotes(c, request, QUOTE + "WHERE q.request_id = ?", requestId));
            quotes.sort(Comparator.comparing(q -> q.current().total()));
            List<Amendment> amendments = Db.list(c, rs -> new Amendment(rs.getString("id"), rs.getString("label"),
                            rs.getBigDecimal("amount"), Amendment.Status.valueOf(rs.getString("status")),
                            rs.getObject("created_at", LocalDateTime.class)),
                    "SELECT a.id, a.label, a.amount, a.status, a.created_at FROM quote_amendment a "
                            + "JOIN quote q ON q.id = a.quote_id WHERE q.request_id = ? ORDER BY a.created_at", requestId);
            var appointments = JdbcAgendaService.appointments(c, "WHERE a.request_id = ?", requestId);
            List<Attachment> files = Db.list(c, rs -> new Attachment(rs.getString("file_name"), Path.of(rs.getString("file_path"))),
                    "SELECT file_name, file_path FROM request_attachment WHERE request_id = ? ORDER BY sort_order", requestId);
            return new RequestDetails(quotes, amendments, invoice(c, requestId),
                    appointments.isEmpty() ? null : appointments.get(0), files);
        });
    }

    @Override
    public List<Quote> findOpenByArtisan(String artisanId) {
        return Db.read("Impossible de charger vos devis.", c -> quotes(c, null, QUOTE
                + "JOIN service_request sr ON sr.id = q.request_id "
                + "WHERE q.artisan_id = ? AND sr.status IN ('SENT', 'QUOTE_RECEIVED') ORDER BY q.created_at DESC", artisanId));
    }

    @Override
    public void send(String artisanId, String requestId, QuoteForm form) {
        form.validate();
        Db.run("Impossible d'envoyer le devis.", c -> {
            ServiceRequest r = JdbcRequestService.get(c, requestId, true);
            if (r.getStatus() != RequestStatus.SENT && r.getStatus() != RequestStatus.QUOTE_RECEIVED) {
                throw new ServiceException("Cette demande n'accepte plus de devis.");
            }
            String state = Db.one(c, rs -> rs.getString(1),
                    "SELECT verification_status FROM artisan_profile WHERE user_id = ?", artisanId);
            if (state == null || !VerificationStatus.valueOf(state).canWork()) {
                throw new ServiceException("Votre profil ne permet pas d'envoyer de devis. Contactez le support Fixi.");
            }
            if (Db.update(c, "UPDATE request_recipient SET response_status = 'QUOTED' WHERE request_id = ? AND artisan_id = ? "
                    + "AND response_status <> 'DECLINED'", requestId, artisanId) == 0
                    && Db.count(c, "SELECT COUNT(*) FROM request_recipient WHERE request_id = ? AND artisan_id = ? "
                    + "AND response_status <> 'DECLINED'", requestId, artisanId) == 0) {
                throw new ServiceException("Cette demande ne vous a pas été adressée.");
            }
            LocalDateTime now = LocalDateTime.now();
            String quoteId = Db.one(c, rs -> rs.getString(1),
                    "SELECT id FROM quote WHERE request_id = ? AND artisan_id = ?", requestId, artisanId);
            boolean revision = quoteId != null;
            if (revision) {
                Db.update(c, "UPDATE quote SET status = 'SENT' WHERE id = ?", quoteId);
            } else {
                quoteId = Db.newId();
                Db.update(c, "INSERT INTO quote (id, request_id, artisan_id, created_at) VALUES (?, ?, ?, ?)",
                        quoteId, requestId, artisanId, now);
            }
            int number = Db.count(c, "SELECT COALESCE(MAX(version_no), 0) + 1 FROM quote_version WHERE quote_id = ?", quoteId);
            String versionId = Db.newId();
            Db.update(c, "INSERT INTO quote_version (id, quote_id, version_no, total, duration_days, note, created_at) "
                            + "VALUES (?, ?, ?, ?, ?, ?, ?)", versionId, quoteId, number, form.total(), form.durationDays(),
                    form.note() == null || form.note().isBlank() ? null : form.note().trim(), now);
            int position = 1;
            for (QuoteLine l : form.lines()) {
                Db.update(c, "INSERT INTO quote_line (version_id, position, label, quantity, unit_price) VALUES (?, ?, ?, ?, ?)",
                        versionId, position++, l.label().trim(), l.quantity(), l.unitPrice());
            }
            if (r.getStatus() == RequestStatus.SENT) {
                JdbcRequestService.changeStatus(c, r, RequestStatus.QUOTE_RECEIVED, artisanId);
            }
            JdbcNotificationService.push(c, r.getClientId(), revision ? "Devis mis à jour" : "Nouveau devis",
                    artisanName(c, artisanId) + " propose " + Formats.mad(form.total()) + " pour « " + r.getTitle() + " ».");
        });
    }

    @Override
    public void accept(String clientId, String quoteId) {
        Db.run("Impossible d'accepter le devis.", c -> {
            Quote q = lockForClient(c, clientId, quoteId);
            ServiceRequest r = q.request();
            Db.update(c, "UPDATE quote SET status = IF(id = ?, 'ACCEPTED', 'REFUSED') WHERE request_id = ?", quoteId, r.getId());
            Db.update(c, "UPDATE service_request SET assigned_artisan_id = ?, accepted_quote_total = ? WHERE id = ?",
                    q.artisan().getId(), q.current().total(), r.getId());
            JdbcRequestService.changeStatus(c, r, RequestStatus.QUOTE_ACCEPTED, clientId);
            JdbcNotificationService.push(c, q.artisan().getId(), "Devis accepté",
                    r.getClientName() + " a accepté votre devis pour « " + r.getTitle() + " ». Planifiez l'intervention dans votre agenda.");
            for (String other : Db.list(c, rs -> rs.getString(1),
                    "SELECT artisan_id FROM quote WHERE request_id = ? AND id <> ?", r.getId(), quoteId)) {
                JdbcNotificationService.push(c, other, "Devis non retenu",
                        "Un autre artisan a été choisi pour « " + r.getTitle() + " ».");
            }
        });
    }

    @Override
    public void refuse(String clientId, String quoteId) {
        Db.run("Impossible de refuser le devis.", c -> {
            Quote q = lockForClient(c, clientId, quoteId);
            ServiceRequest r = q.request();
            Db.update(c, "UPDATE quote SET status = 'REFUSED' WHERE id = ?", quoteId);
            if (Db.count(c, "SELECT COUNT(*) FROM quote WHERE request_id = ? AND status = 'SENT'", r.getId()) == 0) {
                JdbcRequestService.changeStatus(c, r, RequestStatus.SENT, clientId);
            }
            JdbcNotificationService.push(c, q.artisan().getId(), "Devis refusé", r.getClientName()
                    + " a refusé votre devis pour « " + r.getTitle() + " ». Vous pouvez envoyer une nouvelle version.");
        });
    }

    @Override
    public void proposeAmendment(String artisanId, String requestId, String label, BigDecimal amount) {
        Db.run("Impossible d'envoyer l'avenant.", c -> {
            ServiceRequest r = JdbcRequestService.getForArtisan(c, artisanId, requestId);
            checkAmendment(r, label, amount);
            if (pendingAmendments(c, requestId) > 0) {
                throw new ServiceException("Un avenant attend déjà la réponse du client.");
            }
            String quoteId = Db.one(c, rs -> rs.getString(1),
                    "SELECT id FROM quote WHERE request_id = ? AND status = 'ACCEPTED'", requestId);
            if (quoteId == null) {
                throw new ServiceException("Aucun devis accepté pour cette demande.");
            }
            Db.update(c, "INSERT INTO quote_amendment (id, quote_id, label, amount, created_at) VALUES (?, ?, ?, ?, ?)",
                    Db.newId(), quoteId, label.trim(), amount, LocalDateTime.now());
            JdbcNotificationService.push(c, r.getClientId(), "Avenant à valider", artisanName(c, artisanId)
                    + " propose une modification de " + Formats.mad(amount) + " pour « " + r.getTitle() + " ».");
        });
    }

    /** Règles d'un avenant, communes aux implémentations JDBC et fictive. */
    public static void checkAmendment(ServiceRequest r, String label, BigDecimal amount) {
        if (r.getStatus() != RequestStatus.QUOTE_ACCEPTED && r.getStatus() != RequestStatus.SCHEDULED
                && r.getStatus() != RequestStatus.IN_PROGRESS) {
            throw new ServiceException("Un avenant n'est possible qu'avant la fin des travaux.");
        }
        if (label == null || label.isBlank() || label.length() > 200) {
            throw new ServiceException("Décrivez la modification (200 caractères maximum).");
        }
        if (amount == null || amount.signum() == 0) {
            throw new ServiceException("Saisissez un montant différent de 0.");
        }
        BigDecimal total = r.getAcceptedQuoteTotal() == null ? BigDecimal.ZERO : r.getAcceptedQuoteTotal();
        if (total.add(amount).signum() <= 0) {
            throw new ServiceException("La remise ne peut pas dépasser le montant du devis.");
        }
    }

    @Override
    public void decideAmendment(String clientId, String amendmentId, boolean accept) {
        Db.run("Impossible d'enregistrer votre réponse.", c -> {
            String requestId = Db.one(c, rs -> rs.getString(1), "SELECT q.request_id FROM quote_amendment a "
                    + "JOIN quote q ON q.id = a.quote_id WHERE a.id = ?", amendmentId);
            if (requestId == null) {
                throw new ServiceException("Avenant introuvable.");
            }
            ServiceRequest r = JdbcRequestService.get(c, requestId, true);
            requireClient(r, clientId);
            BigDecimal amount = Db.one(c, rs -> rs.getBigDecimal(1),
                    "SELECT amount FROM quote_amendment WHERE id = ?", amendmentId);
            if (Db.update(c, "UPDATE quote_amendment SET status = ?, decided_at = NOW() WHERE id = ? AND status = 'PENDING'",
                    accept ? "ACCEPTED" : "REFUSED", amendmentId) == 0) {
                throw new ServiceException("Vous avez déjà répondu à cet avenant.");
            }
            if (accept) {
                Db.update(c, "UPDATE service_request SET accepted_quote_total = accepted_quote_total + ? WHERE id = ?",
                        amount, requestId);
            }
            JdbcNotificationService.push(c, r.getAssignedArtisan().getId(), accept ? "Avenant accepté" : "Avenant refusé",
                    r.getClientName() + (accept ? " a accepté" : " a refusé") + " la modification de " + Formats.mad(amount)
                            + " pour « " + r.getTitle() + " ».");
        });
    }

    @Override
    public Invoice issueInvoice(String artisanId, String requestId) {
        return Db.tx("Impossible d'émettre la facture.", c -> {
            ServiceRequest r = JdbcRequestService.getForArtisan(c, artisanId, requestId);
            if (!r.getStatus().isFinished()) {
                throw new ServiceException("La facture s'émet après la validation des travaux par le client.");
            }
            Invoice existing = invoice(c, requestId);
            if (existing != null) {
                return existing;
            }
            LocalDateTime now = LocalDateTime.now();
            String prefix = "F-" + now.getYear() + "-";
            // FOR UPDATE : deux artisans qui facturent en même temps n'obtiennent pas le même numéro.
            int next = Db.count(c, "SELECT COALESCE(MAX(CAST(SUBSTRING(number, 8) AS UNSIGNED)), 0) + 1 FROM invoice "
                    + "WHERE number LIKE ? FOR UPDATE", prefix + "%");
            String number = prefix + String.format("%04d", next);
            Db.update(c, "INSERT INTO invoice (id, number, request_id, total, issued_at) VALUES (?, ?, ?, ?, ?)",
                    Db.newId(), number, requestId, r.getAcceptedQuoteTotal(), now);
            JdbcNotificationService.push(c, r.getClientId(), "Facture disponible", "La facture " + number + " de "
                    + Formats.mad(r.getAcceptedQuoteTotal()) + " pour « " + r.getTitle() + " » est disponible.");
            return new Invoice(number, r.getAcceptedQuoteTotal(), now);
        });
    }

    static int pendingAmendments(Connection c, String requestId) throws SQLException {
        return Db.count(c, "SELECT COUNT(*) FROM quote_amendment a JOIN quote q ON q.id = a.quote_id "
                + "WHERE q.request_id = ? AND a.status = 'PENDING'", requestId);
    }

    static String artisanName(Connection c, String artisanId) throws SQLException {
        return Db.one(c, rs -> rs.getString(1), "SELECT display_name FROM artisan_profile WHERE user_id = ?", artisanId);
    }

    private static Invoice invoice(Connection c, String requestId) throws SQLException {
        return Db.one(c, rs -> new Invoice(rs.getString("number"), rs.getBigDecimal("total"),
                        rs.getObject("issued_at", LocalDateTime.class)),
                "SELECT number, total, issued_at FROM invoice WHERE request_id = ?", requestId);
    }

    /** Verrouille la demande et vérifie que ce client peut répondre à ce devis. */
    private static Quote lockForClient(Connection c, String clientId, String quoteId) throws SQLException {
        String requestId = Db.one(c, rs -> rs.getString(1), "SELECT request_id FROM quote WHERE id = ?", quoteId);
        if (requestId == null) {
            throw new ServiceException("Devis introuvable.");
        }
        ServiceRequest r = JdbcRequestService.get(c, requestId, true);
        requireClient(r, clientId);
        Quote q = quotes(c, r, QUOTE + "WHERE q.id = ?", quoteId).get(0);
        if (r.getStatus() != RequestStatus.QUOTE_RECEIVED || q.status() != Quote.Status.SENT) {
            throw new ServiceException("Ce devis n'attend plus de réponse. Actualisez la page.");
        }
        return q;
    }

    private static void requireClient(ServiceRequest r, String clientId) {
        if (!r.getClientId().equals(clientId)) {
            throw new ServiceException("Cette demande ne vous appartient pas.");
        }
    }

    private static List<Quote> quotes(Connection c, ServiceRequest known, String sql, Object... args) throws SQLException {
        record Row(String id, String requestId, Artisan artisan, Quote.Status status) {
        }
        List<Row> rows = Db.list(c, rs -> {
            Artisan a = new Artisan();
            a.setId(rs.getString("artisan_id"));
            a.setDisplayName(rs.getString("display_name"));
            a.setAverageRating(rs.getDouble("average_rating"));
            a.setReviewCount(rs.getInt("review_count"));
            a.setYearsOfExperience(rs.getInt("years_of_experience"));
            a.setVerified("VERIFIED".equals(rs.getString("verification_status")));
            return new Row(rs.getString("id"), rs.getString("request_id"), a, Quote.Status.valueOf(rs.getString("status")));
        }, sql, args);
        List<Quote> out = new ArrayList<>();
        for (Row row : rows) {
            ServiceRequest r = known != null ? known : JdbcRequestService.get(c, row.requestId(), false);
            List<QuoteVersion> versions = Db.list(c, rs -> new QuoteVersion(rs.getInt("version_no"), rs.getBigDecimal("total"),
                            rs.getInt("duration_days"), rs.getString("note"), rs.getObject("created_at", LocalDateTime.class),
                            Db.list(c, l -> new QuoteLine(l.getString("label"), l.getBigDecimal("quantity"), l.getBigDecimal("unit_price")),
                                    "SELECT label, quantity, unit_price FROM quote_line WHERE version_id = ? ORDER BY position",
                                    rs.getString("id"))),
                    "SELECT id, version_no, total, duration_days, note, created_at FROM quote_version WHERE quote_id = ? "
                            + "ORDER BY version_no DESC", row.id());
            if (!versions.isEmpty()) {
                out.add(new Quote(row.id(), r, row.artisan(), row.status(), versions));
            }
        }
        return out;
    }
}
