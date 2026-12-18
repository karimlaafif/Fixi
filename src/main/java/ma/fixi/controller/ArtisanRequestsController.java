package ma.fixi.controller;

import java.util.List;
import javafx.fxml.FXML;
import javafx.geometry.Pos;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.layout.HBox;
import javafx.scene.layout.Priority;
import javafx.scene.layout.VBox;
import ma.fixi.model.Quote;
import ma.fixi.model.ServiceRequest;
import ma.fixi.service.Services;
import ma.fixi.util.Async;
import ma.fixi.util.Formats;
import ma.fixi.view.Page;
import ma.fixi.view.Route;
import ma.fixi.view.Session;
import ma.fixi.view.component.Images;
import ma.fixi.view.component.Toast;
import ma.fixi.view.component.Ui;

/** Liste complète des demandes reçues par l'artisan. */
public class ArtisanRequestsController implements Page {

    @FXML private VBox listBox;
    @FXML private VBox quotesBox;

    @Override
    public void onShow(Route route, Object param) {
        load();
    }

    private void load() {
        String artisanId = Session.user().getId();
        Async.run(() -> Services.requests().findIncomingForArtisan(artisanId), this::show,
                e -> Toast.error(listBox, Async.userMessage(e)));
        Async.run(() -> Services.quotes().findOpenByArtisan(artisanId), this::showQuotes,
                e -> Toast.error(listBox, Async.userMessage(e)));
    }

    private void show(List<ServiceRequest> list) {
        listBox.getChildren().clear();
        if (list.isEmpty()) {
            listBox.getChildren().add(Ui.emptyState("fth-inbox", "Aucune demande en attente",
                    "Les nouvelles demandes de clients de vos zones et de votre métier apparaîtront ici.", null));
            return;
        }
        listBox.getChildren().add(Ui.label(list.size() + (list.size() > 1 ? " demandes en attente de réponse"
                : " demande en attente de réponse"), "section-title"));
        for (ServiceRequest r : list) {
            listBox.getChildren().add(IncomingRequests.row(r, listBox, this::load));
        }
    }

    private void showQuotes(List<Quote> quotes) {
        quotesBox.setVisible(!quotes.isEmpty());
        quotesBox.setManaged(!quotes.isEmpty());
        quotesBox.getChildren().setAll(Ui.label("Devis envoyés", "section-title"));
        for (Quote q : quotes) {
            ServiceRequest r = q.request();
            VBox text = new VBox(5, Ui.label(r.getTitle(), "request-title"), Ui.label(r.getClientName() + " · "
                    + r.getCity().getNameFr() + " · version " + q.current().number() + " du "
                    + Formats.date(q.current().createdAt()), "text-small", "text-muted"));
            HBox.setHgrow(text, Priority.ALWAYS);
            Button edit = Ui.button("Modifier", "btn-secondary", "fth-edit-2");
            edit.getStyleClass().add("btn-small");
            edit.setOnAction(e -> QuoteDialogs.edit(listBox, r, q, this::load));
            Label amount = Ui.label(Formats.mad(q.current().total()), "h3");
            amount.setMinWidth(Label.USE_PREF_SIZE);
            HBox row = new HBox(14, Images.trade(r.getTrade(), 44), text, amount, Ui.badge(q.status().getLabel(),
                    q.status() == Quote.Status.REFUSED ? "badge-danger" : "badge-info"), edit);
            row.setAlignment(Pos.CENTER_LEFT);
            row.getStyleClass().add("request-row");
            row.setStyle("-fx-cursor: default;");
            quotesBox.getChildren().add(row);
        }
    }
}
