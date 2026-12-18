package ma.fixi.service;

import java.util.Objects;

/**
 * Point d'accès unique aux services pour les contrôleurs.
 *
 * <p>Les contrôleurs n'utilisent que les interfaces ({@code Services.trades().findAll()}),
 * jamais une implémentation précise. Le choix des implémentations (fictives ou base de données)
 * se fait à un seul endroit : {@link ma.fixi.config.ServiceConfig}.</p>
 */
public final class Services {

    private static AuthService auth;
    private static TradeService trades;
    private static CityService cities;
    private static ArtisanService artisans;
    private static RequestService requests;
    private static MessageService messages;
    private static QuoteService quotes;
    private static AgendaService agenda;
    private static VerificationService verification;
    private static NotificationService notifications;
    private static AnalyticsService analytics;

    private Services() {
    }

    public static void register(AuthService auth, TradeService trades, CityService cities,
                                ArtisanService artisans, RequestService requests, MessageService messages,
                                QuoteService quotes, AgendaService agenda, VerificationService verification,
                                NotificationService notifications, AnalyticsService analytics) {
        Services.auth = Objects.requireNonNull(auth);
        Services.trades = Objects.requireNonNull(trades);
        Services.cities = Objects.requireNonNull(cities);
        Services.artisans = Objects.requireNonNull(artisans);
        Services.requests = Objects.requireNonNull(requests);
        Services.messages = Objects.requireNonNull(messages);
        Services.quotes = Objects.requireNonNull(quotes);
        Services.agenda = Objects.requireNonNull(agenda);
        Services.verification = Objects.requireNonNull(verification);
        Services.notifications = Objects.requireNonNull(notifications);
        Services.analytics = Objects.requireNonNull(analytics);
    }

    public static AuthService auth() {
        return require(auth);
    }

    public static TradeService trades() {
        return require(trades);
    }

    public static CityService cities() {
        return require(cities);
    }

    public static ArtisanService artisans() {
        return require(artisans);
    }

    public static RequestService requests() {
        return require(requests);
    }

    public static MessageService messages() {
        return require(messages);
    }

    public static QuoteService quotes() {
        return require(quotes);
    }

    public static AgendaService agenda() {
        return require(agenda);
    }

    public static VerificationService verification() {
        return require(verification);
    }

    public static NotificationService notifications() {
        return require(notifications);
    }

    public static AnalyticsService analytics() {
        return require(analytics);
    }

    private static <T> T require(T service) {
        if (service == null) {
            throw new IllegalStateException("Services non initialisés : appelez ServiceConfig.install() au démarrage.");
        }
        return service;
    }
}
