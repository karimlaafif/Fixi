package ma.fixi.service.jdbc;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.UUID;
import ma.fixi.model.Conversation;
import ma.fixi.model.Message;
import ma.fixi.service.MessageService;
import ma.fixi.service.ServiceException;
import ma.fixi.util.DBConnection;

/** Messagerie privée client ↔ artisan persistée dans MySQL. */
public class JdbcMessageService implements MessageService {

    @Override
    public List<Conversation> findConversations(String userId) {
        if (userId == null || userId.isBlank()) {
            return List.of();
        }
        // Single-query load avoiding N+1 round-trips and multi-trade duplicate rows.
        String sql = "SELECT c.id, c.request_id, c.client_id, c.artisan_id, "
                + "uClient.full_name AS client_name, "
                + "ap.display_name AS artisan_name, "
                + "(SELECT t.name_fr FROM artisan_trade at2 JOIN trade t ON at2.trade_id = t.id "
                + " WHERE at2.artisan_id = c.artisan_id ORDER BY at2.indicative_rate_min ASC LIMIT 1) AS trade_name, "
                + "(SELECT m.body FROM message m WHERE m.conversation_id = c.id ORDER BY m.sent_at DESC LIMIT 1) AS last_body, "
                + "(SELECT m.attachment_name FROM message m WHERE m.conversation_id = c.id ORDER BY m.sent_at DESC LIMIT 1) AS last_attachment, "
                + "(SELECT m.sent_at FROM message m WHERE m.conversation_id = c.id ORDER BY m.sent_at DESC LIMIT 1) AS last_sent_at, "
                + "(SELECT COUNT(*) FROM message m WHERE m.conversation_id = c.id AND m.sender_id <> ? AND m.read_at IS NULL) AS unread_count "
                + "FROM conversation c "
                + "JOIN user uClient ON c.client_id = uClient.id "
                + "LEFT JOIN artisan_profile ap ON c.artisan_id = ap.user_id "
                + "WHERE c.client_id = ? OR c.artisan_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            ps.setString(2, userId);
            ps.setString(3, userId);

            List<Conversation> list = new ArrayList<>();
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Conversation conv = new Conversation();
                    conv.setId(rs.getString("id"));
                    conv.setRequestId(rs.getString("request_id"));

                    String clientId = rs.getString("client_id");
                    String artisanId = rs.getString("artisan_id");
                    String clientName = rs.getString("client_name");
                    String artisanName = rs.getString("artisan_name");
                    String tradeName = rs.getString("trade_name");

                    if (userId.equals(clientId)) {
                        conv.setOtherPartyId(artisanId);
                        conv.setArtisanId(artisanId);
                        conv.setOtherPartyName(artisanName != null ? artisanName : "Artisan");
                        conv.setOtherPartySubtitle(tradeName != null ? tradeName : "");
                    } else {
                        conv.setOtherPartyId(clientId);
                        conv.setArtisanId(null);
                        conv.setOtherPartyName(clientName != null ? clientName : "Client");
                        conv.setOtherPartySubtitle("Client");
                    }

                    Timestamp lastSent = rs.getTimestamp("last_sent_at");
                    if (lastSent != null) {
                        conv.setLastMessageAt(lastSent.toLocalDateTime());
                    }
                    String body = rs.getString("last_body");
                    String att = rs.getString("last_attachment");
                    if (att != null && (body == null || body.isBlank())) {
                        conv.setLastMessagePreview("Pièce jointe : " + att);
                    } else {
                        conv.setLastMessagePreview(body);
                    }
                    conv.setUnreadCount(rs.getInt("unread_count"));
                    list.add(conv);
                }
            }

            return list.stream()
                    .sorted(Comparator.comparing(Conversation::getLastMessageAt,
                            Comparator.nullsLast(Comparator.reverseOrder())))
                    .toList();
        } catch (SQLException e) {
            throw new ServiceException("Impossible de charger les conversations.", e);
        }
    }

    @Override
    public List<Message> findMessages(String conversationId, String readerId) {
        if (conversationId == null || conversationId.isBlank()) {
            return List.of();
        }
        String participantSql = "SELECT client_id, artisan_id FROM conversation WHERE id = ?";
        String selectSql = "SELECT id, conversation_id, sender_id, body, attachment_name, sent_at, read_at "
                + "FROM message WHERE conversation_id = ? ORDER BY sent_at ASC";
        String updateReadSql = "UPDATE message SET read_at = NOW() "
                + "WHERE conversation_id = ? AND sender_id <> ? AND read_at IS NULL";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement psPart = conn.prepareStatement(participantSql)) {
                    psPart.setString(1, conversationId);
                    try (ResultSet rsPart = psPart.executeQuery()) {
                        if (!rsPart.next()) {
                            conn.commit();
                            return List.of();
                        }
                        String clientId = rsPart.getString("client_id");
                        String artisanId = rsPart.getString("artisan_id");
                        if (readerId == null || readerId.isBlank()
                                || (!readerId.equals(clientId) && !readerId.equals(artisanId))) {
                            throw new ServiceException("Vous n'avez pas accès à cette conversation.");
                        }
                    }
                }

                List<Message> list = new ArrayList<>();
                LocalDateTime now = LocalDateTime.now();
                try (PreparedStatement ps = conn.prepareStatement(selectSql)) {
                    ps.setString(1, conversationId);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            Message m = new Message();
                            m.setId(rs.getString("id"));
                            m.setConversationId(rs.getString("conversation_id"));
                            m.setSenderId(rs.getString("sender_id"));
                            m.setBody(rs.getString("body"));
                            m.setAttachmentName(rs.getString("attachment_name"));

                            Timestamp sent = rs.getTimestamp("sent_at");
                            if (sent != null) m.setSentAt(sent.toLocalDateTime());

                            Timestamp read = rs.getTimestamp("read_at");
                            if (read != null) {
                                m.setReadAt(read.toLocalDateTime());
                            } else if (!readerId.equals(m.getSenderId())) {
                                m.setReadAt(now);
                            }
                            list.add(m);
                        }
                    }
                }

                try (PreparedStatement psUpdate = conn.prepareStatement(updateReadSql)) {
                    psUpdate.setString(1, conversationId);
                    psUpdate.setString(2, readerId);
                    psUpdate.executeUpdate();
                }

                conn.commit();
                return list;
            } catch (ServiceException e) {
                JdbcHelper.rollbackQuietly(conn);
                throw e;
            } catch (SQLException e) {
                JdbcHelper.rollbackQuietly(conn);
                throw new ServiceException("Impossible de charger les messages.", e);
            } finally {
                JdbcHelper.restoreAutoCommit(conn);
            }
        } catch (SQLException e) {
            throw new ServiceException("Impossible de charger les messages.", e);
        }
    }

    @Override
    public Message send(String conversationId, String senderId, String body, String attachmentName) {
        if (conversationId == null || conversationId.isBlank()) {
            throw new ServiceException("Conversation introuvable.");
        }
        if (senderId == null || senderId.isBlank()) {
            throw new ServiceException("Expéditeur non identifié.");
        }
        if ((body == null || body.isBlank()) && (attachmentName == null || attachmentName.isBlank())) {
            throw new ServiceException("Le message est vide.");
        }

        String messageId = UUID.randomUUID().toString();
        LocalDateTime now = LocalDateTime.now();
        String trimmedBody = body == null ? "" : body.trim();

        String sql = "INSERT INTO message (id, conversation_id, sender_id, body, attachment_name, sent_at) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, messageId);
            ps.setString(2, conversationId);
            ps.setString(3, senderId);
            ps.setString(4, trimmedBody);
            ps.setString(5, attachmentName);
            ps.setTimestamp(6, Timestamp.valueOf(now));
            ps.executeUpdate();

            Message msg = new Message(messageId, conversationId, senderId, trimmedBody, now);
            msg.setAttachmentName(attachmentName);
            return msg;
        } catch (SQLIntegrityConstraintViolationException e) {
            throw new ServiceException("Conversation ou expéditeur introuvable.", e);
        } catch (SQLException e) {
            throw new ServiceException("Impossible d'envoyer le message.", e);
        }
    }

    @Override
    public Conversation openWithArtisan(String clientId, String artisanId) {
        if (clientId == null || clientId.isBlank() || artisanId == null || artisanId.isBlank()) {
            throw new ServiceException("Participants de conversation manquants.");
        }
        String selectSql = "SELECT id, request_id FROM conversation WHERE client_id = ? AND artisan_id = ?";
        try (Connection conn = DBConnection.getConnection()) {
            String convId = null;
            String reqId = null;

            try (PreparedStatement ps = conn.prepareStatement(selectSql)) {
                ps.setString(1, clientId);
                ps.setString(2, artisanId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        convId = rs.getString("id");
                        reqId = rs.getString("request_id");
                    }
                }
            }

            if (convId == null) {
                convId = UUID.randomUUID().toString();
                String insertSql = "INSERT INTO conversation (id, request_id, client_id, artisan_id, created_at) VALUES (?, NULL, ?, ?, NOW())";
                try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                    ps.setString(1, convId);
                    ps.setString(2, clientId);
                    ps.setString(3, artisanId);
                    ps.executeUpdate();
                } catch (SQLIntegrityConstraintViolationException dup) {
                    // Handle concurrent creation or invalid user FK cleanly.
                    try (PreparedStatement psRetry = conn.prepareStatement(selectSql)) {
                        psRetry.setString(1, clientId);
                        psRetry.setString(2, artisanId);
                        try (ResultSet rsRetry = psRetry.executeQuery()) {
                            if (rsRetry.next()) {
                                convId = rsRetry.getString("id");
                                reqId = rsRetry.getString("request_id");
                            } else {
                                throw new ServiceException("Client ou artisan introuvable.", dup);
                            }
                        }
                    }
                }
            }

            String artisanName = "Artisan";
            String tradeName = "";
            String artSql = "SELECT ap.display_name, "
                    + "(SELECT t.name_fr FROM artisan_trade at2 JOIN trade t ON at2.trade_id = t.id "
                    + " WHERE at2.artisan_id = ap.user_id ORDER BY at2.indicative_rate_min ASC LIMIT 1) AS trade_name "
                    + "FROM artisan_profile ap WHERE ap.user_id = ?";
            try (PreparedStatement ps = conn.prepareStatement(artSql)) {
                ps.setString(1, artisanId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        artisanName = rs.getString("display_name");
                        tradeName = rs.getString("trade_name");
                    }
                }
            }

            Conversation conv = new Conversation();
            conv.setId(convId);
            conv.setRequestId(reqId);
            conv.setOtherPartyId(artisanId);
            conv.setArtisanId(artisanId);
            conv.setOtherPartyName(artisanName);
            conv.setOtherPartySubtitle(tradeName != null ? tradeName : "");

            fillLastMessageAndUnread(conn, conv, clientId);
            return conv;
        } catch (SQLException e) {
            throw new ServiceException("Impossible d'ouvrir la conversation.", e);
        }
    }

    private void fillLastMessageAndUnread(Connection conn, Conversation conv, String viewerId) throws SQLException {
        String summarySql = "SELECT "
                + "(SELECT body FROM message WHERE conversation_id = ? ORDER BY sent_at DESC LIMIT 1) AS last_body, "
                + "(SELECT attachment_name FROM message WHERE conversation_id = ? ORDER BY sent_at DESC LIMIT 1) AS last_att, "
                + "(SELECT sent_at FROM message WHERE conversation_id = ? ORDER BY sent_at DESC LIMIT 1) AS last_sent, "
                + "(SELECT COUNT(*) FROM message WHERE conversation_id = ? AND sender_id <> ? AND read_at IS NULL) AS unread_cnt";
        try (PreparedStatement ps = conn.prepareStatement(summarySql)) {
            ps.setString(1, conv.getId());
            ps.setString(2, conv.getId());
            ps.setString(3, conv.getId());
            ps.setString(4, conv.getId());
            ps.setString(5, viewerId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Timestamp sent = rs.getTimestamp("last_sent");
                    if (sent != null) conv.setLastMessageAt(sent.toLocalDateTime());
                    String body = rs.getString("last_body");
                    String att = rs.getString("last_att");
                    if (att != null && (body == null || body.isBlank())) {
                        conv.setLastMessagePreview("Pièce jointe : " + att);
                    } else {
                        conv.setLastMessagePreview(body);
                    }
                    conv.setUnreadCount(rs.getInt("unread_cnt"));
                }
            }
        }
    }
}
