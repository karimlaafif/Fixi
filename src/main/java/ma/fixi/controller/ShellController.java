package ma.fixi.controller;

import java.util.EnumMap;
import java.util.List;
import java.util.Map;
import javafx.animation.Animation;
import javafx.animation.KeyFrame;
import javafx.animation.Timeline;
import javafx.fxml.FXML;
import javafx.geometry.Pos;
import javafx.scene.Parent;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.control.MenuButton;
import javafx.scene.control.TextField;
import javafx.scene.control.Tooltip;
import javafx.scene.layout.HBox;
import javafx.scene.layout.StackPane;
import javafx.scene.layout.VBox;
import javafx.util.Duration;
import ma.fixi.model.Notification;
import ma.fixi.model.Role;
import ma.fixi.model.User;
import ma.fixi.service.Services;
import ma.fixi.util.Async;
import ma.fixi.util.Formats;
import ma.fixi.view.Navigator;
import ma.fixi.view.Route;
import ma.fixi.view.Session;
import ma.fixi.view.component.Dialogs;
import ma.fixi.view.component.Toast;
import ma.fixi.view.component.Ui;

/** Coque de l'espace connecté : construit le menu selon le rôle et affiche la page demandée. */
public class ShellController {

    @FXML private VBox navBox;
    @FXML private Label roleLabel;
    @FXML private Label titleLabel;
    @FXML private Label subtitleLabel;
    @FXML private StackPane searchBox;
    @FXML private TextField globalSearch;
    @FXML private StackPane bellBox;
    @FXML private Button bellButton;
    @FXML private Label bellCount;
    @FXML private MenuButton userMenu;
    @FXML private StackPane content;

    private final Map<Route, Button> navButtons = new EnumMap<>(Route.class);
    private Role role;
    private String userId;

    @FXML
    private void initialize() {
        User user = Session.user();
        role = user.getPrimaryRole();
        roleLabel.setText(switch (role) {
            case ARTISAN -> "ESPACE ARTISAN";
            case ADMINISTRATOR, SUPPORT -> "ADMINISTRATION";
            case OPERATOR -> "ESPACE OPÉRATEUR";
            case CLIENT -> "ESPACE CLIENT";
        });

        for (Route route : Route.menuFor(role)) {
            Button b = new Button(route.getMenuLabel(), Ui.icon(route.getIcon(), 19));
            b.getStyleClass().add("nav-item");
            b.setMaxWidth(Double.MAX_VALUE);
            b.setOnAction(e -> Navigator.goTo(route));
            navButtons.put(route, b);
            navBox.getChildren().add(b);
        }

        refreshUserMenu();
        if (role == Role.CLIENT || role == Role.ARTISAN) {
            bellBox.setVisible(true);
            bellBox.setManaged(true);
            bellButton.setTooltip(new Tooltip("Notifications"));
            userId = user.getId();
            Timeline refresh = new Timeline(new KeyFrame(Duration.seconds(30), e -> refreshBell()));
            refresh.setCycleCount(Animation.INDEFINITE);
            // S'arrête à la déconnexion, quand la coque quitte la fenêtre.
            bellBox.sceneProperty().addListener((o, old, now) -> {
                if (now == null) {
                    refresh.stop();
                } else {
                    refresh.play();
                }
            });
        }
    }

    /** Met à jour la pastille de la cloche. Une panne réseau est ignorée : la prochaine lecture corrigera. */
    private void refreshBell() {
        if (userId == null) {
            return;
        }
        Async.run(() -> Services.notifications().countUnread(userId), count -> {
            bellCount.setVisible(count > 0);
            bellCount.setText(count > 9 ? "9+" : String.valueOf(count));
        }, e -> { });
    }

    @FXML
    private void onNotifications() {
        Async.run(() -> Services.notifications().findRecent(userId), list -> {
            VBox rows = new VBox(10);
            for (Notification n : list) {
                Label body = Ui.label(n.body(), "text-muted");
                body.setWrapText(true);
                HBox title = new HBox(10, Ui.label(n.title(), "semibold"), Ui.hSpacer(),
                        Ui.label(Formats.conversationTime(n.createdAt()), "text-subtle"));
                VBox row = new VBox(4, title, body);
                row.getStyleClass().add(n.read() ? "notification-row" : "notification-row-unread");
                rows.getChildren().add(row);
            }
            Button close = Ui.button("Fermer", "btn-secondary", null);
            Dialogs.Handle h = Dialogs.show(bellButton, "Notifications", list.isEmpty()
                    ? Ui.emptyState("fth-bell", "Aucune notification", "Les nouveautés de vos demandes apparaîtront ici.", null)
                    : Dialogs.scroll(rows, 420), List.of(close), 520);
            close.setOnAction(e -> h.close());
            Async.run(() -> Services.notifications().markAllRead(userId), this::refreshBell, e -> { });
        }, e -> Toast.error(bellButton, Async.userMessage(e)));
    }

    /** Met à jour l'avatar et le nom affichés en haut à droite (après modification du profil). */
    public void refreshUserMenu() {
        User user = Session.user();
        Label name = Ui.label(user.getFullName(), "semibold");
        Label sub = Ui.label(role.getLabel(), "text-subtle");
        VBox text = new VBox(0, name, sub);
        HBox graphic = new HBox(10, Ui.avatar(user.getFullName(), 38, false), text);
        graphic.setAlignment(Pos.CENTER_LEFT);
        userMenu.setGraphic(graphic);
    }

    /** Appelé par {@link Navigator} pour afficher une page. */
    public void showPage(Route route, Parent page) {
        setHeader(route.getTitle(), route.getSubtitle());
        boolean showSearch = role == Role.CLIENT && route != Route.SEARCH;
        searchBox.setVisible(showSearch);
        searchBox.setManaged(showSearch);
        globalSearch.clear();
        navButtons.forEach((r, b) -> b.getStyleClass().remove("active"));
        Button active = navButtons.get(route.menuEntry());
        if (active != null) {
            active.getStyleClass().add("active");
        }
        content.getChildren().setAll(page);
        refreshBell();
    }

    /** Les pages peuvent remplacer le titre par défaut (par exemple « Bonjour, Sarah ! »). */
    public void setHeader(String title, String subtitle) {
        titleLabel.setText(title);
        boolean hasSubtitle = subtitle != null && !subtitle.isBlank();
        subtitleLabel.setText(hasSubtitle ? subtitle : "");
        subtitleLabel.setVisible(hasSubtitle);
        subtitleLabel.setManaged(hasSubtitle);
    }

    @FXML
    private void onGlobalSearch() {
        String query = globalSearch.getText();
        Navigator.goTo(Route.SEARCH, query == null || query.isBlank() ? null : query.trim());
    }

    @FXML
    private void onProfile() {
        Navigator.goTo(Route.PROFILE);
    }

    @FXML
    private void onLogout() {
        Navigator.showLogin();
    }
}
