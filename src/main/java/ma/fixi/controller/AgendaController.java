package ma.fixi.controller;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.temporal.TemporalAdjusters;
import java.util.List;
import javafx.fxml.FXML;
import javafx.geometry.Pos;
import javafx.scene.control.Button;
import javafx.scene.control.ComboBox;
import javafx.scene.control.DateCell;
import javafx.scene.control.DatePicker;
import javafx.scene.control.Label;
import javafx.scene.control.TextField;
import javafx.scene.layout.FlowPane;
import javafx.scene.layout.HBox;
import javafx.scene.layout.Priority;
import javafx.scene.layout.VBox;
import ma.fixi.model.Appointment;
import ma.fixi.model.RequestDetails;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.TimeOff;
import ma.fixi.service.Services;
import ma.fixi.util.Async;
import ma.fixi.util.Formats;
import ma.fixi.view.Navigator;
import ma.fixi.view.Page;
import ma.fixi.view.Route;
import ma.fixi.view.Session;
import ma.fixi.view.component.Dialogs;
import ma.fixi.view.component.Toast;
import ma.fixi.view.component.Ui;

/** Agenda de l'artisan : semaine, interventions à faire avancer et indisponibilités. */
public class AgendaController implements Page {

    @FXML private Label weekLabel;
    @FXML private HBox weekBox;
    @FXML private VBox jobsBox;
    @FXML private VBox timeOffBox;

    private String artisanId;
    private LocalDate monday;

    private record Data(List<Appointment> appointments, List<ServiceRequest> jobs, List<TimeOff> timeOff) {
    }

    @Override
    public void onShow(Route route, Object param) {
        artisanId = Session.user().getId();
        onToday();
    }

    @FXML
    private void onToday() {
        showWeek(LocalDate.now().with(TemporalAdjusters.previousOrSame(DayOfWeek.MONDAY)));
    }

    @FXML
    private void onPrevious() {
        showWeek(monday.minusWeeks(1));
    }

    @FXML
    private void onNext() {
        showWeek(monday.plusWeeks(1));
    }

    private void showWeek(LocalDate start) {
        monday = start;
        load();
    }

    private void load() {
        LocalDate from = monday;
        Async.run(() -> new Data(Services.agenda().findAppointments(artisanId, from, from.plusDays(6)),
                Services.agenda().findJobs(artisanId), Services.agenda().findTimeOff(artisanId)), d -> {
            if (from.equals(monday)) {
                renderWeek(d);
                renderJobs(d.jobs());
                renderTimeOff(d.timeOff());
            }
        }, e -> Toast.error(jobsBox, Async.userMessage(e)));
    }

    private void renderWeek(Data d) {
        weekLabel.setText("Du " + Formats.dayMonth(monday) + " au " + Formats.dayMonth(monday.plusDays(6)));
        weekBox.getChildren().clear();
        for (int i = 0; i < 7; i++) {
            LocalDate day = monday.plusDays(i);
            String name = Formats.capitalize(Formats.longDate(day)).substring(0, 3);
            VBox column = new VBox(8, Ui.label(name + " " + day.getDayOfMonth(), "semibold"));
            column.getStyleClass().add("day-column");
            if (day.equals(LocalDate.now())) {
                column.getStyleClass().add("today");
            }
            d.timeOff().stream().filter(t -> t.covers(day)).findFirst().ifPresent(t -> {
                Label off = Ui.label(t.reason() == null ? "Indisponible" : t.reason(), "text-small", "day-off");
                off.setWrapText(true);
                off.setMaxWidth(Double.MAX_VALUE);
                column.getChildren().add(off);
            });
            for (Appointment a : d.appointments()) {
                if (a.touches(day)) {
                    Label title = Ui.label(a.getTitle(), "semibold", "text-small");
                    title.setWrapText(true);
                    Label where = Ui.label(a.getCity().getNameFr(), "text-subtle");
                    String hours = hoursOn(a, day);
                    VBox event = new VBox(3, Ui.label(hours, "text-primary", "text-small"), title, where);
                    event.getStyleClass().add("day-event");
                    column.getChildren().add(event);
                }
            }
            HBox.setHgrow(column, Priority.ALWAYS);
            column.setPrefWidth(0);
            column.setMinWidth(0);
            column.setMaxWidth(Double.MAX_VALUE);
            weekBox.getChildren().add(column);
        }
    }

