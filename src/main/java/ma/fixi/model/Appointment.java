package ma.fixi.model;

import java.time.LocalDateTime;

/** Rendez-vous d'intervention dans l'agenda de l'artisan. Correspond à la table {@code appointment}. */
public class Appointment {

    private String id;
    private String interventionId;
    private String title;
    private String clientName;
    private City city;
    private LocalDateTime startsAt;
    private LocalDateTime endsAt;
    private String requestId;
    private RequestStatus status;

    public Appointment() {
    }

    public Appointment(String id, String title, String clientName, City city, LocalDateTime startsAt) {
        this.id = id;
        this.title = title;
        this.clientName = clientName;
        this.city = city;
        this.startsAt = startsAt;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public LocalDateTime getEndsAt() {
        return endsAt;
    }

    public void setEndsAt(LocalDateTime endsAt) {
        this.endsAt = endsAt;
    }

    /** Demande concernée. */
    public String getRequestId() {
        return requestId;
    }

    public void setRequestId(String requestId) {
        this.requestId = requestId;
    }

    /** Statut actuel de la demande. */
    public RequestStatus getStatus() {
        return status;
    }

    public void setStatus(RequestStatus status) {
        this.status = status;
    }

    /** Vrai si le rendez-vous occupe ce jour (il peut durer plusieurs jours). */
    public boolean touches(java.time.LocalDate day) {
        java.time.LocalDate last = endsAt == null ? startsAt.toLocalDate() : endsAt.toLocalDate();
        return !day.isBefore(startsAt.toLocalDate()) && !day.isAfter(last);
    }

    public String getInterventionId() {
        return interventionId;
    }

    public void setInterventionId(String interventionId) {
        this.interventionId = interventionId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getClientName() {
        return clientName;
    }

    public void setClientName(String clientName) {
        this.clientName = clientName;
    }

    public City getCity() {
        return city;
    }

    public void setCity(City city) {
        this.city = city;
    }

    public LocalDateTime getStartsAt() {
        return startsAt;
    }

    public void setStartsAt(LocalDateTime startsAt) {
        this.startsAt = startsAt;
    }
}
