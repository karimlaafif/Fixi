package ma.fixi.controller;

import java.io.File;
import java.math.BigDecimal;
import java.util.List;
import javafx.geometry.Pos;
import javafx.scene.control.Button;
import javafx.scene.control.ComboBox;
import javafx.scene.control.Label;
import javafx.scene.control.TextArea;
import javafx.scene.control.TextField;
import javafx.scene.control.ToggleButton;
import javafx.scene.layout.FlowPane;
import javafx.scene.layout.HBox;
import javafx.scene.layout.Priority;
import javafx.scene.layout.VBox;
import javafx.stage.FileChooser;
import ma.fixi.dto.ArtisanProfileForm;
import ma.fixi.model.Artisan;
import ma.fixi.model.ArtisanApplication;
import ma.fixi.model.ArtisanDocument;
import ma.fixi.model.City;
import ma.fixi.model.Trade;
import ma.fixi.service.Services;
import ma.fixi.util.Async;
import ma.fixi.util.Formats;
import ma.fixi.util.Validators;
import ma.fixi.view.Navigator;
import ma.fixi.view.component.Combos;
import ma.fixi.view.component.Toast;
import ma.fixi.view.component.Ui;

/** Partie « artisan » de la page Mon profil : fiche visible par les clients et justificatifs. */
final class ArtisanProfilePanel {

    private final VBox box;
    private final String artisanId;

    ArtisanProfilePanel(VBox box, String artisanId) {
        this.box = box;
        this.artisanId = artisanId;
    }

    private record Data(Artisan artisan, ArtisanApplication application, List<Trade> trades, List<City> cities) {
    }

    void load() {
        Async.run(() -> new Data(Services.artisans().findById(artisanId).orElse(new Artisan()),
                        Services.verification().find(artisanId).orElse(null),
                        Services.trades().findActive(), Services.cities().findActive()),
                d -> box.getChildren().setAll(form(d), documents(d.application())),
                e -> Toast.error(box, Async.userMessage(e)));
    }

    private VBox form(Data d) {
        Artisan a = d.artisan();
        ComboBox<Trade> trade = combo(d.trades(), "Choisir un métier");
        Combos.labels(trade, Trade::getNameFr, null);
        trade.setValue(a.getTrade());
        ComboBox<City> city = combo(d.cities(), "Choisir une ville");
        Combos.labels(city, City::getNameFr, null);
        city.setValue(a.getCity());
        TextField years = new TextField(String.valueOf(a.getYearsOfExperience()));
        TextField price = new TextField(a.getPriceFrom() == null ? ""
                : a.getPriceFrom().stripTrailingZeros().toPlainString().replace('.', ','));
        price.setPromptText("Ex. 150 (facultatif)");
        TextArea description = new TextArea(a.getDescription());
        description.setPromptText("Présentez votre savoir-faire aux clients.");
        description.setWrapText(true);
        description.setPrefRowCount(4);
        FlowPane areas = new FlowPane(8, 8);
        for (City c : d.cities()) {
            ToggleButton chip = new ToggleButton(c.getNameFr());
            chip.getStyleClass().add("filter-chip");
            chip.setUserData(c);
            chip.setSelected(a.getCoveredAreas() != null && a.getCoveredAreas().contains(c.getNameFr()));
            areas.getChildren().add(chip);
        }
        Label error = Ui.label("", "field-error");
        Button save = Ui.button("Enregistrer la fiche", "btn-primary", "fth-check");
        save.setOnAction(e -> {
            String experience = years.getText() == null ? "" : years.getText().trim();
            String problem = trade.getValue() == null || city.getValue() == null ? "Choisissez votre métier et votre ville."
                    : !experience.matches("\\d{1,2}") ? "L'expérience doit être un nombre d'années, par exemple 5."
                    : Validators.optionalAmount(price.getText());
            error.setText(problem == null ? "" : problem);
            if (problem != null) {
                return;
            }
            List<City> covered = areas.getChildren().stream().map(n -> (ToggleButton) n).filter(ToggleButton::isSelected)
                    .map(n -> (City) n.getUserData()).toList();
            BigDecimal from = Validators.parseAmount(price.getText());
            ArtisanProfileForm form = new ArtisanProfileForm(trade.getValue(), city.getValue(), Integer.parseInt(experience),
                    from, description.getText() == null ? "" : description.getText().trim(), covered);
            save.setDisable(true);
            Async.run(() -> Services.artisans().updateProfile(artisanId, form), () -> {
                save.setDisable(false);
                Toast.success(box, "Fiche enregistrée.");
            }, ex -> {
                save.setDisable(false);
                Toast.error(box, Async.userMessage(ex));
            });
        });
        HBox first = new HBox(16, labelled("Métier", trade), labelled("Ville", city));
        HBox second = new HBox(16, labelled("Années d'expérience", years), labelled("Tarif à partir de (MAD)", price));
        HBox buttons = new HBox(save);
        buttons.setAlignment(Pos.CENTER_RIGHT);
        VBox card = new VBox(16, Ui.label("Fiche professionnelle", "section-title"), first, second,
                labelled("Présentation", description), labelled("Villes couvertes", areas), error, buttons);
        card.getStyleClass().add("card");
        return card;
    }