    private static String hoursOn(Appointment a, LocalDate day) {
        boolean first = day.equals(a.getStartsAt().toLocalDate());
        boolean last = day.equals(a.getEndsAt().toLocalDate());
        if (first && last) return Formats.time(a.getStartsAt()) + " – " + Formats.time(a.getEndsAt());
        if (first) return "Dès " + Formats.time(a.getStartsAt());
        return last ? "Jusqu'à " + Formats.time(a.getEndsAt()) : "Toute la journée";
    }

    private void renderJobs(List<ServiceRequest> jobs) {
        jobsBox.getChildren().setAll(Ui.label("Mes interventions", "section-title"));
        if (jobs.isEmpty()) {
            jobsBox.getChildren().add(Ui.emptyState("fth-tool", "Aucune intervention",
                    "Quand un client accepte votre devis, planifiez l'intervention ici.", null));
        }
        for (ServiceRequest r : jobs) {
            jobsBox.getChildren().add(jobRow(r));
        }
    }

    private VBox jobRow(ServiceRequest r) {
        Label title = Ui.label(r.getTitle(), "request-title");
        HBox top = new HBox(10, title, Ui.hSpacer(), Ui.statusBadge(r.getStatus()));
        top.setAlignment(Pos.CENTER_LEFT);
        Label facts = Ui.label(r.getClientName() + " · " + r.getCity().getNameFr() + " · "
                + Formats.mad(r.getAcceptedQuoteTotal()) + " · souhaité le " + Formats.date(r.getPreferredDate()),
                "text-muted", "text-small");
        FlowPane actions = new FlowPane(8, 8);
        switch (r.getStatus()) {
            case QUOTE_ACCEPTED -> {
                actions.getChildren().add(small("Planifier", "btn-primary", () -> schedule(r)));
                actions.getChildren().add(small("Avenant", "btn-secondary", () -> QuoteDialogs.amend(jobsBox, r, this::load)));
            }
            case SCHEDULED -> {
                actions.getChildren().add(small("Démarrer", "btn-primary", () -> QuoteDialogs.run(jobsBox,
                        () -> Services.agenda().startWork(artisanId, r.getId()), "Intervention démarrée.", this::load)));
                actions.getChildren().add(small("Déplacer", "btn-secondary", () -> schedule(r)));
                actions.getChildren().add(small("Avenant", "btn-secondary", () -> QuoteDialogs.amend(jobsBox, r, this::load)));
            }
            case IN_PROGRESS -> {
                actions.getChildren().add(small("Terminer", "btn-primary", () -> Dialogs.confirm(jobsBox,
                        "Déclarer les travaux terminés ?", "Le client devra confirmer la fin des travaux.", "Terminer", false,
                        () -> QuoteDialogs.run(jobsBox, () -> Services.agenda().finishWork(artisanId, r.getId()),
                                "Le client est prévenu.", this::load))));
                actions.getChildren().add(small("Avenant", "btn-secondary", () -> QuoteDialogs.amend(jobsBox, r, this::load)));
            }
            case VALIDATED, CLOSED -> actions.getChildren().add(small("Facture", "btn-primary", () -> invoice(r)));
            default -> { }
        }
        actions.getChildren().add(small("Détails", "btn-ghost", () -> details(r)));
        VBox row = new VBox(8, top, facts, actions);
        row.getStyleClass().add("request-row");
        row.setStyle("-fx-cursor: default;");
        return row;
    }

    private static Button small(String text, String style, Runnable action) {
        Button b = Ui.button(text, style, null);
        b.getStyleClass().add("btn-small");
        b.setOnAction(e -> action.run());
        return b;
    }

