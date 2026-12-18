package ma.fixi.service.jdbc;

import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import java.util.Properties;
import ma.fixi.util.DBConnection;
import org.junit.jupiter.api.extension.BeforeAllCallback;
import org.junit.jupiter.api.extension.ExtensionContext;

/**
 * Recrée une base {@code fixi_test} à partir des scripts SQL, une fois par lancement des tests.
 * Les tests n'écrivent donc jamais dans la base de travail {@code fixi}.
 */
public class TestDatabase implements BeforeAllCallback {

    private static final String NAME = "fixi_test";
    private static boolean ready;

    @Override
    public synchronized void beforeAll(ExtensionContext context) throws Exception {
        if (ready) {
            return;
        }
        Properties config = new Properties();
        java.nio.file.Path local = java.nio.file.Path.of("config.properties");
        try (var in = java.nio.file.Files.exists(local) ? java.nio.file.Files.newInputStream(local)
                : TestDatabase.class.getResourceAsStream("/config.example.properties")) {
            config.load(in);
        }
        String url = DBConnection.url();
        String testUrl = url.replaceFirst("(//[^/]+/)[^?]*", "$1" + NAME);
        String server = url.replaceFirst("(//[^/]+/)[^?]*", "$1");
        server += (server.contains("?") ? "&" : "?") + "allowMultiQueries=true";
        try (Connection c = DriverManager.getConnection(server, config.getProperty("db.user"), config.getProperty("db.password"));
             Statement st = c.createStatement()) {
            st.execute("DROP DATABASE IF EXISTS " + NAME);
            for (String script : new String[] {"schema", "seed", "seed_iteration2", "seed_iteration3"}) {
                String sql;
                try (var in = TestDatabase.class.getResourceAsStream("/db/" + script + ".sql")) {
                    sql = new String(in.readAllBytes(), StandardCharsets.UTF_8);
                }
                st.execute(sql.replace("EXISTS fixi ", "EXISTS " + NAME + " ").replace("USE fixi;", "USE " + NAME + ";"));
                while (st.getMoreResults() || st.getUpdateCount() != -1) {
                    // Parcourt tous les résultats pour faire remonter une éventuelle erreur SQL.
                }
            }
        }
        System.setProperty("fixi.db.url", testUrl);
        System.setProperty("fixi.files", "target/test-files");
        ready = true;
    }
}
