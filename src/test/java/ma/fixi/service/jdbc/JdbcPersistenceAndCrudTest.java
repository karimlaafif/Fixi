package ma.fixi.service.jdbc;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import ma.fixi.dto.ArtisanSearchCriteria;
import ma.fixi.dto.NewRequestForm;
import ma.fixi.dto.RegistrationForm;
import ma.fixi.model.Appointment;
import ma.fixi.model.Artisan;
import ma.fixi.model.ArtisanStats;
import ma.fixi.model.Availability;
import ma.fixi.model.City;
import ma.fixi.model.Conversation;
import ma.fixi.model.Message;
import ma.fixi.model.RequestStatus;
import ma.fixi.model.Role;
import ma.fixi.model.ServiceRequest;
import ma.fixi.model.Trade;
import ma.fixi.model.Urgency;
import ma.fixi.model.User;
import ma.fixi.service.ServiceException;
import ma.fixi.util.DBConnection;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/**
 * Comprehensive CRUD, transaction, constraint, and query optimization tests
 * against the seeded MySQL/MariaDB {@code fixi} database.
 */
class JdbcPersistenceAndCrudTest {

    private JdbcTradeService tradeService;
    private JdbcCityService cityService;
    private JdbcAuthService authService;
    private JdbcArtisanService artisanService;
    private JdbcRequestService requestService;
    private JdbcMessageService messageService;

    private final List<String> createdTradeIds = new ArrayList<>();
    private final List<String> createdUserIds = new ArrayList<>();
    private final List<String> createdRequestIds = new ArrayList<>();
    private final List<String> createdConversationIds = new ArrayList<>();

    @BeforeEach
    void setUp() {
        tradeService = new JdbcTradeService();
        cityService = new JdbcCityService();
        authService = new JdbcAuthService();
        artisanService = new JdbcArtisanService();
        requestService = new JdbcRequestService();
        messageService = new JdbcMessageService();
    }

    @AfterEach
    void cleanUp() throws SQLException {
        try (Connection c = DBConnection.getConnection()) {
            for (String convId : createdConversationIds) {
                deleteById(c, "DELETE FROM conversation WHERE id = ?", convId);
            }
            for (String reqId : createdRequestIds) {
                deleteById(c, "DELETE FROM service_request WHERE id = ?", reqId);
            }
            for (String userId : createdUserIds) {
                deleteById(c, "DELETE FROM user WHERE id = ?", userId);
            }
            for (String tradeId : createdTradeIds) {
                deleteById(c, "DELETE FROM trade WHERE id = ?", tradeId);
            }
        }
    }

