package ma.fixi.service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import ma.fixi.model.Appointment;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.TimeOff;

/** Agenda de l'artisan et avancement des travaux. Tables : {@code appointment}, {@code artisan_time_off}. */
public interface AgendaService {

    /** Rendez-vous qui touchent la période, dates incluses, du plus proche au plus lointain. */
    List<Appointment> findAppointments(String artisanId, LocalDate from, LocalDate to);

    /** Interventions attribuées à l'artisan : toutes celles en cours, puis les 10 dernières terminées. */
    List<ServiceRequest> findJobs(String artisanId);

    /**
     * Planifie l'intervention, ou déplace le rendez-vous existant.
     *
     * @throws ServiceException si le créneau est passé, déjà pris ou pendant une indisponibilité
     */
    void schedule(String artisanId, String requestId, LocalDateTime start, LocalDateTime end);

    /** {@code SCHEDULED → IN_PROGRESS}. */
    void startWork(String artisanId, String requestId);

    /** {@code IN_PROGRESS → DONE_BY_ARTISAN}. Refusé si un avenant attend la réponse du client. */
    void finishWork(String artisanId, String requestId);

    /** Indisponibilités en cours et à venir. */
    List<TimeOff> findTimeOff(String artisanId);

    void addTimeOff(String artisanId, LocalDate startsOn, LocalDate endsOn, String reason);

    void removeTimeOff(String artisanId, String timeOffId);
}
