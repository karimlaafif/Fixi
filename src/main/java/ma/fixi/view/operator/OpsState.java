package ma.fixi.view.operator;

import java.nio.file.Path;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import javafx.scene.Node;
import ma.fixi.service.AnalyticsService.Snapshot;
import ma.fixi.service.Services;
import ma.fixi.util.Async;
import ma.fixi.view.component.Toast;

/**
 * État partagé par les pages du portail opérateur pendant la session :
 * données lues dans la base, filtre courant et historique des exports.
 * Changer de page conserve donc les filtres choisis.
 */
public final class OpsState {

    /** Un document généré pendant la session. */
    public record ExportEntry(String fileName, String report, String format, int rows, long bytes,
                              LocalDateTime createdAt, Path path) {
    }

    private static Snapshot data = new Snapshot(List.of(), List.of(), List.of());
    private static LocalDate today;
    private static OpsFilter filter = new OpsFilter();
    private static final List<ExportEntry> exports = new ArrayList<>();

    private OpsState() {
    }

    /** Date de référence des périodes glissantes (aujourd'hui). */
    public static LocalDate today() {
        if (today == null) {
            today = LocalDate.now();
        }
        return today;
    }

    /** Relit l'activité dans la base, puis appelle {@code onReady} sur le fil JavaFX. */
    public static void load(Node anyNode, Runnable onReady) {
        Async.run(() -> Services.analytics().load(), snapshot -> {
            data = snapshot;
            today = LocalDate.now();
            onReady.run();
        }, e -> Toast.error(anyNode, Async.userMessage(e)));
    }

    public static List<OpsRecord> records() {
        return data.records();
    }

    /** Noms de villes et de métiers proposés dans les filtres. */
    public static List<String> cities() {
        return data.cities();
    }

    public static List<String> trades() {
        return data.trades();
    }

    public static OpsFilter filter() {
        return filter;
    }

    public static void setFilter(OpsFilter newFilter) {
        filter = newFilter;
    }

    public static OpsAnalytics analytics() {
        return new OpsAnalytics(records(), filter, today());
    }

    public static List<ExportEntry> exports() {
        return List.copyOf(exports);
    }

    public static void addExport(ExportEntry entry) {
        exports.add(0, entry);
    }

    /** Repart d'un état neuf (changement d'utilisateur, captures d'écran). */
    public static void reset() {
        filter = new OpsFilter();
        exports.clear();
        data = new Snapshot(List.of(), List.of(), List.of());
    }
}
