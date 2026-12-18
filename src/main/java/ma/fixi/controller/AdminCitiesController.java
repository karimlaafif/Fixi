package ma.fixi.controller;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Locale;
import javafx.beans.property.ReadOnlyObjectWrapper;
import javafx.beans.property.ReadOnlyStringWrapper;
import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.collections.transformation.FilteredList;
import javafx.fxml.FXML;
import javafx.geometry.NodeOrientation;
import javafx.scene.control.Button;
import javafx.scene.control.CheckBox;
import javafx.scene.control.Label;
import javafx.scene.control.TableCell;
import javafx.scene.control.TableColumn;
import javafx.scene.control.TableView;
import javafx.scene.control.TextField;
import ma.fixi.model.City;
import ma.fixi.service.Services;
import ma.fixi.util.Async;
import ma.fixi.util.Validators;
import ma.fixi.view.Page;
import ma.fixi.view.Route;
import ma.fixi.view.component.Dialogs;
import ma.fixi.view.component.FieldError;
import ma.fixi.view.component.Toast;
import ma.fixi.view.component.Ui;

/**
 * CRUD des villes : tableau à gauche, formulaire à droite.
 * Sélectionner une ligne la charge dans le formulaire ; « Vider » repasse en mode ajout.
 */
public class AdminCitiesController implements Page {

    @FXML private TextField filterField;
    @FXML private Label countLabel;
    @FXML private TableView<City> table;
    @FXML private TableColumn<City, String> nameFrColumn;
    @FXML private TableColumn<City, String> nameArColumn;
    @FXML private TableColumn<City, Boolean> activeColumn;
    @FXML private Label formTitle;
    @FXML private Label formHint;
    @FXML private TextField nameFrField;
    @FXML private TextField nameArField;
    @FXML private Label nameFrError;
    @FXML private Label nameArError;
    @FXML private TextField latitudeField;
    @FXML private TextField longitudeField;
    @FXML private Label coordinatesError;
    @FXML private CheckBox activeCheck;
    @FXML private Button saveButton;
    @FXML private Button deleteButton;

    private static final String COORDINATES_HELP = "Saisissez la latitude et la longitude, par exemple 34,02 et -6,84.";

    private final ObservableList<City> cities = FXCollections.observableArrayList();
    private final FilteredList<City> filtered = new FilteredList<>(cities);
    private City editing;

    @FXML
    private void initialize() {
        nameFrColumn.setCellValueFactory(c -> new ReadOnlyStringWrapper(c.getValue().getNameFr()));
        nameArColumn.setCellValueFactory(c -> new ReadOnlyStringWrapper(c.getValue().getNameAr()));
        nameArColumn.setCellFactory(col -> {
            TableCell<City, String> cell = new TableCell<>() {
                @Override
                protected void updateItem(String item, boolean empty) {
                    super.updateItem(item, empty);
                    setText(empty ? null : item);
                }
            };
            cell.setNodeOrientation(NodeOrientation.LEFT_TO_RIGHT);
            return cell;
        });
        activeColumn.setCellValueFactory(c -> new ReadOnlyObjectWrapper<>(c.getValue().isActive()));
        activeColumn.setCellFactory(col -> new TableCell<>() {
            @Override
            protected void updateItem(Boolean active, boolean empty) {
                super.updateItem(active, empty);
                setText(null);
                setGraphic(empty || active == null ? null
                        : active ? Ui.badge("Active", "badge-success") : Ui.badge("Inactive", "badge-neutral"));
            }
        });
        table.setItems(filtered);
        table.setPlaceholder(new Label("Aucune ville. Ajoutez-en une avec le formulaire."));
        table.getSelectionModel().selectedItemProperty().addListener((obs, old, now) -> {
            if (now != null) {
                edit(now);
            }
        });
        filterField.textProperty().addListener((o, a, b) -> applyFilter());
        clearForm();
    }

    @Override
    public void onShow(Route route, Object param) {
        reload(null);
    }

    private void reload(String selectId) {
        Async.run(() -> Services.cities().findAll(), list -> {
            cities.setAll(list);
            applyFilter();
            if (selectId != null) {
                cities.stream().filter(t -> t.getId().equals(selectId)).findFirst()
                        .ifPresent(t -> table.getSelectionModel().select(t));
            }
        }, e -> Toast.error(table, Async.userMessage(e)));
    }

    private void applyFilter() {
        String q = filterField.getText() == null ? "" : filterField.getText().trim().toLowerCase(Locale.ROOT);
        filtered.setPredicate(t -> q.isEmpty() || t.getNameFr().toLowerCase(Locale.ROOT).contains(q)
                || t.getNameAr().contains(q));
        long active = cities.stream().filter(City::isActive).count();
        countLabel.setText(cities.size() + " villes · " + active + " actives");
    }

