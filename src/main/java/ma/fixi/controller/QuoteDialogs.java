package ma.fixi.controller;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import javafx.geometry.Pos;
import javafx.scene.Node;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.control.ScrollPane;
import javafx.scene.control.TextArea;
import javafx.scene.control.TextField;
import javafx.scene.layout.GridPane;
import javafx.scene.layout.HBox;
import javafx.scene.layout.Priority;
import javafx.scene.layout.VBox;
import ma.fixi.dto.QuoteForm;
import ma.fixi.model.Amendment;
import ma.fixi.model.Appointment;
import ma.fixi.model.Quote;
import ma.fixi.model.QuoteLine;
import ma.fixi.model.QuoteVersion;
import ma.fixi.model.RequestDetails;
import ma.fixi.model.ServiceRequest;
import ma.fixi.service.ServiceException;
import ma.fixi.service.Services;
import ma.fixi.util.Async;
import ma.fixi.util.Formats;
import ma.fixi.util.Validators;
import ma.fixi.view.Session;
import ma.fixi.view.component.Dialogs;
import ma.fixi.view.component.Toast;
import ma.fixi.view.component.Ui;

/** Fenêtres des devis : saisie par l'artisan, comparaison par le client, avenant. */
final class QuoteDialogs {

    private QuoteDialogs() {
    }

    /** Une ligne de saisie du devis. */
    private static final class LineRow {
        final TextField label = field("Ex. Remplacement du siphon", 280);
        final TextField quantity = field("1", 70);
        final TextField price = field("0", 110);
        final Label total = Ui.label("", "semibold");
        final Button remove = new Button(null, Ui.icon("fth-trash-2", 16));
        final HBox node = new HBox(10, label, quantity, price, total, remove);

        LineRow(QuoteLine line, Runnable onChange) {
            HBox.setHgrow(label, Priority.ALWAYS);
            total.setMinWidth(100);
            total.setAlignment(Pos.CENTER_RIGHT);
            remove.getStyleClass().add("btn-icon");
            remove.setAccessibleText("Supprimer la ligne");
            node.setAlignment(Pos.CENTER_LEFT);
            quantity.setText(line == null ? "1" : plain(line.quantity()));
            if (line != null) {
                label.setText(line.label());
                price.setText(plain(line.unitPrice()));
            }
            quantity.textProperty().addListener((o, a, b) -> onChange.run());
            price.textProperty().addListener((o, a, b) -> onChange.run());
        }

        private static TextField field(String prompt, double width) {
            TextField f = new TextField();
            f.setPromptText(prompt);
            f.setPrefWidth(width);
            return f;
        }

        QuoteLine read() {
            return new QuoteLine(label.getText() == null ? "" : label.getText().trim(),
                    Validators.parseAmount(quantity.getText()), Validators.parseAmount(price.getText()));
        }

        /** Total de la ligne, ou 0 tant que la saisie est incomplète. */
        BigDecimal amount() {
            QuoteLine l = read();
            return l.quantity() == null || l.unitPrice() == null ? BigDecimal.ZERO : l.total();
        }
    }

