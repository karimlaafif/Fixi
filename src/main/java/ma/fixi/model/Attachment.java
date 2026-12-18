package ma.fixi.model;

import java.nio.file.Path;

/** Fichier joint : nom affiché et emplacement de la copie conservée par Fixi. */
public record Attachment(String name, Path path) {
}
