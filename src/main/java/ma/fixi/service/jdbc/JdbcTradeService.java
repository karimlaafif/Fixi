package ma.fixi.service.jdbc;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import ma.fixi.model.Trade;
import ma.fixi.service.ServiceException;
import ma.fixi.service.TradeService;
import ma.fixi.util.DBConnection;

/** Métiers stockés dans la table MySQL {@code trade}. */
public class JdbcTradeService implements TradeService {

    private static final String SELECT = "SELECT id, name_fr, name_ar, is_active FROM trade ";

    @Override
    public List<Trade> findAll() {
        return query(SELECT + "ORDER BY name_fr");
    }

    @Override
    public List<Trade> findActive() {
        return query(SELECT + "WHERE is_active = TRUE ORDER BY name_fr");
    }

    @Override
    public Trade create(Trade trade) {
        if (trade == null || trade.getNameFr() == null || trade.getNameFr().isBlank()) {
            throw new ServiceException("Le nom du métier est obligatoire.");
        }
        String nameFr = trade.getNameFr().trim();
        String nameAr = trade.getNameAr() == null ? "" : trade.getNameAr().trim();
        String id = (trade.getId() == null || trade.getId().isBlank()) ? UUID.randomUUID().toString() : trade.getId();

        ensureUniqueName(nameFr, null);

        String sql = "INSERT INTO trade (id, name_fr, name_ar, is_active) VALUES (?, ?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, id);
            ps.setString(2, nameFr);
            ps.setString(3, nameAr);
            ps.setBoolean(4, trade.isActive());
            ps.executeUpdate();
            return new Trade(id, nameFr, nameAr, trade.isActive());
        } catch (SQLIntegrityConstraintViolationException e) {
            throw new ServiceException("Un métier porte déjà ce nom.", e);
        } catch (SQLException e) {
            throw new ServiceException("Impossible d'enregistrer le métier.", e);
        }
    }

    @Override
    public Trade update(Trade trade) {
        if (trade == null || trade.getId() == null || trade.getId().isBlank()) {
            throw new ServiceException("Identifiant du métier manquant.");
        }
        if (trade.getNameFr() == null || trade.getNameFr().isBlank()) {
            throw new ServiceException("Le nom du métier est obligatoire.");
        }
        String nameFr = trade.getNameFr().trim();
        String nameAr = trade.getNameAr() == null ? "" : trade.getNameAr().trim();

        ensureUniqueName(nameFr, trade.getId());

        String sql = "UPDATE trade SET name_fr = ?, name_ar = ?, is_active = ? WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, nameFr);
            ps.setString(2, nameAr);
            ps.setBoolean(3, trade.isActive());
            ps.setString(4, trade.getId());
            if (ps.executeUpdate() == 0) {
                throw new ServiceException("Ce métier n'existe plus. Actualisez la liste.");
            }
            return new Trade(trade.getId(), nameFr, nameAr, trade.isActive());
        } catch (SQLIntegrityConstraintViolationException e) {
            throw new ServiceException("Un métier porte déjà ce nom.", e);
        } catch (SQLException e) {
            throw new ServiceException("Impossible de modifier le métier.", e);
        }
    }

    @Override
    public void delete(String tradeId) {
        if (tradeId == null || tradeId.isBlank()) {
            throw new ServiceException("Identifiant du métier manquant.");
        }
        try (Connection c = DBConnection.getConnection()) {
            if (isTradeInUse(c, tradeId)) {
                throw new ServiceException("Ce métier est utilisé par des artisans ou des demandes. Désactivez-le plutôt.");
            }
            try (PreparedStatement ps = c.prepareStatement("DELETE FROM trade WHERE id = ?")) {
                ps.setString(1, tradeId);
                ps.executeUpdate();
            }
        } catch (SQLIntegrityConstraintViolationException e) {
            throw new ServiceException("Ce métier est utilisé par des artisans ou des demandes. Désactivez-le plutôt.", e);
        } catch (SQLException e) {
            throw new ServiceException("Impossible de supprimer le métier.", e);
        }
    }

    private boolean isTradeInUse(Connection c, String tradeId) throws SQLException {
        String sql = "SELECT EXISTS(SELECT 1 FROM artisan_trade WHERE trade_id = ?) "
                + "OR EXISTS(SELECT 1 FROM service_request WHERE trade_id = ?)";
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, tradeId);
            ps.setString(2, tradeId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getBoolean(1);
            }
        }
    }

    private void ensureUniqueName(String nameFr, String excludeId) {
        String sql = "SELECT 1 FROM trade WHERE LOWER(name_fr) = LOWER(?)"
                + (excludeId != null ? " AND id <> ?" : "") + " LIMIT 1";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, nameFr);
            if (excludeId != null) {
                ps.setString(2, excludeId);
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    throw new ServiceException("Un métier porte déjà ce nom.");
                }
            }
        } catch (SQLException e) {
            throw new ServiceException("Impossible de vérifier le nom du métier.", e);
        }
    }

    private List<Trade> query(String sql) {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            List<Trade> list = new ArrayList<>();
            while (rs.next()) {
                list.add(new Trade(rs.getString("id"), rs.getString("name_fr"),
                        rs.getString("name_ar"), rs.getBoolean("is_active")));
            }
            return list;
        } catch (SQLException e) {
            throw new ServiceException("Impossible de charger les métiers. Vérifiez la connexion à la base.", e);
        }
    }
}