    /** Création d'un devis, ou nouvelle version de {@code existing}. */
    static void edit(Node anchor, ServiceRequest r, Quote existing, Runnable onSent) {
        QuoteVersion current = existing == null ? null : existing.current();
        List<LineRow> rows = new ArrayList<>();
        VBox lines = new VBox(8);
        Label total = Ui.label("", "h2");
        Runnable refresh = () -> {
            BigDecimal sum = BigDecimal.ZERO;
            for (LineRow row : rows) {
                row.total.setText(Formats.mad(row.amount()));
                row.remove.setDisable(rows.size() == 1);
                sum = sum.add(row.amount());
            }
            total.setText(Formats.mad(sum));
        };
        java.util.function.Consumer<QuoteLine> add = line -> {
            LineRow row = new LineRow(line, refresh);
            row.remove.setOnAction(e -> {
                rows.remove(row);
                lines.getChildren().remove(row.node);
                refresh.run();
            });
            rows.add(row);
            lines.getChildren().add(row.node);
            refresh.run();
        };
        if (current == null) {
            add.accept(null);
        } else {
            current.lines().forEach(add);
        }
        Button addLine = Ui.button("Ajouter une ligne", "btn-ghost", "fth-plus");
        addLine.setOnAction(e -> add.accept(null));

        TextField duration = new TextField(current == null ? "1" : String.valueOf(current.durationDays()));
        duration.setMaxWidth(90);
        TextArea note = new TextArea(current == null ? "" : current.note());
        note.setPromptText("Garantie, conditions, matériel inclus… (facultatif)");
        note.setWrapText(true);
        note.setPrefRowCount(2);
        Label error = Ui.label("", "field-error");
        error.setWrapText(true);

        HBox header = new HBox(10, column("Description", 0), column("Quantité", 70), column("Prix unitaire", 110),
                column("Total", 100), column("", 34));
        HBox.setHgrow(header.getChildren().get(0), Priority.ALWAYS);
        ((Label) header.getChildren().get(0)).setMaxWidth(Double.MAX_VALUE);
        HBox sum = new HBox(12, addLine, Ui.hSpacer(), Ui.label("Total TTC", "text-muted"), total);
        sum.setAlignment(Pos.CENTER_LEFT);
        String budget = r.getBudget() == null ? "budget non précisé" : "budget du client : " + Formats.mad(r.getBudget());
        VBox content = new VBox(12, Ui.label(r.getTitle() + " · " + budget, "text-muted"), header, lines, sum,
                Ui.label("Durée des travaux (jours)", "form-label"), duration, Ui.label("Note au client", "form-label"), note);

        Button cancel = Ui.button("Retour", "btn-secondary", null);
        Button send = Ui.button(current == null ? "Envoyer le devis" : "Envoyer la version " + (current.number() + 1),
                "btn-primary", "fth-send");
        Dialogs.Handle h = Dialogs.show(anchor, current == null ? "Proposer un devis" : "Modifier le devis",
                new VBox(10, Dialogs.scroll(content, 470), error), List.of(cancel, send), 760);
        cancel.setOnAction(e -> h.close());
        send.setOnAction(e -> {
            QuoteForm form;
            try {
                int days = duration.getText().trim().matches("\\d{1,3}") ? Integer.parseInt(duration.getText().trim()) : 0;
                form = new QuoteForm(rows.stream().map(LineRow::read).toList(), days, note.getText());
                form.validate();
            } catch (ServiceException ex) {
                error.setText(ex.getMessage());
                return;
            }
            String artisanId = Session.user().getId();
            send.setDisable(true);
            Async.run(() -> Services.quotes().send(artisanId, r.getId(), form), () -> {
                h.close();
                Toast.success(anchor, "Devis envoyé à " + r.getClientName() + ".");
                onSent.run();
            }, ex -> {
                send.setDisable(false);
                error.setText(Async.userMessage(ex));
            });
        });
    }

    private static Label column(String text, double width) {
        Label l = Ui.label(text, "overline");
        if (width > 0) {
            l.setPrefWidth(width);
            l.setMinWidth(width);
        }
        return l;
    }

    private static String plain(BigDecimal v) {
        return v.stripTrailingZeros().toPlainString().replace('.', ',');
    }

    /** Comparaison côte à côte, du moins cher au plus cher. */
    static void compare(Node anchor, List<Quote> quotes, Runnable onDecided) {
        HBox columns = new HBox(16);
        Dialogs.Handle[] h = new Dialogs.Handle[1];
        long open = quotes.stream().filter(q -> q.status() == Quote.Status.SENT).count();
        boolean cheapest = true;
        for (Quote q : quotes) {
            boolean best = cheapest && open > 1 && q.status() == Quote.Status.SENT;
            cheapest &= !best;
            columns.getChildren().add(card(anchor, q, best, h, onDecided));
        }
        ScrollPane pane = new ScrollPane(columns);
        pane.setFitToHeight(true);
        pane.setVbarPolicy(ScrollPane.ScrollBarPolicy.AS_NEEDED);
        pane.setMaxHeight(500);
        Button close = Ui.button("Fermer", "btn-secondary", null);
        h[0] = Dialogs.show(anchor, "Comparer les devis", pane, List.of(close), Math.max(480, Math.min(1010, 56 + quotes.size() * 318)));
        close.setOnAction(e -> h[0].close());
    }