    private void deleteById(Connection c, String sql, String id) throws SQLException {
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, id);
            ps.executeUpdate();
        }
    }

    // -------------------------------------------------------------------------
    // 1. Trade & City CRUD + Constraints
    // -------------------------------------------------------------------------

    @Test
    void tradeFullCrudAndConstraints() {
        String unique = "TestCrud-" + System.currentTimeMillis();
        Trade created = tradeService.create(new Trade(null, unique, "اختبار", true));
        createdTradeIds.add(created.getId());

        assertNotNull(created.getId());
        assertTrue(tradeService.findActive().stream().anyMatch(t -> t.getId().equals(created.getId())));

        // Duplicate name rejected (case-insensitive)
        assertThrows(ServiceException.class,
                () -> tradeService.create(new Trade(null, unique.toLowerCase(), "اختبار", true)));

        // Deactivate via update -> disappears from findActive, stays in findAll
        Trade updated = tradeService.update(new Trade(created.getId(), unique + " v2", "اختبار 2", false));
        assertFalse(updated.isActive());
        assertTrue(tradeService.findActive().stream().noneMatch(t -> t.getId().equals(created.getId())));
        assertTrue(tradeService.findAll().stream().anyMatch(t -> t.getId().equals(created.getId())));

        // Delete unused trade succeeds
        tradeService.delete(created.getId());
        createdTradeIds.remove(created.getId());
        assertTrue(tradeService.findAll().stream().noneMatch(t -> t.getId().equals(created.getId())));

        // Deleting trade in use fails cleanly with ServiceException
        Trade plumbing = tradeService.findAll().stream()
                .filter(t -> t.getNameFr().equalsIgnoreCase("Plomberie"))
                .findFirst()
                .orElseThrow();
        assertThrows(ServiceException.class, () -> tradeService.delete(plumbing.getId()));
    }

    @Test
    void cityFindActiveExcludesInactiveCities() {
        List<City> active = cityService.findActive();
        assertTrue(active.size() >= 8);
        assertTrue(active.stream().allMatch(City::isActive));
        assertTrue(active.stream().noneMatch(c -> c.getNameFr().equalsIgnoreCase("Dakhla")));
    }

    // -------------------------------------------------------------------------
    // 2. Auth, Registration Transaction, Multi-role, Suspended, Profile Update
    // -------------------------------------------------------------------------

    @Test
    void authLoginMultiRoleAndSuspendedAccount() {
        User multi = authService.login("hamza.multi@fixi.ma", "fixi1234");
        assertTrue(multi.hasRole(Role.CLIENT));
        assertTrue(multi.hasRole(Role.ARTISAN));

        ServiceException ex = assertThrows(ServiceException.class,
                () -> authService.login("client059@fixi.ma", "fixi1234"));
        assertTrue(ex.getMessage().contains("suspendu"));
    }

    @Test
    void authRegisterArtisanCreatesProfileAndUpdateProfileHandlesConflicts() throws SQLException {
        long ts = System.currentTimeMillis();
        String email = "art.crud." + ts + "@test.ma";
        String phone = "+21267" + String.format("%07d", ts % 10000000L);

        User artisanUser = authService.register(new RegistrationForm(
                "Artisan CRUD", email, phone, "fixi1234", Role.ARTISAN, null));
        createdUserIds.add(artisanUser.getId());

        assertTrue(artisanUser.hasRole(Role.ARTISAN));
        assertNull(artisanUser.getClientType());

        // Verify transactional artisan_profile creation
        Optional<Artisan> profile = artisanService.findById(artisanUser.getId());
        assertTrue(profile.isPresent(), "register(ARTISAN) must create an initial artisan_profile");

        // Update profile succeeds
        artisanUser.setFullName("Artisan CRUD Updated");
        User updated = authService.updateProfile(artisanUser);
        assertEquals("Artisan CRUD Updated", updated.getFullName());

        // Duplicate email on update rejected
        artisanUser.setEmail("client@fixi.ma");
        assertThrows(ServiceException.class, () -> authService.updateProfile(artisanUser));

        // Duplicate phone on update rejected
        artisanUser.setEmail(email);
        artisanUser.setPhone("+212612345678");
        assertThrows(ServiceException.class, () -> authService.updateProfile(artisanUser));
    }

    // -------------------------------------------------------------------------
    // 3. Artisan Search, Deduplication, Filters, Sorting & Performance
    // -------------------------------------------------------------------------

    @Test
    void artisanSearchFiltersDeduplicationSortingAndLatency() {
        long startNs = System.nanoTime();
        List<Artisan> allVerified = artisanService.search(
                new ArtisanSearchCriteria("", null, null, 0, null, true, ArtisanSearchCriteria.Sort.RATING));
        long elapsedMs = (System.nanoTime() - startNs) / 1_000_000;

        assertTrue(elapsedMs < 2000, "Search exceeded 2s SLA: " + elapsedMs + "ms");
        assertFalse(allVerified.isEmpty());
        assertTrue(allVerified.stream().allMatch(Artisan::isVerified));

        // Verify multi-trade artisans are not duplicated
        Set<String> seenIds = new HashSet<>();
        for (Artisan a : allVerified) {
            assertTrue(seenIds.add(a.getId()), "Duplicate artisan returned in search: " + a.getId());
        }

        // Verify descending rating order
        for (int i = 1; i < allVerified.size(); i++) {
            assertTrue(allVerified.get(i - 1).getAverageRating() >= allVerified.get(i).getAverageRating());
        }

        // Coverage search: Temara must include u-art-ahmed (home city Rabat, covers Temara)
        City temara = cityService.findActive().stream()
                .filter(c -> c.getNameFr().equals("Témara"))
                .findFirst()
                .orElseThrow();
        List<Artisan> inTemara = artisanService.search(
                new ArtisanSearchCriteria(null, null, temara, 0, null, true, ArtisanSearchCriteria.Sort.RATING));
        assertTrue(inTemara.stream().anyMatch(a -> a.getId().equals("u-art-ahmed")));

        // Availability filter TODAY
        List<Artisan> todayOnly = artisanService.search(
                new ArtisanSearchCriteria(null, null, null, 0, Availability.TODAY, true, ArtisanSearchCriteria.Sort.PRICE));
        assertFalse(todayOnly.isEmpty());
        assertTrue(todayOnly.stream().allMatch(a -> a.getAvailability() == Availability.TODAY));
        for (int i = 1; i < todayOnly.size(); i++) {
            assertTrue(todayOnly.get(i - 1).getPriceFrom().compareTo(todayOnly.get(i).getPriceFrom()) <= 0);
        }

        // Top rated limit & uniqueness
        List<Artisan> top5 = artisanService.findTopRated(5);
        assertEquals(5, top5.size());
        assertEquals(5, top5.stream().map(Artisan::getId).distinct().count());
    }

    @Test
    void artisanProfileReviewsLimitStatsAndAppointments() {
        Artisan ahmed = artisanService.findById("u-art-ahmed").orElseThrow();
        assertTrue(ahmed.getCoveredAreas().containsAll(List.of("Rabat", "Salé", "Témara")));
        assertTrue(ahmed.getReviews().size() <= 5 && !ahmed.getReviews().isEmpty());

        ArtisanStats stats = artisanService.getStats("u-art-ahmed");
        assertTrue(stats.getNewRequests() > 0);
        assertTrue(stats.getPlannedInterventions() > 0);
        assertTrue(stats.getCompletedInterventions() >= 26);

        List<Appointment> upcoming = artisanService.findUpcomingAppointments("u-art-ahmed", 5);
        assertFalse(upcoming.isEmpty());
        assertTrue(upcoming.size() <= 5);
    }

    // -------------------------------------------------------------------------
    // 4. ServiceRequest Lifecycle, Transactions, Status Events & Validation
    // -------------------------------------------------------------------------

    @Test
    void requestLifecycleCreateDateChangeCancelConfirmAndDecline() throws SQLException {
        Trade plumbing = tradeService.findActive().stream()
                .filter(t -> t.getNameFr().equals("Plomberie"))
                .findFirst()
                .orElseThrow();
        City rabat = cityService.findActive().stream()
                .filter(c -> c.getNameFr().equals("Rabat"))
                .findFirst()
                .orElseThrow();

        // Invalid budget rejected
        NewRequestForm badBudget = new NewRequestForm("Test bad", plumbing, "Desc", rabat,
                null, BigDecimal.ZERO, LocalDate.now().plusDays(2), Urgency.NORMAL, List.of(), null);
        assertThrows(ServiceException.class, () -> requestService.create("u-client-sarah", badBudget));

        // Create targeted request -> SENT + recipient + status_event
        NewRequestForm form = new NewRequestForm("Test fuite CRUD", plumbing, "Test description", rabat,
                "12 Avenue Mohammed V", new BigDecimal("450.00"), LocalDate.now().plusDays(3),
                Urgency.URGENT, List.of(), "u-art-ahmed");
        ServiceRequest created = requestService.create("u-client-sarah", form);
        createdRequestIds.add(created.getId());

        assertEquals(RequestStatus.SENT, created.getStatus());
        assertTrue(created.getReference().startsWith("D-"));

        // Verify incoming for u-art-ahmed, then decline -> disappears
        assertTrue(requestService.findIncomingForArtisan("u-art-ahmed").stream()
                .anyMatch(r -> r.getId().equals(created.getId())));
        requestService.decline("u-art-ahmed", created.getId());
        assertTrue(requestService.findIncomingForArtisan("u-art-ahmed").stream()
                .noneMatch(r -> r.getId().equals(created.getId())));

        // Change preferred date (valid & invalid past date)
        LocalDate nextWeek = LocalDate.now().plusDays(7);
        ServiceRequest dated = requestService.changePreferredDate(created.getId(), nextWeek);
        assertEquals(nextWeek, dated.getPreferredDate());
        assertThrows(ServiceException.class,
                () -> requestService.changePreferredDate(created.getId(), LocalDate.now().minusDays(1)));

        // Cannot confirm completion while SENT
        assertThrows(ServiceException.class, () -> requestService.confirmCompletion(created.getId()));

        // Cancel records CANCELLED + status_event row
        ServiceRequest cancelled = requestService.cancel(created.getId());
        assertEquals(RequestStatus.CANCELLED, cancelled.getStatus());
        assertTrue(hasStatusEvent(created.getId(), "SENT", "CANCELLED"));

        // Move a fresh temp request to DONE_BY_ARTISAN -> confirmCompletion -> VALIDATED + status_event
        ServiceRequest doneReq = requestService.create("u-client-sarah", form);
        createdRequestIds.add(doneReq.getId());
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE service_request SET status = 'DONE_BY_ARTISAN' WHERE id = ?")) {
            ps.setString(1, doneReq.getId());
            ps.executeUpdate();
        }
        ServiceRequest validated = requestService.confirmCompletion(doneReq.getId());
        assertEquals(RequestStatus.VALIDATED, validated.getStatus());
        assertTrue(hasStatusEvent(doneReq.getId(), "DONE_BY_ARTISAN", "VALIDATED"));
    }

    private boolean hasStatusEvent(String requestId, String fromStatus, String toStatus) throws SQLException {
        String sql = "SELECT COUNT(*) FROM status_event WHERE request_id = ? AND from_status = ? AND to_status = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, requestId);
            ps.setString(2, fromStatus);
            ps.setString(3, toStatus);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }

    // -------------------------------------------------------------------------
    // 5. Messaging CRUD, Deduplication & Read Status Tracking
    // -------------------------------------------------------------------------

    @Test
    void messageOpenSendReadAndUnreadCounts() {
        // Open conversation for a pair without an existing conversation -> clean up after
        Conversation conv = messageService.openWithArtisan("u-client-060", "u-art-nadia");
        createdConversationIds.add(conv.getId());
        assertNotNull(conv.getId());
        assertEquals("Nadia Chraibi", conv.getOtherPartyName());

        // Re-opening returns same conversation id
        Conversation reopened = messageService.openWithArtisan("u-client-060", "u-art-nadia");
        assertEquals(conv.getId(), reopened.getId());

        // Blank message rejected
        assertThrows(ServiceException.class, () -> messageService.send(conv.getId(), "u-client-060", "   ", null));

        // Send message from client -> artisan sees unreadCount = 1
        Message sent = messageService.send(conv.getId(), "u-client-060", "Bonjour Nadia, disponibilité ?", "photo.jpg");
        assertNotNull(sent.getId());

        List<Conversation> nadiaConvs = messageService.findConversations("u-art-nadia");
        Conversation nadiaView = nadiaConvs.stream().filter(c -> c.getId().equals(conv.getId())).findFirst().orElseThrow();
        assertEquals(1, nadiaView.getUnreadCount());

        // Non-participant cannot read or mark messages as read
        assertThrows(ServiceException.class, () -> messageService.findMessages(conv.getId(), "un-intrus"));
        Conversation stillUnread = messageService.findConversations("u-art-nadia").stream()
                .filter(c -> c.getId().equals(conv.getId()))
                .findFirst()
                .orElseThrow();
        assertEquals(1, stillUnread.getUnreadCount());

        // Artisan reads messages -> marks as read -> unreadCount becomes 0
        List<Message> msgs = messageService.findMessages(conv.getId(), "u-art-nadia");
        assertEquals(1, msgs.size());
        assertNotNull(msgs.get(0).getReadAt());

        Conversation afterRead = messageService.findConversations("u-art-nadia").stream()
                .filter(c -> c.getId().equals(conv.getId()))
                .findFirst()
                .orElseThrow();
        assertEquals(0, afterRead.getUnreadCount());
    }
}
