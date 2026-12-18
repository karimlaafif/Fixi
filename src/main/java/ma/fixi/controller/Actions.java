package ma.fixi.controller;

import java.awt.Desktop;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Locale;
import javafx.scene.Node;
import javafx.scene.control.Tooltip;
import javafx.scene.image.Image;
import javafx.scene.image.ImageView;
import javafx.scene.layout.FlowPane;
import javafx.scene.layout.StackPane;
import javafx.stage.FileChooser;
import ma.fixi.model.Attachment;
import ma.fixi.model.RequestDetails;
import ma.fixi.model.ServiceRequest;
import ma.fixi.service.Services;
import ma.fixi.util.Async;
import ma.fixi.view.Navigator;
import ma.fixi.view.Route;
import ma.fixi.view.Session;
import ma.fixi.view.component.Toast;
import ma.fixi.view.component.Ui;

/** Actions partagées par plusieurs écrans. */
final class Actions {

    private Actions() {
    }

    /** Bouton « Contacter » : ouvre (ou crée) la conversation avec l'artisan, puis affiche la messagerie. */
    static void contactArtisan(Node source, String artisanId) {
        String clientId = Session.user().getId();
        Async.run(() -> Services.messages().openWithArtisan(clientId, artisanId),
                conversation -> Navigator.goTo(Route.MESSAGES, conversation.getId()),
                e -> Toast.error(source, Async.userMessage(e)));
    }

    /** Ouvre un fichier joint avec l'application par défaut, hors du fil JavaFX. */
    static void openFile(Node source, Path file) {
        if (file == null || !Files.isRegularFile(file)) {
            Toast.error(source, "Ce fichier n'est pas disponible sur cet ordinateur.");
            return;
        }
        Async.run(() -> Desktop.getDesktop().open(file.toFile()), () -> { },
                e -> Toast.error(source, "Impossible d'ouvrir le fichier."));
    }

    /** Vignettes cliquables des photos d'une demande. */
    static Node attachments(Node source, List<Attachment> files) {
        FlowPane pane = new FlowPane(10, 10);
        for (Attachment f : files) {
            StackPane thumb = new StackPane();
            thumb.getStyleClass().add("photo-thumb");
            thumb.setPrefSize(84, 84);
            if (Files.isRegularFile(f.path()) && f.name().toLowerCase(Locale.ROOT).matches(".*\\.(png|jpe?g|gif|bmp)")) {
                ImageView view = new ImageView(new Image(f.path().toUri().toString(), 76, 76, true, true, true));
                thumb.getChildren().add(view);
            } else {
                thumb.getChildren().add(Ui.icon("fth-image", 24, "icon-muted"));
            }
            thumb.setStyle("-fx-cursor: hand;");
            Tooltip.install(thumb, new Tooltip(f.name()));
            thumb.setOnMouseClicked(e -> openFile(source, f.path()));
            pane.getChildren().add(thumb);
        }
        return pane;
    }

    /** Enregistre la facture en PDF à l'endroit choisi, puis l'ouvre. */
    static void saveInvoice(Node source, ServiceRequest request, RequestDetails details, String artisanName) {
        FileChooser chooser = new FileChooser();
        chooser.setTitle("Enregistrer la facture");
        chooser.setInitialFileName("facture-" + details.invoice().number() + ".pdf");
        chooser.getExtensionFilters().add(new FileChooser.ExtensionFilter("PDF", "*.pdf"));
        File file = chooser.showSaveDialog(Navigator.stage());
        if (file == null) {
            return;
        }
        try {
            InvoicePdf.write(file.toPath(), request, details, artisanName);
            Toast.success(source, "Facture enregistrée.");
            openFile(source, file.toPath());
        } catch (IOException e) {
            Toast.error(source, "Impossible d'enregistrer la facture ici.");
        }
    }
}
