package ma.fixi.controller;

import java.util.List;
import java.util.Locale;
import javafx.beans.property.ReadOnlyObjectWrapper;
import javafx.beans.property.ReadOnlyStringWrapper;
import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.collections.transformation.FilteredList;
import javafx.fxml.FXML;
import javafx.geometry.Pos;
import javafx.scene.control.Button;
import javafx.scene.control.ComboBox;
import javafx.scene.control.Label;
import javafx.scene.control.TableCell;
import javafx.scene.control.TableColumn;
import javafx.scene.control.TableView;
import javafx.scene.control.TextArea;
import javafx.scene.control.TextField;
import javafx.scene.layout.FlowPane;
import javafx.scene.layout.HBox;
import javafx.scene.layout.Priority;
import javafx.scene.layout.VBox;
import ma.fixi.model.Artisan;
import ma.fixi.model.ArtisanApplication;
import ma.fixi.model.ArtisanDocument;
import ma.fixi.model.VerificationStatus;
import ma.fixi.service.Services;
import ma.fixi.util.Async;
import ma.fixi.util.Formats;
import ma.fixi.view.Page;
import ma.fixi.view.Route;
import ma.fixi.view.component.Combos;
import ma.fixi.view.component.Dialogs;
import ma.fixi.view.component.Toast;
import ma.fixi.view.component.Ui;

/** Validation des artisans : liste des dossiers à gauche, dossier et décision à droite. */
public class AdminArtisansController implements Page {

    @FXML private TextField filterField;
    @FXML private ComboBox<VerificationStatus> statusCombo;
    @FXML private Label countLabel;
    @FXML private TableView<ArtisanApplication> table;
    @FXML private TableColumn<ArtisanApplication, String> nameColumn;
    @FXML private TableColumn<ArtisanApplication, String> tradeColumn;
    @FXML private TableColumn<ArtisanApplication, String> documentsColumn;
    @FXML private TableColumn<ArtisanApplication, VerificationStatus> statusColumn;
    @FXML private VBox detailBox;

    private final ObservableList<ArtisanApplication> all = FXCollections.observableArrayList();
    private final FilteredList<ArtisanApplication> filtered = new FilteredList<>(all);

    @FXML
    private void initialize() {
        nameColumn.setCellValueFactory(c -> new ReadOnlyStringWrapper(c.getValue().artisan().getDisplayName()));
        tradeColumn.setCellValueFactory(c -> new ReadOnlyStringWrapper(tradeAndCity(c.getValue().artisan())));
        documentsColumn.setCellValueFactory(c -> new ReadOnlyStringWrapper(c.getValue().documents().size() + " / "
                + ArtisanDocument.Type.values().length));
        statusColumn.setCellValueFactory(c -> new ReadOnlyObjectWrapper<>(c.getValue().status()));
        statusColumn.setCellFactory(col -> new TableCell<>() {
            @Override
            protected void updateItem(VerificationStatus s, boolean empty) {
                super.updateItem(s, empty);
                setText(null);
                setGraphic(empty || s == null ? null : Ui.badge(s.getLabel(), s.getBadgeClass()));
            }
        });
        statusCombo.getItems().add(null);
        statusCombo.getItems().addAll(VerificationStatus.values());
        Combos.labels(statusCombo, VerificationStatus::getLabel, "Tous les statuts");
        statusCombo.valueProperty().addListener((o, a, b) -> applyFilter());
        filterField.textProperty().addListener((o, a, b) -> applyFilter());
        table.setItems(filtered);
        table.setPlaceholder(new Label("Aucun dossier ne correspond."));
        table.getSelectionModel().selectedItemProperty().addListener((o, a, b) -> show(b));
        show(null);
    }

    @Override
    public void onShow(Route route, Object param) {
        reload(null);
    }

    private void reload(String selectId) {
        Async.run(() -> Services.verification().findAll(), list -> {
            all.setAll(list);
            applyFilter();
            filtered.stream().filter(x -> x.artisan().getId().equals(selectId)).findFirst()
                    .ifPresentOrElse(x -> table.getSelectionModel().select(x), () -> {
                        if (!filtered.isEmpty()) {
                            table.getSelectionModel().select(0);
                        }
                    });
        }, e -> Toast.error(table, Async.userMessage(e)));
    }

    private void applyFilter() {
        String q = filterField.getText() == null ? "" : filterField.getText().trim().toLowerCase(Locale.ROOT);
        VerificationStatus status = statusCombo.getValue();
        filtered.setPredicate(a -> (status == null || a.status() == status) && (q.isEmpty()
                || (a.artisan().getDisplayName() + " " + a.email() + " " + tradeAndCity(a.artisan()))
                .toLowerCase(Locale.ROOT).contains(q)));
        long pending = all.stream().filter(a -> a.status() == VerificationStatus.PENDING).count();
        countLabel.setText(all.size() + " artisans · " + pending + " à vérifier");
    }

    private static String tradeAndCity(Artisan a) {
        return (a.getTrade() == null ? "Métier non renseigné" : a.getTrade().getNameFr()) + " · " + a.getCity().getNameFr();
    }

