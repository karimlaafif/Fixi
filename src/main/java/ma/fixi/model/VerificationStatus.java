package ma.fixi.model;

/** État de vérification d'un artisan ({@code artisan_profile.verification_status}). */
public enum VerificationStatus {
    PENDING("À vérifier", "badge-warning"),
    VERIFIED("Validé", "badge-success"),
    REJECTED("Refusé", "badge-danger"),
    SUSPENDED("Suspendu", "badge-neutral");

    private final String label;
    private final String badgeClass;

    VerificationStatus(String label, String badgeClass) {
        this.label = label;
        this.badgeClass = badgeClass;
    }

    public String getLabel() {
        return label;
    }

    public String getBadgeClass() {
        return badgeClass;
    }

    /** Un artisan refusé ou suspendu n'apparaît plus dans la recherche et ne reçoit plus de demandes. */
    public boolean canWork() {
        return this == PENDING || this == VERIFIED;
    }
}
