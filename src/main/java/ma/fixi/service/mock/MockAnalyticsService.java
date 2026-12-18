package ma.fixi.service.mock;

import java.time.LocalDate;
import ma.fixi.service.AnalyticsService;
import ma.fixi.view.operator.OpsDataset;

/** Activité générée pour le mode démonstration. */
public class MockAnalyticsService implements AnalyticsService {

    @Override
    public Snapshot load() {
        return new Snapshot(OpsDataset.generate(LocalDate.now()), OpsDataset.CITIES, OpsDataset.TRADES);
    }
}
