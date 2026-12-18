package ma.fixi.service.mock;

import java.io.File;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;
import ma.fixi.model.Artisan;
import ma.fixi.model.ArtisanApplication;
import ma.fixi.model.ArtisanDocument;
import ma.fixi.model.User;
import ma.fixi.model.VerificationStatus;
import ma.fixi.service.ServiceException;
import ma.fixi.service.VerificationService;
import ma.fixi.service.jdbc.JdbcVerificationService;

/** Dossiers d'artisans fictifs. */
public class MockVerificationService implements VerificationService {

    private final MockStore store;

    public MockVerificationService(MockStore store) {
        this.store = store;
    }

    @Override
    public synchronized List<ArtisanApplication> findAll() {
        return store.artisans.stream().map(this::toApplication)
                .sorted(Comparator.comparing(ArtisanApplication::status)).toList();
    }

    private ArtisanApplication toApplication(Artisan a) {
        User u = store.users.get(a.getId());
        return new ArtisanApplication(a, store.verification(a), u == null ? a.getId().substring(6) + "@fixi.ma" : u.getEmail(),
                u == null ? null : u.getPhone(), LocalDateTime.now().minusDays(20),
                List.copyOf(store.documents.getOrDefault(a.getId(), List.of())));
    }

    @Override
    public synchronized Optional<ArtisanApplication> find(String artisanId) {
        return Optional.ofNullable(store.artisan(artisanId)).map(this::toApplication);
    }

    @Override
    public synchronized void decide(String artisanId, VerificationStatus status, String reason) {
        JdbcVerificationService.checkReason(status, reason);
        Artisan a = store.artisan(artisanId);
        if (a == null) {
            throw new ServiceException("Ce profil n'existe plus.");
        }
        store.verification.put(artisanId, status);
        a.setVerified(status == VerificationStatus.VERIFIED);
        store.notify(artisanId, JdbcVerificationService.title(status), JdbcVerificationService.message(status, reason));
    }

    @Override
    public synchronized void addDocument(String artisanId, ArtisanDocument.Type type, File file) {
        List<ArtisanDocument> docs = store.documents.computeIfAbsent(artisanId, k -> new ArrayList<>());
        docs.removeIf(d -> d.type() == type);
        docs.add(new ArtisanDocument(type, file.getName(), file.toPath(), LocalDateTime.now()));
        if (store.verification.get(artisanId) == VerificationStatus.REJECTED) {
            store.verification.put(artisanId, VerificationStatus.PENDING);
        }
    }
}
