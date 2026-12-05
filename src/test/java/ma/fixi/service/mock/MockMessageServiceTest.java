package ma.fixi.service.mock;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;
import ma.fixi.model.Conversation;
import ma.fixi.model.Message;
import ma.fixi.service.ServiceException;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/** Tests unitaires de {@link MockMessageService} : conversations, lecture, envoi. */
class MockMessageServiceTest {

    private MockMessageService messages;

    @BeforeEach
    void setUp() {
        messages = new MockMessageService(new MockStore());
    }

    private Conversation withAhmed() {
        return messages.findConversations(MockStore.CLIENT_ID).stream()
                .filter(c -> MockStore.ARTISAN_ID.equals(c.getOtherPartyId())).findFirst().orElseThrow();
    }

    @Test
    @DisplayName("conversations : 3 pour le client de démo, la plus récente en premier")
    void clientConversationsSortedByLastMessage() {
        List<Conversation> list = messages.findConversations(MockStore.CLIENT_ID);
        assertEquals(3, list.size());
        for (int i = 1; i < list.size(); i++) {
            assertFalse(list.get(i - 1).getLastMessageAt().isBefore(list.get(i).getLastMessageAt()));
        }
    }

    @Test
    @DisplayName("conversations : l'artisan voit une conversation dont l'interlocuteur est le client ; inconnu → vide")
    void artisanSideAndUnknownUser() {
        List<Conversation> list = messages.findConversations(MockStore.ARTISAN_ID);
        assertEquals(1, list.size());
        assertEquals("Sarah Benali", list.get(0).getOtherPartyName());
        assertEquals("Client", list.get(0).getOtherPartySubtitle());
        assertTrue(messages.findConversations("inconnu").isEmpty());
    }

    @Test
    @DisplayName("conversations : côté client, le nom et le métier de l'artisan sont affichés")
    void clientSeesArtisanNameAndTrade() {
        Conversation c = withAhmed();
        assertEquals("Ahmed El Amine", c.getOtherPartyName());
        assertEquals("Plomberie", c.getOtherPartySubtitle());
    }

    @Test
    @DisplayName("messages non lus : 1 pour le client (dernier message de l'artisan), 0 après lecture")
    void unreadCountsAndMarkAsRead() {
        Conversation c = withAhmed();
        assertEquals(1, c.getUnreadCount());
        List<Message> msgs = messages.findMessages(c.getId(), MockStore.CLIENT_ID);
        assertEquals(5, msgs.size());
        assertEquals(0, withAhmed().getUnreadCount());
    }

    @Test
    @DisplayName("messages : triés du plus ancien au plus récent")
    void messagesAreChronological() {
        List<Message> msgs = messages.findMessages(withAhmed().getId(), MockStore.CLIENT_ID);
        for (int i = 1; i < msgs.size(); i++) {
            assertFalse(msgs.get(i - 1).getSentAt().isAfter(msgs.get(i).getSentAt()));
        }
    }

    @Test
    @DisplayName("envoi : message vide ou blanc sans pièce jointe refusé")
    void sendRefusesEmptyMessage() {
        String id = withAhmed().getId();
        for (String body : new String[] {null, "", "   ", "\n\t"}) {
            ServiceException e = assertThrows(ServiceException.class,
                    () -> messages.send(id, MockStore.CLIENT_ID, body, null), "corps : " + body);
            assertEquals("Le message est vide.", e.getMessage());
        }
    }

    @Test
    @DisplayName("envoi : pièce jointe seule acceptée, texte nettoyé, message ajouté en dernier")
    void sendAcceptsAttachmentOnlyAndTrims() {
        String id = withAhmed().getId();
        Message attachmentOnly = messages.send(id, MockStore.CLIENT_ID, null, "photo.png");
        assertEquals("", attachmentOnly.getBody());
        assertEquals("photo.png", attachmentOnly.getAttachmentName());

        Message text = messages.send(id, MockStore.CLIENT_ID, "  Merci !  ", null);
        assertEquals("Merci !", text.getBody());
        assertNotNull(text.getId());
        assertNull(text.getReadAt());

        List<Message> msgs = messages.findMessages(id, MockStore.ARTISAN_ID);
        assertEquals(text.getId(), msgs.get(msgs.size() - 1).getId());
    }

    @Test
    @DisplayName("envoi : le dernier message devient l'aperçu de la conversation")
    void lastMessagePreviewIsUpdated() {
        String id = withAhmed().getId();
        messages.send(id, MockStore.CLIENT_ID, "Dernier mot", null);
        assertEquals("Dernier mot", withAhmed().getLastMessagePreview());
    }

    @Test
    @DisplayName("ouverture : rouvrir la conversation existante renvoie le même id, sans doublon")
    void openWithArtisanIsIdempotent() {
        Conversation first = messages.openWithArtisan(MockStore.CLIENT_ID, MockStore.ARTISAN_ID);
        Conversation second = messages.openWithArtisan(MockStore.CLIENT_ID, MockStore.ARTISAN_ID);
        assertEquals(first.getId(), second.getId());
        assertEquals(3, messages.findConversations(MockStore.CLIENT_ID).size());
    }

    @Test
    @DisplayName("ouverture : un nouvel artisan crée une nouvelle conversation, vide")
    void openWithNewArtisanCreatesConversation() {
        Conversation c = messages.openWithArtisan(MockStore.CLIENT_ID, "u-art-fatima");
        assertNotNull(c.getId());
        assertEquals("Fatima Zahra Alaoui", c.getOtherPartyName());
        assertEquals(0, c.getUnreadCount());
        assertNull(c.getLastMessageAt());
        assertEquals(4, messages.findConversations(MockStore.CLIENT_ID).size());
    }
}