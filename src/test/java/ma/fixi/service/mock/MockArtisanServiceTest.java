package ma.fixi.service.mock;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;
import java.util.Optional;
import ma.fixi.dto.ArtisanSearchCriteria;
import ma.fixi.dto.ArtisanSearchCriteria.Sort;
import ma.fixi.model.Artisan;
import ma.fixi.model.ArtisanStats;
import ma.fixi.model.Availability;
import ma.fixi.model.City;
import ma.fixi.model.Trade;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/** Tests unitaires de {@link MockArtisanService} : recherche, filtres, tri, profil, statistiques. */
class MockArtisanServiceTest {

    private MockArtisanService artisans;
    private MockTradeService trades;
    private MockCityService cities;

    @BeforeEach
    void setUp() {
        MockStore store = new MockStore();
        artisans = new MockArtisanService(store);
        trades = new MockTradeService(store);
        cities = new MockCityService(store);
    }

    private Trade trade(String nameFr) {
        return trades.findAll().stream().filter(t -> t.getNameFr().equals(nameFr)).findFirst().orElseThrow();
    }

    private City city(String nameFr) {
        return cities.findActive().stream().filter(c -> c.getNameFr().equals(nameFr)).findFirst().orElseThrow();
    }

    private ArtisanSearchCriteria criteria(String text, Trade trade, City city, double minRating,
                                           Availability availableBy, boolean verifiedOnly, Sort sort) {
        return new ArtisanSearchCriteria(text, trade, city, minRating, availableBy, verifiedOnly, sort);
    }

    @Test
    @DisplayName("recherche sans filtre : 12 artisans, triés par note décroissante")
    void searchAllSortedByRating() {
        List<Artisan> all = artisans.search(ArtisanSearchCriteria.all());
        assertEquals(12, all.size());
        for (int i = 1; i < all.size(); i++) {
            assertTrue(all.get(i - 1).getAverageRating() >= all.get(i).getAverageRating());
        }
    }

    @Test
    @DisplayName("filtre métier : ne renvoie que les artisans du métier")
    void filterByTrade() {
        Trade plomberie = trade("Plomberie");
        List<Artisan> result = artisans.search(criteria(null, plomberie, null, 0, null, false, null));
        assertEquals(2, result.size());
        assertTrue(result.stream().allMatch(a -> a.getTrade().equals(plomberie)));
    }

    @Test
    @DisplayName("filtre ville : inclut les artisans basés dans la ville ET ceux qui la couvrent")
    void filterByCityIncludesCoveredAreas() {
        City rabat = city("Rabat");
        List<Artisan> result = artisans.search(criteria(null, null, rabat, 0, null, false, null));
        assertFalse(result.isEmpty());
        assertTrue(result.stream().allMatch(a -> a.getCity().equals(rabat)
                || a.getCoveredAreas().contains("Rabat")));
        // Youssef Bensli est basé à Salé mais couvre Rabat
        assertTrue(result.stream().anyMatch(a -> a.getDisplayName().equals("Youssef Bensli")));
    }

    @Test
    @DisplayName("filtre texte : insensible à la casse et aux accents")
    void textSearchIgnoresCaseAndAccents() {
        assertEquals(2, artisans.search(criteria("electricite", null, null, 0, null, false, null)).size());
        assertEquals(2, artisans.search(criteria("ÉLECTRICITÉ", null, null, 0, null, false, null)).size());
        List<Artisan> byName = artisans.search(criteria("  FATIMA ", null, null, 0, null, false, null));
        assertEquals(1, byName.size());
        assertEquals("u-art-fatima", byName.get(0).getId());
        assertTrue(artisans.search(criteria("zzzz", null, null, 0, null, false, null)).isEmpty());
    }

    @Test
    @DisplayName("filtre note minimale : toutes les notes renvoyées sont >= au seuil")
    void filterByMinRating() {
        List<Artisan> result = artisans.search(criteria(null, null, null, 4.7, null, false, null));
        assertFalse(result.isEmpty());
        assertTrue(result.stream().allMatch(a -> a.getAverageRating() >= 4.7));
        assertTrue(artisans.search(criteria(null, null, null, 5.0, null, false, null)).isEmpty());
    }

    @Test
    @DisplayName("filtre profils vérifiés : exclut les profils non vérifiés")
    void filterVerifiedOnly() {
        List<Artisan> verified = artisans.search(criteria(null, null, null, 0, null, true, null));
        assertEquals(10, verified.size());
        assertTrue(verified.stream().allMatch(Artisan::isVerified));
    }