    private static VBox card(Node anchor, Quote q, boolean best, Dialogs.Handle[] dialog, Runnable onDecided) {
        QuoteVersion v = q.current();
        var a = q.artisan();
        VBox who = new VBox(3, Ui.label(a.getDisplayName(), "h3"), Ui.rating(a.getAverageRating(), a.getReviewCount()));
        HBox head = new HBox(12, Ui.avatar(a.getDisplayName(), 46, a.isVerified()), who);
        head.setAlignment(Pos.CENTER_LEFT);
        HBox price = new HBox(10, Ui.label(Formats.mad(v.total()), "amount-large"));
        price.setAlignment(Pos.CENTER_LEFT);
        if (best) {
            price.getChildren().add(Ui.badge("Le moins cher", "badge-success"));
        } else if (q.status() == Quote.Status.REFUSED) {
            price.getChildren().add(Ui.badge("Refusé", "badge-danger"));
        }
        VBox card = new VBox(14, head, price,
                Ui.iconText("fth-clock", days(v.durationDays())),
                Ui.iconText("fth-briefcase", Formats.years(a.getYearsOfExperience())), lines(v));
        if (v.note() != null && !v.note().isBlank()) {
            Label note = Ui.label(v.note(), "text-muted");
            note.setWrapText(true);
            card.getChildren().add(note);
        }
        Label version = Ui.label((v.number() > 1 ? "Version " + v.number() + ", mise à jour" : "Reçu") + " le "
                + Formats.date(v.createdAt()), "text-subtle");
        card.getChildren().addAll(Ui.vSpacer(), version);
        if (q.status() == Quote.Status.SENT) {
            Button refuse = Ui.button("Refuser", "btn-secondary", null);
            Button accept = Ui.button("Accepter", "btn-primary", "fth-check");
            accept.setMaxWidth(Double.MAX_VALUE);
            HBox.setHgrow(accept, Priority.ALWAYS);
            String clientId = Session.user().getId();
            accept.setOnAction(e -> {
                dialog[0].close();
                Dialogs.confirm(anchor, "Accepter le devis de " + a.getDisplayName() + " ?", "Montant convenu : "
                                + Formats.mad(v.total()) + ". Les autres devis seront refusés.", "Accepter", false,
                        () -> run(anchor, () -> Services.quotes().accept(clientId, q.id()), "Devis accepté.", onDecided));
            });
            refuse.setOnAction(e -> {
                dialog[0].close();
                Dialogs.confirm(anchor, "Refuser ce devis ?", a.getDisplayName()
                                + " sera prévenu et pourra vous envoyer une nouvelle version.", "Refuser", true,
                        () -> run(anchor, () -> Services.quotes().refuse(clientId, q.id()), "Devis refusé.", onDecided));
            });
            card.getChildren().add(new HBox(10, refuse, accept));
        }
        card.getStyleClass().add("quote-card");
        if (best) {
            card.getStyleClass().add("best");
        }
        card.setMinWidth(302);
        card.setPrefWidth(302);
        return card;
    }

    static void run(Node anchor, Async.ThrowingRunnable action, String success, Runnable then) {
        Async.run(action, () -> {
            Toast.success(anchor, success);
            then.run();
        }, e -> Toast.error(anchor, Async.userMessage(e)));
    }

    private static GridPane lines(QuoteVersion v) {
        GridPane grid = new GridPane();
        grid.setHgap(14);
        grid.setVgap(8);
        for (QuoteLine l : v.lines()) {
            addLine(grid, l.label() + (l.quantity().compareTo(BigDecimal.ONE) == 0 ? "" : " × " + plain(l.quantity())),
                    Formats.mad(l.total()), false);
        }
        return grid;
    }

