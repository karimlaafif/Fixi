package ma.fixi.service.jdbc;

import static org.junit.jupiter.api.Assertions.assertEquals;

import ma.fixi.model.RequestStatus;
import ma.fixi.service.Services;
import ma.fixi.service.WorkflowContract;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;

/** Parcours complet sur la base {@code fixi_test}. */
@ExtendWith(TestDatabase.class)
class JdbcWorkflowTest extends WorkflowContract {

    @Override
    protected void install() {
        Services.register(new JdbcAuthService(), new JdbcTradeService(), new JdbcCityService(), new JdbcArtisanService(),
                new JdbcRequestService(), new JdbcMessageService(), new JdbcQuoteService(), new JdbcAgendaService(),
                new JdbcVerificationService(), new JdbcNotificationService(), new JdbcAnalyticsService());
    }

    @Test
    void analyticsMatchesTheDatabase() {
        int expected = Db.read("x", c -> Db.count(c, "SELECT COUNT(*) FROM service_request"));
        var records = Services.analytics().load().records();
        assertEquals(expected, records.size());
        assertEquals(2, records.stream().filter(r -> r.reference().equals("D-4592")).findFirst().orElseThrow().quotes());
        records.stream().filter(r -> r.status() == RequestStatus.CANCELLED).forEach(r -> assertEquals(0, r.amount()));
    }
}
