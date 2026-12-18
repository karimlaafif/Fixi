package ma.fixi.model;

import java.time.LocalDate;

/** Période d'indisponibilité d'un artisan, dates incluses (table {@code artisan_time_off}). */
public record TimeOff(String id, LocalDate startsOn, LocalDate endsOn, String reason) {

    public boolean covers(LocalDate day) {
        return !day.isBefore(startsOn) && !day.isAfter(endsOn);
    }
}