    private static void addLine(GridPane grid, String label, String amount, boolean strong) {
        Label text = Ui.label(label, strong ? "semibold" : "text-muted");
        text.setWrapText(true);
        GridPane.setHgrow(text, Priority.ALWAYS);
        text.setMaxWidth(Double.MAX_VALUE);
        Label value = Ui.label(amount, "semibold");
        value.setMinWidth(Label.USE_PREF_SIZE);
        GridPane.setHalignment(value, javafx.geometry.HPos.RIGHT);
        grid.addRow(grid.getRowCount(), text, value);
    }

    /** Devis accepté et avenants, jusqu'au montant convenu. */
    static Node accepted(RequestDetails d, ServiceRequest r) {
        GridPane grid = lines(d.acceptedQuote().current());
        for (Amendment a : d.amendments()) {
            String state = a.status() == Amendment.Status.ACCEPTED ? "" : " (" + a.status().getLabel().toLowerCase() + ")";
            addLine(grid, "Avenant : " + a.label() + state, signed(a.amount()), false);
        }
        addLine(grid, "Montant convenu TTC", Formats.mad(r.getAcceptedQuoteTotal()), true);
        return grid;
    }

    static String signed(BigDecimal amount) {
        return (amount.signum() > 0 ? "+" : "") + Formats.mad(amount);
    }

    static String days(int days) {
        return days + (days > 1 ? " jours" : " jour") + " de travaux";
    }

    /** « lundi 5 janvier de 09:00 à 12:00 ». */
    static String slot(Appointment a) {
        String start = Formats.longDate(a.getStartsAt().toLocalDate());
        return a.getStartsAt().toLocalDate().equals(a.getEndsAt().toLocalDate())
                ? start + " de " + Formats.time(a.getStartsAt()) + " à " + Formats.time(a.getEndsAt())
                : start + " à " + Formats.time(a.getStartsAt()) + " au " + Formats.longDate(a.getEndsAt().toLocalDate())
                + " à " + Formats.time(a.getEndsAt());
    }

    /** L'artisan propose un avenant au devis accepté. */
    static void amend(Node anchor, ServiceRequest r, Runnable onSent) {
        TextField label = new TextField();
        label.setPromptText("Ex. Remplacement d'un tuyau supplémentaire");
        TextField amount = new TextField();
        amount.setPromptText("Ex. 250, ou -100 pour une remise");
        Label error = Ui.label("", "field-error");
        error.setWrapText(true);
        Label hint = Ui.label("Montant actuel : " + Formats.mad(r.getAcceptedQuoteTotal())
                + ". Le client doit accepter l'avenant.", "text-muted");
        hint.setWrapText(true);
        Button cancel = Ui.button("Retour", "btn-secondary", null);
        Button send = Ui.button("Envoyer l'avenant", "btn-primary", "fth-send");
        Dialogs.Handle h = Dialogs.show(anchor, "Proposer un avenant", new VBox(8, hint,
                Ui.label("Modification", "form-label"), label, Ui.label("Montant à ajouter (MAD TTC)", "form-label"), amount,
                error), List.of(cancel, send));
        cancel.setOnAction(e -> h.close());
        send.setOnAction(e -> {
            BigDecimal value = Validators.parseAmount(amount.getText());
            if (value == null) {
                error.setText("Saisissez un montant en chiffres, par exemple 250.");
                return;
            }
            String artisanId = Session.user().getId();
            send.setDisable(true);
            Async.run(() -> Services.quotes().proposeAmendment(artisanId, r.getId(), label.getText(), value), () -> {
                h.close();
                Toast.success(anchor, "Avenant envoyé.");
                onSent.run();
            }, ex -> {
                send.setDisable(false);
                error.setText(Async.userMessage(ex));
            });
        });
    }
}
