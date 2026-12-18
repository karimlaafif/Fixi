package ma.fixi.service.jdbc;

import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import ma.fixi.model.Appointment;
import ma.fixi.model.City;
import ma.fixi.model.RequestStatus;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.TimeOff;
import ma.fixi.service.AgendaService;
import ma.fixi.service.ServiceException;
import ma.fixi.util.Formats;

/** Rendez-vous, indisponibilités et avancement des travaux dans MySQL. */
public class JdbcAgendaService implements AgendaService {

    static List<Appointment> appointments(Connection c, String where, Object... args) throws SQLException {
        return Db.list(c, rs -> {
            City city = new City();
            city.setId(rs.getString("city_id"));
            city.setNameFr(rs.getString("city_name"));
            LocalDateTime start = rs.getObject("starts_at", LocalDateTime.class);
            Appointment a = new Appointment(rs.getString("id"), rs.getString("title"), rs.getString("full_name"), city, start);
            LocalDateTime end = rs.getObject("ends_at", LocalDateTime.class);
            a.setEndsAt(end == null ? start.plusHours(1) : end);
            a.setRequestId(rs.getString("request_id"));
            a.setStatus(RequestStatus.valueOf(rs.getString("status")));
            return a;
        }, "SELECT a.id, a.request_id, a.starts_at, a.ends_at, sr.title, sr.status, u.full_name, c.id AS city_id, c.name_fr AS city_name "
                + "FROM appointment a JOIN service_request sr ON sr.id = a.request_id JOIN user u ON u.id = sr.client_id "
                + "JOIN city c ON c.id = sr.city_id " + where + " ORDER BY a.starts_at", args);
    }

    @Override
    public List<Appointment> findAppointments(String artisanId, LocalDate from, LocalDate to) {
        return Db.read("Impossible de charger l'agenda.", c -> appointments(c,
                "WHERE a.artisan_id = ? AND a.starts_at < ? AND COALESCE(a.ends_at, a.starts_at) >= ?",
                artisanId, to.plusDays(1).atStartOfDay(), from.atStartOfDay()));
    }

    @Override
    public List<ServiceRequest> findJobs(String artisanId) {
        return Db.read("Impossible de charger vos interventions.", c -> {
            List<ServiceRequest> jobs = new ArrayList<>(JdbcRequestService.select(c, "WHERE sr.assigned_artisan_id = ? "
                    + "AND sr.status IN ('QUOTE_ACCEPTED', 'SCHEDULED', 'IN_PROGRESS', 'DONE_BY_ARTISAN') "
                    + "ORDER BY FIELD(sr.status, 'QUOTE_ACCEPTED', 'IN_PROGRESS', 'SCHEDULED', 'DONE_BY_ARTISAN'), sr.created_at", artisanId));
            jobs.addAll(JdbcRequestService.select(c, "WHERE sr.assigned_artisan_id = ? AND sr.status IN ('VALIDATED', 'CLOSED') "
                    + "ORDER BY sr.updated_at DESC, sr.created_at DESC LIMIT 10", artisanId));
            return jobs;
        });
    }

    @Override
    public void schedule(String artisanId, String requestId, LocalDateTime start, LocalDateTime end) {
        checkSlot(start, end);
        Db.run("Impossible de planifier l'intervention.", c -> {
            lockAgenda(c, artisanId);
            ServiceRequest r = JdbcRequestService.getForArtisan(c, artisanId, requestId);
            if (r.getStatus() != RequestStatus.QUOTE_ACCEPTED && r.getStatus() != RequestStatus.SCHEDULED) {
                throw new ServiceException("Cette intervention ne peut plus être planifiée.");
            }
            List<Appointment> clash = appointments(c, "WHERE a.artisan_id = ? AND a.request_id <> ? AND a.starts_at < ? "
                    + "AND COALESCE(a.ends_at, a.starts_at + INTERVAL 1 HOUR) > ?", artisanId, requestId, end, start);
            if (!clash.isEmpty()) {
                throw new ServiceException("Ce créneau est déjà pris par « " + clash.get(0).getTitle() + " ».");
            }
            if (Db.count(c, "SELECT COUNT(*) FROM artisan_time_off WHERE artisan_id = ? AND starts_on <= ? AND ends_on >= ?",
                    artisanId, end.toLocalDate(), start.toLocalDate()) > 0) {
                throw new ServiceException("Vous êtes indisponible à cette date.");
            }
            Db.update(c, "DELETE FROM appointment WHERE request_id = ?", requestId);
            Db.update(c, "INSERT INTO appointment (id, artisan_id, request_id, starts_at, ends_at) VALUES (?, ?, ?, ?, ?)",
                    Db.newId(), artisanId, requestId, start, end);
            boolean moved = r.getStatus() == RequestStatus.SCHEDULED;
            if (!moved) {
                JdbcRequestService.changeStatus(c, r, RequestStatus.SCHEDULED, artisanId);
            }
            refreshAvailability(c, artisanId);
            JdbcNotificationService.push(c, r.getClientId(), moved ? "Rendez-vous déplacé" : "Intervention planifiée",
                    JdbcQuoteService.artisanName(c, artisanId) + " passera le " + Formats.longDate(start.toLocalDate())
                            + " à " + Formats.time(start) + " pour « " + r.getTitle() + " ».");
        });
    }

    /** Règles d'un créneau, communes aux implémentations JDBC et fictive. */
    public static void checkSlot(LocalDateTime start, LocalDateTime end) {
        if (start == null || end == null || !end.isAfter(start)) {
            throw new ServiceException("La fin doit être après le début.");
        }
        if (start.isBefore(LocalDateTime.now())) {
            throw new ServiceException("Choisissez un créneau à venir.");
        }
    }

