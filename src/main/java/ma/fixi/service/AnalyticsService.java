package ma.fixi.service;

import java.util.List;
import ma.fixi.view.operator.OpsRecord;

/** Données du portail opérateur : une ligne par demande de service, lues dans la base. */
public interface AnalyticsService {

    /**
     * @param cities noms des villes proposées dans les filtres
     * @param trades noms des métiers proposés dans les filtres
     */
    record Snapshot(List<OpsRecord> records, List<String> cities, List<String> trades) {
    }

    Snapshot load();
}
