package ma.fixi.controller;

import java.io.IOException;
import java.nio.file.Path;
import java.util.List;
import javafx.geometry.Insets;
import javafx.geometry.Pos;
import javafx.scene.control.Label;
import javafx.scene.layout.HBox;
import javafx.scene.layout.Region;
import javafx.scene.layout.VBox;
import ma.fixi.model.Invoice;
import ma.fixi.model.RequestDetails;
import ma.fixi.model.ServiceRequest;
import ma.fixi.util.Formats;
import ma.fixi.view.component.Images;
import ma.fixi.view.component.Ui;
import ma.fixi.view.operator.OpsExporter;

/** Facture d'une intervention, sur une page A4. */
final class InvoicePdf {

    private InvoicePdf() {
    }

    static void write(Path file, ServiceRequest r, RequestDetails d, String artisanName) throws IOException {
        Invoice invoice = d.invoice();
        HBox top = new HBox(12, Images.logo(40), Ui.label("Fixi", "report-brand"), Ui.hSpacer(),
                Ui.label("Émise le " + Formats.date(invoice.issuedAt()), "text-muted"));
        top.setAlignment(Pos.CENTER_LEFT);
        Region rule = new Region();
        rule.getStyleClass().add("divider");
        HBox parties = new HBox(40, party("Artisan", artisanName), party("Client", r.getClientName()),
                party("Intervention", r.getReference() + ", " + r.getCity().getNameFr()));
        Label object = Ui.label(r.getTitle(), "h3");
        object.setWrapText(true);
        VBox lines = new VBox(QuoteDialogs.accepted(d, r));
        lines.getStyleClass().add("report-section");
        Label total = Ui.label("Total à payer : " + Formats.mad(invoice.total()) + " TTC", "h2");
        HBox totalRow = new HBox(Ui.hSpacer(), total);
        VBox page = new VBox(22, top, rule, Ui.label("Facture " + invoice.number(), "report-title"), parties, object, lines,
                totalRow, Ui.vSpacer(), Ui.label("Document généré par Fixi. Montants en dirhams, toutes taxes comprises.", "text-subtle"));
        page.getStyleClass().add("report-page");
        page.setPadding(new Insets(48));
        OpsExporter.savePdf(file, "Facture " + invoice.number(), List.of(page));
    }

    private static VBox party(String title, String name) {
        return new VBox(4, Ui.label(title, "overline"), Ui.label(name, "semibold"));
    }
}
