package ma.fixi.service.jdbc;

import java.util.List;
import ma.fixi.model.City;
import ma.fixi.service.CityService;
import ma.fixi.service.ServiceException;

/** Gestion des villes stockées dans la table MySQL {@code city}. */
public class JdbcCityService implements CityService {

    private static final String SELECT = "SELECT id, name_fr, name_ar, latitude, longitude, is_active FROM city ";
    private static final String IN_USE = "Cette ville est utilisée par des artisans ou des demandes. Désactivez-la plutôt.";

    @Override
    public List<City> findActive() {
        return query(SELECT + "WHERE is_active = TRUE ORDER BY name_fr");
    }

    @Override
    public List<City> findAll() {
        return query(SELECT + "ORDER BY name_fr");
    }

    private static List<City> query(String sql) {
        return Db.read("Impossible de charger les villes. Vérifiez la connexion à la base.", c -> Db.list(c, rs -> {
            City city = new City();
            city.setId(rs.getString("id"));
            city.setNameFr(rs.getString("name_fr"));
            city.setNameAr(rs.getString("name_ar"));
            city.setLatitude(rs.getBigDecimal("latitude"));
            city.setLongitude(rs.getBigDecimal("longitude"));
            city.setActive(rs.getBoolean("is_active"));
            return city;
        }, sql));
    }

    @Override
    public City save(City city) {
        return Db.tx("Impossible d'enregistrer la ville.", c -> {
            String name = city.getNameFr().trim();
            if (Db.count(c, "SELECT COUNT(*) FROM city WHERE LOWER(name_fr) = LOWER(?) AND id <> ?", name,
                    city.getId() == null ? "" : city.getId()) > 0) {
                throw new ServiceException("Une ville porte déjà ce nom.");
            }
            if (city.getId() == null) {
                city.setId(Db.newId());
                Db.update(c, "INSERT INTO city (name_fr, name_ar, latitude, longitude, is_active, id) VALUES (?, ?, ?, ?, ?, ?)",
                        name, city.getNameAr().trim(), city.getLatitude(), city.getLongitude(), city.isActive(), city.getId());
            } else if (Db.count(c, "SELECT COUNT(*) FROM city WHERE id = ?", city.getId()) == 0) {
                throw new ServiceException("Cette ville n'existe plus. Actualisez la liste.");
            } else {
                Db.update(c, "UPDATE city SET name_fr = ?, name_ar = ?, latitude = ?, longitude = ?, is_active = ? WHERE id = ?",
                        name, city.getNameAr().trim(), city.getLatitude(), city.getLongitude(), city.isActive(), city.getId());
            }
            return city;
        });
    }

    @Override
    public void delete(String cityId) {
        Db.run("Impossible de supprimer la ville.", c -> {
            try {
                Db.update(c, "DELETE FROM city WHERE id = ?", cityId);
            } catch (java.sql.SQLIntegrityConstraintViolationException e) {
                throw new ServiceException(IN_USE, e);
            }
        });
    }
}
