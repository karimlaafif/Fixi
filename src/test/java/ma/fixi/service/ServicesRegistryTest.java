package ma.fixi.service;

import static org.junit.jupiter.api.Assertions.assertThrows;

import ma.fixi.service.mock.MockArtisanService;
import ma.fixi.service.mock.MockAuthService;
import ma.fixi.service.mock.MockCityService;
import ma.fixi.service.mock.MockMessageService;
import ma.fixi.service.mock.MockRequestService;
import ma.fixi.service.mock.MockStore;
import ma.fixi.service.mock.MockTradeService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/** Le point d'accès {@link Services} refuse les enregistrements incomplets. */
class ServicesRegistryTest {

    @Test
    @DisplayName("register : refuse tout service null (NullPointerException)")
    void registerRejectsNullServices() {
        MockStore store = new MockStore();
        assertThrows(NullPointerException.class, () -> Services.register(null, new MockTradeService(store),
                new MockCityService(store), new MockArtisanService(store), new MockRequestService(store),
                new MockMessageService(store)));
        assertThrows(NullPointerException.class, () -> Services.register(new MockAuthService(store), null,
                new MockCityService(store), new MockArtisanService(store), new MockRequestService(store),
                new MockMessageService(store)));
    }
}