    private void invoice(ServiceRequest r) {
        Async.run(() -> Services.quotes().findDetails(r.getId()), d -> {
            if (d.invoice() != null) {
                Actions.saveInvoice(jobsBox, r, d, Session.user().getFullName());
                return;
            }
            Dialogs.confirm(jobsBox, "Émettre la facture ?", "Montant : " + Formats.mad(r.getAcceptedQuoteTotal())
                    + " TTC. Le client sera prévenu et pourra la télécharger.", "Émettre", false, () -> Async.run(() -> {
                        Services.quotes().issueInvoice(artisanId, r.getId());
                        return Services.quotes().findDetails(r.getId());
                    }, issued -> Actions.saveInvoice(jobsBox, r, issued, Session.user().getFullName()),
                    e -> Toast.error(jobsBox, Async.userMessage(e))));
        }, e -> Toast.error(jobsBox, Async.userMessage(e)));
    }

    private void details(ServiceRequest r) {
        Async.run(() -> Services.quotes().findDetails(r.getId()), d -> showDetails(r, d),
                e -> Toast.error(jobsBox, Async.userMessage(e)));
    }

    private void showDetails(ServiceRequest r, RequestDetails d) {
        Label description = new Label(r.getDescription());
        description.setWrapText(true);
        VBox content = new VBox(14, Ui.label(r.getReference() + " · " + r.getClientName() + " · " + r.getCity().getNameFr(),
                "text-muted"), description);
        if (d.appointment() != null) {
            content.getChildren().add(Ui.iconText("fth-calendar", Formats.capitalize(QuoteDialogs.slot(d.appointment()))));
        }
        if (d.acceptedQuote() != null) {
            content.getChildren().addAll(Ui.label("Devis accepté", "section-title"), QuoteDialogs.accepted(d, r));
        }
        if (!d.attachments().isEmpty()) {
            content.getChildren().addAll(Ui.label("Photos", "section-title"), Actions.attachments(jobsBox, d.attachments()));
        }
        Button contact = Ui.button("Contacter le client", "btn-secondary", "fth-message-square");
        Button close = Ui.button("Fermer", "btn-primary", null);
        Dialogs.Handle h = Dialogs.show(jobsBox, r.getTitle(), Dialogs.scroll(content, 460), List.of(contact, close), 560);
        close.setOnAction(e -> h.close());
        contact.setOnAction(e -> {
            h.close();
            Async.run(() -> Services.messages().openWithArtisan(r.getClientId(), artisanId),
                    c -> Navigator.goTo(Route.MESSAGES, c.getId()), err -> Toast.error(jobsBox, Async.userMessage(err)));
        });
    }

    // ---------- Planification ----------

    private void schedule(ServiceRequest r) {
        LocalDate wished = r.getPreferredDate() == null || !r.getPreferredDate().isAfter(LocalDate.now())
                ? LocalDate.now().plusDays(1) : r.getPreferredDate();
        DatePicker startDay = picker(wished);
        DatePicker endDay = picker(wished);
        ComboBox<LocalTime> startTime = hours(LocalTime.of(9, 0));
        ComboBox<LocalTime> endTime = hours(LocalTime.of(12, 0));
        startDay.valueProperty().addListener((o, a, b) -> {
            if (b != null && (endDay.getValue() == null || endDay.getValue().isBefore(b) || endDay.getValue().equals(a))) {
                endDay.setValue(b);
            }
        });
        Label error = Ui.label("", "field-error");
        error.setWrapText(true);
        HBox from = new HBox(10, startDay, startTime);
        HBox to = new HBox(10, endDay, endTime);
        Button cancel = Ui.button("Retour", "btn-secondary", null);
        Button save = Ui.button("Planifier", "btn-primary", "fth-calendar");
        Dialogs.Handle h = Dialogs.show(jobsBox, "Planifier « " + r.getTitle() + " »", new VBox(8,
                Ui.label("Date souhaitée par le client : " + Formats.date(r.getPreferredDate()), "text-muted"),
                Ui.label("Début", "form-label"), from, Ui.label("Fin", "form-label"), to, error), List.of(cancel, save));
        cancel.setOnAction(e -> h.close());
        save.setOnAction(e -> {
            if (startDay.getValue() == null || endDay.getValue() == null) {
                error.setText("Choisissez les dates de début et de fin.");
                return;
            }
            var start = startDay.getValue().atTime(startTime.getValue());
            var end = endDay.getValue().atTime(endTime.getValue());
            save.setDisable(true);
            Async.run(() -> Services.agenda().schedule(artisanId, r.getId(), start, end), () -> {
                h.close();
                Toast.success(jobsBox, "Intervention planifiée. Le client est prévenu.");
                showWeek(start.toLocalDate().with(TemporalAdjusters.previousOrSame(DayOfWeek.MONDAY)));
            }, ex -> {
                save.setDisable(false);
                error.setText(Async.userMessage(ex));
            });
        });
    }