    @Test
    @DisplayName("filtre disponibilité : « aujourd'hui » ne renvoie que les artisans disponibles aujourd'hui")
    void filterByAvailability() {
        List<Artisan> today = artisans.search(criteria(null, null, null, 0, Availability.TODAY, false, null));
        assertFalse(today.isEmpty());
        assertTrue(today.stream().allMatch(a -> a.getAvailability() == Availability.TODAY));
        List<Artisan> thisWeek = artisans.search(criteria(null, null, null, 0, Availability.THIS_WEEK, false, null));
        assertTrue(thisWeek.size() > today.size());
        assertTrue(thisWeek.stream().noneMatch(a -> a.getAvailability() == Availability.LATER));
    }

    @Test
    @DisplayName("tri : prix croissant, expérience décroissante, et note par défaut si tri absent")
    void sortOrders() {
        List<Artisan> byPrice = artisans.search(criteria(null, null, null, 0, null, false, Sort.PRICE));
        for (int i = 1; i < byPrice.size(); i++) {
            assertTrue(byPrice.get(i - 1).getPriceFrom().compareTo(byPrice.get(i).getPriceFrom()) <= 0);
        }
        List<Artisan> byExperience = artisans.search(criteria(null, null, null, 0, null, false, Sort.EXPERIENCE));
        for (int i = 1; i < byExperience.size(); i++) {
            assertTrue(byExperience.get(i - 1).getYearsOfExperience() >= byExperience.get(i).getYearsOfExperience());
        }
        assertEquals(artisans.search(ArtisanSearchCriteria.all()).get(0).getId(),
                artisans.search(criteria(null, null, null, 0, null, false, null)).get(0).getId());
    }

    @Test
    @DisplayName("filtres combinés : métier + ville + vérifiés")
    void combinedFilters() {
        Trade plomberie = trade("Plomberie");
        City casa = city("Casablanca");
        List<Artisan> result = artisans.search(criteria(null, plomberie, casa, 0, null, true, Sort.RATING));
        assertEquals(1, result.size());
        assertEquals("u-art-hicham", result.get(0).getId());
    }

    @Test
    @DisplayName("profil : trouvé par id avec ses avis et zones ; id inconnu ou null → vide")
    void findById() {
        Optional<Artisan> ahmed = artisans.findById(MockStore.ARTISAN_ID);
        assertTrue(ahmed.isPresent());
        assertEquals("Ahmed El Amine", ahmed.get().getDisplayName());
        assertFalse(ahmed.get().getReviews().isEmpty());
        assertTrue(ahmed.get().getCoveredAreas().contains("Salé"));
        assertTrue(artisans.findById("inconnu").isEmpty());
        assertTrue(artisans.findById(null).isEmpty());
    }

    @Test
    @DisplayName("mieux notés : limite respectée, vérifiés uniquement, ordre décroissant")
    void findTopRated() {
        List<Artisan> top = artisans.findTopRated(3);
        assertEquals(3, top.size());
        assertTrue(top.stream().allMatch(Artisan::isVerified));
        assertTrue(top.get(0).getAverageRating() >= top.get(1).getAverageRating());
        assertTrue(top.get(1).getAverageRating() >= top.get(2).getAverageRating());
        assertTrue(artisans.findTopRated(0).isEmpty());
        assertEquals(10, artisans.findTopRated(100).size());
    }

    @Test
    @DisplayName("statistiques : demandes reçues de l'artisan de démo ; artisan inconnu sans erreur")
    void stats() {
        ArtisanStats ahmed = artisans.getStats(MockStore.ARTISAN_ID);
        assertEquals(3, ahmed.getNewRequests());
        assertEquals(4.8, ahmed.getAverageRating(), 0.0001);
        assertEquals(120, ahmed.getReviewCount());
        assertTrue(ahmed.getCompletedInterventions() >= 26);

        ArtisanStats unknown = artisans.getStats("inconnu");
        assertNotNull(unknown);
        assertEquals(0, unknown.getNewRequests());
        assertEquals(0, unknown.getReviewCount());
    }

    @Test
    @DisplayName("rendez-vous à venir : triés du plus proche au plus lointain, limite respectée")
    void upcomingAppointments() {
        var appointments = artisans.findUpcomingAppointments(MockStore.ARTISAN_ID, 2);
        assertEquals(2, appointments.size());
        assertTrue(appointments.get(0).getStartsAt().isBefore(appointments.get(1).getStartsAt()));
        assertTrue(appointments.stream().allMatch(a -> a.getStartsAt().isAfter(java.time.LocalDateTime.now())));
    }
}