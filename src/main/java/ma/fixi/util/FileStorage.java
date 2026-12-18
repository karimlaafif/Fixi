package ma.fixi.util;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.UUID;
import ma.fixi.service.ServiceException;

/**
 * Copie les fichiers joints dans le dossier de Fixi ; la base ne conserve que leur chemin.
 * Dossier : {@code ~/.fixi/files}, ou celui de la variable {@code FIXI_FILES}
 * (un dossier partagé si l'application est utilisée sur plusieurs ordinateurs).
 */
public final class FileStorage {

    public static final long MAX_BYTES = 10L * 1024 * 1024;

    private FileStorage() {
    }

    public static Path store(File source) {
        if (source == null || !source.isFile()) {
            throw new ServiceException("Fichier introuvable.");
        }
        if (source.length() > MAX_BYTES) {
            throw new ServiceException("« " + source.getName() + " » dépasse 10 Mo.");
        }
        String safe = source.getName().replaceAll("[^\\p{L}\\p{N}._-]", "_");
        if (safe.length() > 60) {
            safe = safe.substring(safe.length() - 60);
        }
        try {
            Path dir = directory();
            Files.createDirectories(dir);
            return Files.copy(source.toPath(), dir.resolve(UUID.randomUUID() + "-" + safe));
        } catch (IOException e) {
            throw new ServiceException("Impossible d'enregistrer « " + source.getName() + " ».", e);
        }
    }

    private static Path directory() {
        String custom = System.getProperty("fixi.files", System.getenv("FIXI_FILES"));
        return custom == null || custom.isBlank()
                ? Path.of(System.getProperty("user.home"), ".fixi", "files") : Path.of(custom).toAbsolutePath();
    }
}