    private static DatePicker picker(LocalDate value) {
        DatePicker p = new DatePicker(value);
        p.setPrefWidth(220);
        p.setDayCellFactory(dp -> new DateCell() {
            @Override
            public void updateItem(LocalDate item, boolean empty) {
                super.updateItem(item, empty);
                setDisable(empty || item.isBefore(LocalDate.now()));
            }
        });
        return p;
    }

    private static ComboBox<LocalTime> hours(LocalTime value) {
        ComboBox<LocalTime> c = new ComboBox<>();
        for (LocalTime t = LocalTime.of(7, 0); !t.isAfter(LocalTime.of(20, 0)); t = t.plusMinutes(30)) {
            c.getItems().add(t);
        }
        c.setValue(value);
        c.setPrefWidth(120);
        return c;
    }

    // ---------- Indisponibilités ----------

    private void renderTimeOff(List<TimeOff> list) {
        Button add = Ui.button("Ajouter", "btn-secondary", "fth-plus");
        add.getStyleClass().add("btn-small");
        add.setOnAction(e -> addTimeOff());
        HBox head = new HBox(Ui.label("Indisponibilités", "section-title"), Ui.hSpacer(), add);
        head.setAlignment(Pos.CENTER_LEFT);
        timeOffBox.getChildren().setAll(head);
        if (list.isEmpty()) {
            Label none = Ui.label("Ajoutez vos congés : les clients voient votre prochaine date disponible.", "text-muted");
            none.setWrapText(true);
            timeOffBox.getChildren().add(none);
        }
        for (TimeOff t : list) {
            String days = t.startsOn().equals(t.endsOn()) ? Formats.dayMonth(t.startsOn())
                    : Formats.dayMonth(t.startsOn()) + " – " + Formats.dayMonth(t.endsOn());
            VBox text = new VBox(2, Ui.label(days, "semibold"), Ui.label(t.reason() == null ? "Indisponible" : t.reason(), "text-subtle"));
            HBox.setHgrow(text, Priority.ALWAYS);
            Button remove = new Button(null, Ui.icon("fth-trash-2", 16));
            remove.getStyleClass().add("btn-icon");
            remove.setAccessibleText("Supprimer l'indisponibilité");
            remove.setOnAction(e -> QuoteDialogs.run(jobsBox, () -> Services.agenda().removeTimeOff(artisanId, t.id()),
                    "Indisponibilité supprimée.", this::load));
            HBox row = new HBox(10, text, remove);
            row.setAlignment(Pos.CENTER_LEFT);
            timeOffBox.getChildren().add(row);
        }
    }

    private void addTimeOff() {
        DatePicker from = picker(LocalDate.now().plusDays(1));
        DatePicker to = picker(LocalDate.now().plusDays(1));
        TextField reason = new TextField();
        reason.setPromptText("Ex. Congés (facultatif)");
        Label error = Ui.label("", "field-error");
        error.setWrapText(true);
        Button cancel = Ui.button("Retour", "btn-secondary", null);
        Button save = Ui.button("Ajouter", "btn-primary", null);
        Dialogs.Handle h = Dialogs.show(jobsBox, "Ajouter une indisponibilité", new VBox(8, Ui.label("Premier jour", "form-label"),
                from, Ui.label("Dernier jour", "form-label"), to, Ui.label("Motif", "form-label"), reason, error), List.of(cancel, save));
        cancel.setOnAction(e -> h.close());
        save.setOnAction(e -> {
            if (reason.getText() != null && reason.getText().length() > 100) {
                error.setText("Le motif dépasse 100 caractères.");
                return;
            }
            Async.run(() -> Services.agenda().addTimeOff(artisanId, from.getValue(), to.getValue(), reason.getText()), () -> {
                h.close();
                Toast.success(jobsBox, "Indisponibilité ajoutée.");
                load();
            }, ex -> error.setText(Async.userMessage(ex)));
        });
    }
}