    private void edit(City t) {
        editing = t;
        formTitle.setText("Modifier la ville");
        formHint.setText("Les changements sont visibles immédiatement par les clients.");
        nameFrField.setText(t.getNameFr());
        nameArField.setText(t.getNameAr());
        latitudeField.setText(t.getLatitude() == null ? "" : t.getLatitude().toPlainString());
        longitudeField.setText(t.getLongitude() == null ? "" : t.getLongitude().toPlainString());
        activeCheck.setSelected(t.isActive());
        saveButton.setText("Mettre à jour");
        saveButton.setGraphic(Ui.icon("fth-check", 15));
        deleteButton.setVisible(true);
        deleteButton.setManaged(true);
        clearErrors();
    }

    private void clearForm() {
        editing = null;
        table.getSelectionModel().clearSelection();
        formTitle.setText("Ajouter une ville");
        formHint.setText("La ville apparaîtra dans la recherche et dans le formulaire de demande.");
        nameFrField.clear();
        nameArField.clear();
        latitudeField.clear();
        longitudeField.clear();
        activeCheck.setSelected(true);
        saveButton.setText("Ajouter");
        saveButton.setGraphic(Ui.icon("fth-plus", 15));
        deleteButton.setVisible(false);
        deleteButton.setManaged(false);
        clearErrors();
    }

    private void clearErrors() {
        FieldError.set(nameFrField, nameFrError, null);
        FieldError.set(nameArField, nameArError, null);
        FieldError.set(latitudeField, coordinatesError, null);
        FieldError.set(longitudeField, coordinatesError, null);
    }

    @FXML
    private void onSave() {
        boolean bad = FieldError.set(nameFrField, nameFrError, Validators.required(nameFrField.getText(), "Le nom en français"));
        bad |= FieldError.set(nameArField, nameArError, Validators.required(nameArField.getText(), "Le nom en arabe"));
        boolean badLatitude = coordinate(latitudeField.getText(), 90) == null;
        boolean badLongitude = coordinate(longitudeField.getText(), 180) == null;
        FieldError.set(latitudeField, coordinatesError, badLatitude ? COORDINATES_HELP : null);
        FieldError.set(longitudeField, coordinatesError, badLongitude ? COORDINATES_HELP : null);
        if (badLatitude || badLongitude) {
            coordinatesError.setText(COORDINATES_HELP);
            coordinatesError.setVisible(true);
            coordinatesError.setManaged(true);
            bad = true;
        }
        if (bad) {
            return;
        }
        City t = new City();
        t.setId(editing == null ? null : editing.getId());
        t.setNameFr(nameFrField.getText().trim());
        t.setNameAr(nameArField.getText().trim());
        t.setLatitude(coordinate(latitudeField.getText(), 90));
        t.setLongitude(coordinate(longitudeField.getText(), 180));
        t.setActive(activeCheck.isSelected());
        boolean creating = editing == null;
        saveButton.setDisable(true);
        Async.run(() -> Services.cities().save(t), saved -> {
            saveButton.setDisable(false);
            Toast.success(table, creating ? "Ville « " + saved.getNameFr() + " » ajoutée." : "Ville mise à jour.");
            if (creating) {
                clearForm();
                reload(null);
            } else {
                reload(saved.getId());
            }
        }, e -> {
            saveButton.setDisable(false);
            Toast.error(table, Async.userMessage(e));
        });
    }

    @FXML
    private void onDelete() {
        if (editing == null) {
            return;
        }
        City t = editing;
        Dialogs.confirm(table, "Supprimer « " + t.getNameFr() + " » ?",
                "La ville sera retirée définitivement. Si elle est déjà utilisée, désactivez-la plutôt.",
                "Supprimer", true, () -> Async.run(() -> Services.cities().delete(t.getId()), () -> {
                    Toast.success(table, "Ville supprimée.");
                    clearForm();
                    reload(null);
                }, e -> Toast.error(table, Async.userMessage(e))));
    }

    @FXML
    private void onClear() {
        clearForm();
    }

    /** Coordonnée en degrés, arrondie à 6 décimales, ou {@code null} si la saisie est invalide. */
    private static BigDecimal coordinate(String text, int max) {
        try {
            BigDecimal v = new BigDecimal(text.trim().replace(',', '.')).setScale(6, RoundingMode.HALF_UP);
            return v.abs().compareTo(BigDecimal.valueOf(max)) <= 0 ? v : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
