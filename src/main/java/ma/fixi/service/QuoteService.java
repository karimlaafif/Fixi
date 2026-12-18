package ma.fixi.service;

import java.math.BigDecimal;
import java.util.List;
import ma.fixi.dto.QuoteForm;
import ma.fixi.model.Invoice;
import ma.fixi.model.Quote;
import ma.fixi.model.RequestDetails;

/**
 * Devis, avenants et factures. Tables : {@code quote}, {@code quote_version}, {@code quote_line},
 * {@code quote_amendment}, {@code invoice}.
 */
public interface QuoteService {

    /** Devis, avenants, facture, rendez-vous et photos d'une demande. */
    RequestDetails findDetails(String requestId);

    /** Devis de l'artisan dont la demande n'est pas encore attribuée, du plus récent au plus ancien. */
    List<Quote> findOpenByArtisan(String artisanId);

    /**
     * Envoie un devis. Si l'artisan en a déjà envoyé un pour cette demande, ajoute une nouvelle version.
     *
     * @throws ServiceException si la demande n'a pas été adressée à l'artisan ou est déjà attribuée
     */
    void send(String artisanId, String requestId, QuoteForm form);

    /** Le client retient ce devis : l'artisan est attribué et les autres devis sont refusés. */
    void accept(String clientId, String quoteId);

    /** Le client écarte ce devis ; l'artisan peut encore en proposer une nouvelle version. */
    void refuse(String clientId, String quoteId);

    /** L'artisan propose un changement de prix après acceptation du devis (un seul en attente à la fois). */
    void proposeAmendment(String artisanId, String requestId, String label, BigDecimal amount);

    /** Le client accepte (le montant de la demande est mis à jour) ou refuse l'avenant. */
    void decideAmendment(String clientId, String amendmentId, boolean accept);

    /** Émet la facture d'une intervention validée par le client ; renvoie l'existante si elle est déjà émise. */
    Invoice issueInvoice(String artisanId, String requestId);
}
