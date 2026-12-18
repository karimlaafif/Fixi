package ma.fixi.service.mock;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import ma.fixi.model.Appointment;
import ma.fixi.model.Amendment;
import ma.fixi.model.RequestStatus;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.TimeOff;
import ma.fixi.service.AgendaService;
import ma.fixi.service.ServiceException;
import ma.fixi.service.jdbc.JdbcAgendaService;
import ma.fixi.util.Formats;

/** Agenda fictif en mémoire. */
public class MockAgendaService implements AgendaService {

    private final MockStore store;

    public MockAgendaService(MockStore store) {
        this.store = store;
    }

    @Override
    public synchronized List<Appointment> findAppointments(String artisanId, LocalDate from, LocalDate to) {
        return store.appointmentsOf(artisanId).stream()
                .filter(a -> from.datesUntil(to.plusDays(1)).anyMatch(a::touches))
                .sorted(Comparator.comparing(Appointment::getStartsAt)).toList();
    }

    @Override
    public synchronized List<ServiceRequest> findJobs(String artisanId) {
        return store.requests.stream()
                .filter(r -> r.getAssignedArtisan() != null && r.getAssignedArtisan().getId().equals(artisanId))
                .filter(r -> r.getStatus().isActive() || r.getStatus().isFinished())
                .sorted(Comparator.comparing(ServiceRequest::getStatus)).toList();
    }

    @Override
    public synchronized void schedule(String artisanId, String requestId, LocalDateTime start, LocalDateTime end) {
        JdbcAgendaService.checkSlot(start, end);
        ServiceRequest r = store.job(artisanId, requestId);
        if (r.getStatus() != RequestStatus.QUOTE_ACCEPTED && r.getStatus() != RequestStatus.SCHEDULED) {
            throw new ServiceException("Cette intervention ne peut plus être planifiée.");
        }
        for (Appointment a : store.appointmentsOf(artisanId)) {
            if (!requestId.equals(a.getRequestId()) && a.getStartsAt().isBefore(end) && a.getEndsAt().isAfter(start)) {
                throw new ServiceException("Ce créneau est déjà pris par « " + a.getTitle() + " ».");
            }
        }
        if (start.toLocalDate().datesUntil(end.toLocalDate().plusDays(1))
                .anyMatch(d -> findTimeOff(artisanId).stream().anyMatch(t -> t.covers(d)))) {
            throw new ServiceException("Vous êtes indisponible à cette date.");
        }
        store.appointments.removeIf(a -> requestId.equals(a.getRequestId()));
        store.addAppointment(r, start, end);
        r.setStatus(RequestStatus.SCHEDULED);
        store.notify(r.getClientId(), "Intervention planifiée", r.getAssignedArtisan().getDisplayName() + " passera le "
                + Formats.longDate(start.toLocalDate()) + " à " + Formats.time(start) + " pour « " + r.getTitle() + " ».");
    }

    @Override
    public synchronized void startWork(String artisanId, String requestId) {
        ServiceRequest r = store.job(artisanId, requestId);
        if (r.getStatus() != RequestStatus.SCHEDULED) {
            throw new ServiceException("Planifiez l'intervention avant de la démarrer.");
        }
        r.setStatus(RequestStatus.IN_PROGRESS);
        store.notify(r.getClientId(), "Travaux commencés", "« " + r.getTitle() + " » est en cours.");
    }

    @Override
    public synchronized void finishWork(String artisanId, String requestId) {
        ServiceRequest r = store.job(artisanId, requestId);
        if (r.getStatus() != RequestStatus.IN_PROGRESS) {
            throw new ServiceException("Démarrez l'intervention avant de la terminer.");
        }
        if (store.amendments.getOrDefault(requestId, List.of()).stream().anyMatch(a -> a.status() == Amendment.Status.PENDING)) {
            throw new ServiceException("Un avenant attend la réponse du client.");
        }
        r.setStatus(RequestStatus.DONE_BY_ARTISAN);
        store.notify(r.getClientId(), "Travaux à valider", "Vérifiez et confirmez « " + r.getTitle() + " ».");
    }

    @Override
    public synchronized List<TimeOff> findTimeOff(String artisanId) {
        return store.timeOff.getOrDefault(artisanId, List.of()).stream()
                .filter(t -> !t.endsOn().isBefore(LocalDate.now())).sorted(Comparator.comparing(TimeOff::startsOn)).toList();
    }

    @Override
    public synchronized void addTimeOff(String artisanId, LocalDate startsOn, LocalDate endsOn, String reason) {
        JdbcAgendaService.checkTimeOff(startsOn, endsOn);
        List<Appointment> clash = findAppointments(artisanId, startsOn, endsOn);
        if (!clash.isEmpty()) {
            throw new ServiceException("Un rendez-vous est déjà prévu le " + Formats.date(clash.get(0).getStartsAt())
                    + ". Déplacez-le d'abord.");
        }
        store.timeOff.computeIfAbsent(artisanId, k -> new ArrayList<>())
                .add(new TimeOff(MockStore.newId(), startsOn, endsOn, reason));
    }

    @Override
    public synchronized void removeTimeOff(String artisanId, String timeOffId) {
        store.timeOff.getOrDefault(artisanId, new ArrayList<>()).removeIf(t -> t.id().equals(timeOffId));
    }
}