    private void show(ArtisanApplication app) {
        detailBox.getChildren().clear();
        if (app == null) {
            detailBox.getChildren().add(Ui.emptyState("fth-user-check", "Aucun dossier sélectionné",
                    "Choisissez un artisan dans la liste pour voir ses justificatifs.", null));
            return;
        }
        Artisan a = app.artisan();
        Label name = Ui.label(a.getDisplayName(), "h2");
        name.setWrapText(true);
        HBox head = new HBox(14, Ui.avatar(a.getDisplayName(), 56, a.isVerified()),
                new VBox(6, name, Ui.badge(app.status().getLabel(), app.status().getBadgeClass())));
        head.setAlignment(Pos.CENTER_LEFT);
        Label description = new Label(a.getDescription() == null || a.getDescription().isBlank()
                ? "Aucune présentation." : a.getDescription());
        description.setWrapText(true);
        detailBox.getChildren().addAll(head,
                Ui.iconText("fth-tool", tradeAndCity(a)), Ui.iconText("fth-briefcase", Formats.years(a.getYearsOfExperience())),
                Ui.iconText("fth-mail", app.email()),
                Ui.iconText("fth-phone", app.phone() == null ? "Téléphone non renseigné" : app.phone()),
                Ui.iconText("fth-calendar", "Inscrit le " + Formats.date(app.registeredAt())), description,
                Ui.label("Justificatifs", "section-title"));
        for (ArtisanDocument.Type type : ArtisanDocument.Type.values()) {
            ArtisanDocument doc = app.document(type);
            Label label = new Label(type.getLabel());
            label.setWrapText(true);
            VBox text = new VBox(2, label, Ui.label(doc == null ? "Non déposé" : doc.fileName(), "text-subtle"));
            HBox.setHgrow(text, Priority.ALWAYS);
            HBox row = new HBox(10, Ui.icon(doc == null ? "fth-x-circle" : "fth-check-circle", 18,
                    doc == null ? "icon-muted" : "icon-success"), text);
            row.setAlignment(Pos.CENTER_LEFT);
            if (doc != null) {
                Button open = Ui.button("Ouvrir", "btn-secondary", null);
                open.getStyleClass().add("btn-small");
                open.setOnAction(e -> Actions.openFile(detailBox, doc.path()));
                row.getChildren().add(open);
            }
            detailBox.getChildren().add(row);
        }
        FlowPane actions = new FlowPane(10, 10);
        if (app.status() != VerificationStatus.VERIFIED) {
            Button ok = Ui.button(app.status() == VerificationStatus.SUSPENDED ? "Réactiver" : "Valider", "btn-primary", "fth-check");
            ok.setOnAction(e -> confirmValidation(app));
            actions.getChildren().add(ok);
        }
        if (app.status() == VerificationStatus.PENDING) {
            actions.getChildren().add(refusal(app, VerificationStatus.REJECTED, "Refuser"));
        }
        if (app.status() == VerificationStatus.VERIFIED) {
            actions.getChildren().add(refusal(app, VerificationStatus.SUSPENDED, "Suspendre"));
        }
        detailBox.getChildren().add(actions);
    }

    private void confirmValidation(ArtisanApplication app) {
        int missing = ArtisanDocument.Type.values().length - app.documents().size();
        Dialogs.confirm(detailBox, "Valider " + app.artisan().getDisplayName() + " ?", (missing > 0
                        ? "Attention : il manque " + missing + (missing > 1 ? " justificatifs. " : " justificatif. ") : "")
                        + "Le badge « Vérifié » sera visible par tous les clients.", "Valider", false,
                () -> decide(app, VerificationStatus.VERIFIED, null));
    }

    private Button refusal(ArtisanApplication app, VerificationStatus status, String label) {
        Button b = Ui.button(label, "btn-danger-outline", null);
        b.setOnAction(e -> {
            TextArea reason = new TextArea();
            reason.setPromptText("Ex. L'attestation d'assurance est expirée");
            reason.setWrapText(true);
            reason.setPrefRowCount(3);
            Label error = Ui.label("", "field-error");
            Button cancel = Ui.button("Retour", "btn-secondary", null);
            Button ok = Ui.button(label, "btn-danger", null);
            Dialogs.Handle h = Dialogs.show(detailBox, label + " " + app.artisan().getDisplayName() + " ?",
                    new VBox(8, Ui.label("Motif envoyé à l'artisan", "form-label"), reason, error), List.of(cancel, ok));
            cancel.setOnAction(x -> h.close());
            ok.setOnAction(x -> {
                if (reason.getText() == null || reason.getText().isBlank()) {
                    error.setText("Indiquez le motif : l'artisan le recevra.");
                    return;
                }
                h.close();
                decide(app, status, reason.getText());
            });
        });
        return b;
    }

    private void decide(ArtisanApplication app, VerificationStatus status, String reason) {
        Async.run(() -> Services.verification().decide(app.artisan().getId(), status, reason), () -> {
            Toast.success(table, app.artisan().getDisplayName() + " : " + status.getLabel().toLowerCase(Locale.ROOT) + ".");
            reload(app.artisan().getId());
        }, e -> Toast.error(table, Async.userMessage(e)));
    }
}
