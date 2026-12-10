package ma.fixi.model;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.EnumSet;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Matrice complète des règles de statut : qui peut faire quoi à chaque étape du cycle de vie
 * « Demande → Devis → Intervention → Clôture » (README §8.2).
 */
class RequestStatusLifecycleTest {

    /** Ordre nominal du cycle de vie, tel que décrit dans le cahier des charges. */
    private static final List<RequestStatus> NOMINAL_FLOW = List.of(
            RequestStatus.SENT, RequestStatus.QUOTE_RECEIVED, RequestStatus.QUOTE_ACCEPTED,
            RequestStatus.SCHEDULED, RequestStatus.IN_PROGRESS, RequestStatus.DONE_BY_ARTISAN,
            RequestStatus.VALIDATED, RequestStatus.CLOSED);

    /** Valeurs de l'ENUM {@code service_request.status} (docs/INTEGRATION_BACKEND.md, section 8). */
    private static final Set<String> DB_STATUS_VALUES = Set.of("SENT", "QUOTE_RECEIVED", "QUOTE_ACCEPTED",
            "SCHEDULED", "IN_PROGRESS", "DONE_BY_ARTISAN", "VALIDATED", "CLOSED", "EXPIRED", "CANCELLED",
            "DISPUTED");

    @Test
    @DisplayName("annulation client : autorisée uniquement avant le début des travaux")
    void cancellationMatrix() {
        Set<RequestStatus> allowed = EnumSet.of(RequestStatus.SENT, RequestStatus.QUOTE_RECEIVED,
                RequestStatus.QUOTE_ACCEPTED, RequestStatus.SCHEDULED);
        for (RequestStatus s : RequestStatus.values()) {
            assertEquals(allowed.contains(s), s.canBeCancelledByClient(), "annulation, statut " + s);
        }
    }

    @Test
    @DisplayName("changement de date : mêmes statuts que l'annulation")
    void changeDateMatrix() {
        for (RequestStatus s : RequestStatus.values()) {
            assertEquals(s.canBeCancelledByClient(), s.canChangeDate(), "changement de date, statut " + s);
        }
    }

    @Test
    @DisplayName("validation client : uniquement DONE_BY_ARTISAN")
    void validationMatrix() {
        for (RequestStatus s : RequestStatus.values()) {
            assertEquals(s == RequestStatus.DONE_BY_ARTISAN, s.canBeValidatedByClient(), "validation, statut " + s);
        }
    }

    @Test
    @DisplayName("fin de travaux : seuls VALIDATED et CLOSED sont « terminés »")
    void finishedMatrix() {
        for (RequestStatus s : RequestStatus.values()) {
            boolean expected = s == RequestStatus.VALIDATED || s == RequestStatus.CLOSED;
            assertEquals(expected, s.isFinished(), "isFinished, statut " + s);
        }
    }

    @Test
    @DisplayName("statuts actifs : ni terminés ni interrompus")
    void activeMatrix() {
        for (RequestStatus s : RequestStatus.values()) {
            boolean expected = !s.isFinished() && s != RequestStatus.EXPIRED && s != RequestStatus.CANCELLED
                    && s != RequestStatus.DISPUTED;
            assertEquals(expected, s.isActive(), "isActive, statut " + s);
        }
    }

    @Test
    @DisplayName("un statut terminé ou interrompu n'autorise plus aucune action client")
    void noClientActionAfterTheEnd() {
        for (RequestStatus s : List.of(RequestStatus.VALIDATED, RequestStatus.CLOSED, RequestStatus.EXPIRED,
                RequestStatus.CANCELLED, RequestStatus.DISPUTED)) {
            assertFalse(s.canBeCancelledByClient(), "annulation, statut " + s);
            assertFalse(s.canChangeDate(), "date, statut " + s);
            assertFalse(s.canBeValidatedByClient(), "validation, statut " + s);
        }
    }

    @Test
    @DisplayName("frise : les étapes ne reculent jamais sur le cycle de vie nominal")
    void timelineNeverGoesBackward() {
        for (int i = 1; i < NOMINAL_FLOW.size(); i++) {
            RequestStatus previous = NOMINAL_FLOW.get(i - 1);
            RequestStatus current = NOMINAL_FLOW.get(i);
            assertTrue(previous.getTimelineStep() <= current.getTimelineStep(),
                    previous + " ne doit pas être après " + current);
        }
    }

    @Test
    @DisplayName("frise : toutes les étapes sont dans [0, TIMELINE_STEPS) ou valent -1")
    void timelineStepsAreInRange() {
        assertEquals(6, RequestStatus.TIMELINE_STEPS.size());
        for (RequestStatus s : RequestStatus.values()) {
            int step = s.getTimelineStep();
            assertTrue(step == -1 || (step >= 0 && step < RequestStatus.TIMELINE_STEPS.size()),
                    "étape hors limites pour " + s);
        }
    }

    @Test
    @DisplayName("frise : statuts de sortie = -1 et ton DANGER")
    void exitStatusesAreDanger() {
        for (RequestStatus s : List.of(RequestStatus.EXPIRED, RequestStatus.CANCELLED, RequestStatus.DISPUTED)) {
            assertEquals(-1, s.getTimelineStep());
            assertEquals(RequestStatus.Tone.DANGER, s.getTone());
        }
    }

    @Test
    @DisplayName("libellés : non vides et uniques (chaque badge est distinguable)")
    void labelsAreUniqueAndNotBlank() {
        Set<String> seen = new HashSet<>();
        for (RequestStatus s : RequestStatus.values()) {
            assertNotNull(s.getLabel());
            assertFalse(s.getLabel().isBlank(), "libellé vide pour " + s);
            assertTrue(seen.add(s.getLabel()), "libellé en double : " + s.getLabel());
            assertNotNull(s.getTone());
        }
    }

    @Test
    @DisplayName("cohérence avec la base : les noms de l'enum correspondent à l'ENUM SQL")
    void enumNamesMatchDatabaseEnum() {
        Set<String> names = new HashSet<>();
        for (RequestStatus s : RequestStatus.values()) {
            names.add(s.name());
            assertEquals(s, RequestStatus.valueOf(s.name()));
        }
        assertEquals(DB_STATUS_VALUES, names);
    }

    @Test
    @DisplayName("dernière étape de la frise = clôturée et évaluée")
    void lastTimelineStepIsClosed() {
        assertEquals(RequestStatus.TIMELINE_STEPS.size() - 1, RequestStatus.CLOSED.getTimelineStep());
        assertEquals("Évaluée", RequestStatus.TIMELINE_STEPS.get(RequestStatus.TIMELINE_STEPS.size() - 1));
    }
}
