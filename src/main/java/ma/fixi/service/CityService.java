package ma.fixi.service;

import java.util.List;
import ma.fixi.model.City;

/** Gestion des villes. Table : {@code city}. */
public interface CityService {

    /** Villes actives, triées par nom français. */
    List<City> findActive();

    /** Toutes les villes, pour l'administration. */
    List<City> findAll();

    /**
     * Ajoute la ville si son id est {@code null}, sinon la modifie.
     *
     * @throws ServiceException si une autre ville porte déjà ce nom
     */
    City save(City city);

    /** @throws ServiceException si la ville est utilisée par un artisan ou une demande */
    void delete(String cityId);
}