    private static <T> ComboBox<T> combo(List<T> items, String prompt) {
        ComboBox<T> c = new ComboBox<>();
        c.getItems().setAll(items);
        c.setPromptText(prompt);
        c.setMaxWidth(Double.MAX_VALUE);
        return c;
    }

    private static VBox labelled(String text, javafx.scene.Node field) {
        VBox v = new VBox(8, Ui.label(text, "form-label"), field);
        HBox.setHgrow(v, Priority.ALWAYS);
        v.setPrefWidth(300);
        return v;
    }

    private VBox documents(ArtisanApplication app) {
        HBox title = new HBox(12, Ui.label("Justificatifs", "section-title"));
        title.setAlignment(Pos.CENTER_LEFT);
        if (app != null) {
            title.getChildren().add(Ui.badge(app.status().getLabel(), app.status().getBadgeClass()));
        }
        Label hint = Ui.label("L'équipe Fixi vérifie ces documents avant d'afficher le badge « Vérifié ».", "text-muted");
        hint.setWrapText(true);
        VBox card = new VBox(14, title, hint);
        card.getStyleClass().add("card");
        if (app == null) {
            hint.setText("Enregistrez d'abord votre fiche professionnelle.");
            return card;
        }
        for (ArtisanDocument.Type type : ArtisanDocument.Type.values()) {
            ArtisanDocument doc = app.document(type);
            VBox text = new VBox(3, Ui.label(type.getLabel(), "semibold"), Ui.label(doc == null ? "Non déposé"
                    : doc.fileName() + " · " + Formats.date(doc.uploadedAt()), "text-subtle"));
            HBox.setHgrow(text, Priority.ALWAYS);
            Button upload = Ui.button(doc == null ? "Déposer" : "Remplacer", "btn-secondary", "fth-upload");
            upload.getStyleClass().add("btn-small");
            upload.setOnAction(e -> upload(type));
            HBox row = new HBox(12, Ui.iconTile(doc == null ? "fth-file" : "fth-file-text", 40,
                    doc == null ? "tile-lilac" : "tile-green"), text, upload);
            row.setAlignment(Pos.CENTER_LEFT);
            card.getChildren().add(row);
        }
        return card;
    }

    private void upload(ArtisanDocument.Type type) {
        FileChooser chooser = new FileChooser();
        chooser.setTitle(type.getLabel());
        chooser.getExtensionFilters().add(new FileChooser.ExtensionFilter("PDF ou image", "*.pdf", "*.png", "*.jpg", "*.jpeg"));
        File file = chooser.showOpenDialog(Navigator.stage());
        if (file != null) {
            Async.run(() -> {
                Services.verification().addDocument(artisanId, type, file);
                return Services.verification().find(artisanId).orElse(null);
            }, app -> {
                box.getChildren().set(1, documents(app));
                Toast.success(box, "Justificatif déposé.");
            }, e -> Toast.error(box, Async.userMessage(e)));
        }
    }
}
