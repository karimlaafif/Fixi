package ma.fixi.service.mock;

import java.util.Comparator;
import java.util.List;
import ma.fixi.model.City;
import ma.fixi.service.CityService;

/** Gestion fictive des villes. */
public class MockCityService implements CityService {

    private final MockStore store;

    public MockCityService(MockStore store) {
        this.store = store;
    }

    @Override
    public synchronized List<City> findAll() {
        return store.cities.stream().sorted(Comparator.comparing(City::getNameFr)).toList();
    }

    @Override
    public synchronized City save(City city) {
        if (store.cities.stream().anyMatch(c -> !c.getId().equals(city.getId())
                && c.getNameFr().equalsIgnoreCase(city.getNameFr().trim()))) {
            throw new ma.fixi.service.ServiceException("Une ville porte déjà ce nom.");
        }
        if (city.getId() == null) {
            city.setId(MockStore.newId());
        } else if (!store.cities.removeIf(c -> c.getId().equals(city.getId()))) {
            throw new ma.fixi.service.ServiceException("Cette ville n'existe plus. Actualisez la liste.");
        }
        store.cities.add(city);
        return city;
    }

    @Override
    public synchronized void delete(String cityId) {
        if (store.artisans.stream().anyMatch(a -> a.getCity().getId().equals(cityId))
                || store.requests.stream().anyMatch(r -> r.getCity().getId().equals(cityId))) {
            throw new ma.fixi.service.ServiceException(
                    "Cette ville est utilisée par des artisans ou des demandes. Désactivez-la plutôt.");
        }
        store.cities.removeIf(c -> c.getId().equals(cityId));
    }

    @Override
    public synchronized List<City> findActive() {
        return store.cities.stream()
                .filter(City::isActive)
                .sorted(Comparator.comparing(City::getNameFr))
                .toList();
    }
}
