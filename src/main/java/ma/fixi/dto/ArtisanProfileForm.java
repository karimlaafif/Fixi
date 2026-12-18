package ma.fixi.dto;

import java.math.BigDecimal;
import java.util.List;
import ma.fixi.model.City;
import ma.fixi.model.Trade;

/** Fiche professionnelle modifiée par l'artisan depuis « Mon profil ». */
public record ArtisanProfileForm(Trade trade, City city, int yearsOfExperience, BigDecimal priceFrom,
                                 String description, List<City> coveredCities) {
}