    @Override
    public void startWork(String artisanId, String requestId) {
        advance(artisanId, requestId, RequestStatus.SCHEDULED, RequestStatus.IN_PROGRESS,
                "Planifiez l'intervention avant de la démarrer.", "Travaux commencés", " a commencé les travaux : ");
    }

    @Override
    public void finishWork(String artisanId, String requestId) {
        advance(artisanId, requestId, RequestStatus.IN_PROGRESS, RequestStatus.DONE_BY_ARTISAN,
                "Démarrez l'intervention avant de la terminer.", "Travaux à valider",
                " a déclaré les travaux terminés. Vérifiez et confirmez : ");
    }

    private static void advance(String artisanId, String requestId, RequestStatus from, RequestStatus to, String refusal,
                                String title, String sentence) {
        Db.run("Impossible de mettre à jour l'intervention.", c -> {
            ServiceRequest r = JdbcRequestService.getForArtisan(c, artisanId, requestId);
            if (r.getStatus() != from) {
                throw new ServiceException(refusal);
            }
            if (to == RequestStatus.DONE_BY_ARTISAN && JdbcQuoteService.pendingAmendments(c, requestId) > 0) {
                throw new ServiceException("Un avenant attend la réponse du client.");
            }
            JdbcRequestService.changeStatus(c, r, to, artisanId);
            JdbcNotificationService.push(c, r.getClientId(), title,
                    JdbcQuoteService.artisanName(c, artisanId) + sentence + "« " + r.getTitle() + " ».");
        });
    }

    private static List<TimeOff> timeOff(Connection c, String artisanId) throws SQLException {
        return Db.list(c, rs -> new TimeOff(rs.getString("id"), rs.getObject("starts_on", LocalDate.class),
                        rs.getObject("ends_on", LocalDate.class), rs.getString("reason")),
                "SELECT id, starts_on, ends_on, reason FROM artisan_time_off WHERE artisan_id = ? AND ends_on >= CURDATE() "
                        + "ORDER BY starts_on", artisanId);
    }

    @Override
    public List<TimeOff> findTimeOff(String artisanId) {
        return Db.read("Impossible de charger vos indisponibilités.", c -> timeOff(c, artisanId));
    }

    @Override
    public void addTimeOff(String artisanId, LocalDate startsOn, LocalDate endsOn, String reason) {
        checkTimeOff(startsOn, endsOn);
        Db.run("Impossible d'ajouter l'indisponibilité.", c -> {
            lockAgenda(c, artisanId);
            List<Appointment> clash = appointments(c, "WHERE a.artisan_id = ? AND a.starts_at < ? AND COALESCE(a.ends_at, a.starts_at) >= ? "
                            + "AND sr.status IN ('SCHEDULED', 'IN_PROGRESS')", artisanId, endsOn.plusDays(1).atStartOfDay(), startsOn.atStartOfDay());
            if (!clash.isEmpty()) {
                throw new ServiceException("Un rendez-vous est déjà prévu le " + Formats.date(clash.get(0).getStartsAt())
                        + ". Déplacez-le d'abord.");
            }
            Db.update(c, "INSERT INTO artisan_time_off (id, artisan_id, starts_on, ends_on, reason) VALUES (?, ?, ?, ?, ?)",
                    Db.newId(), artisanId, startsOn, endsOn, reason == null || reason.isBlank() ? null : reason.trim());
            refreshAvailability(c, artisanId);
        });
    }

    /** Règles d'une indisponibilité, communes aux implémentations JDBC et fictive. */
    public static void checkTimeOff(LocalDate startsOn, LocalDate endsOn) {
        if (startsOn == null || endsOn == null || endsOn.isBefore(startsOn)) {
            throw new ServiceException("La date de fin doit suivre la date de début.");
        }
        if (startsOn.isBefore(LocalDate.now())) {
            throw new ServiceException("Choisissez une date à partir d'aujourd'hui.");
        }
    }

    @Override
    public void removeTimeOff(String artisanId, String timeOffId) {
        Db.run("Impossible de supprimer l'indisponibilité.", c -> {
            Db.update(c, "DELETE FROM artisan_time_off WHERE id = ? AND artisan_id = ?", timeOffId, artisanId);
            refreshAvailability(c, artisanId);
        });
    }

    /** Une seule modification d'agenda à la fois par artisan, pour éviter deux rendez-vous sur le même créneau. */
    private static void lockAgenda(Connection c, String artisanId) throws SQLException {
        Db.one(c, rs -> rs.getString(1), "SELECT user_id FROM artisan_profile WHERE user_id = ? FOR UPDATE", artisanId);
    }

    /** Premier jour sans rendez-vous ni indisponibilité : c'est la disponibilité affichée dans la recherche. */
    static void refreshAvailability(Connection c, String artisanId) throws SQLException {
        List<TimeOff> off = timeOff(c, artisanId);
        List<Appointment> busy = appointments(c, "WHERE a.artisan_id = ? AND COALESCE(a.ends_at, a.starts_at) >= CURDATE() "
                + "AND sr.status IN ('SCHEDULED', 'IN_PROGRESS')", artisanId);
        LocalDate day = LocalDate.now();
        while (isTaken(day, off, busy)) {
            day = day.plusDays(1);
        }
        Db.update(c, "UPDATE artisan_profile SET next_available_on = ? WHERE user_id = ?", day, artisanId);
    }

    private static boolean isTaken(LocalDate day, List<TimeOff> off, List<Appointment> busy) {
        return off.stream().anyMatch(t -> t.covers(day)) || busy.stream().anyMatch(a -> a.touches(day));
    }
}
