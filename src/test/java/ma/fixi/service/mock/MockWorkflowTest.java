package ma.fixi.service.mock;

import ma.fixi.service.Services;
import ma.fixi.service.WorkflowContract;

/** Parcours complet sur les données de démonstration. */
class MockWorkflowTest extends WorkflowContract {

    @Override
    protected void install() {
        MockStore s = new MockStore();
        Services.register(new MockAuthService(s), new MockTradeService(s), new MockCityService(s), new MockArtisanService(s),
                new MockRequestService(s), new MockMessageService(s), new MockQuoteService(s), new MockAgendaService(s),
                new MockVerificationService(s), new MockNotificationService(s), new MockAnalyticsService());
    }
}
