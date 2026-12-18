package ma.fixi.service.mock;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import ma.fixi.dto.QuoteForm;
import ma.fixi.model.Amendment;
import ma.fixi.model.Invoice;
import ma.fixi.model.Quote;
import ma.fixi.model.QuoteVersion;
import ma.fixi.model.RequestDetails;
import ma.fixi.model.RequestStatus;
import ma.fixi.model.ServiceRequest;
import ma.fixi.service.QuoteService;
import ma.fixi.service.ServiceException;
import ma.fixi.service.jdbc.JdbcQuoteService;
import ma.fixi.util.Formats;

/** Devis, avenants et factures fictifs. Mêmes règles que {@link JdbcQuoteService}. */
public class MockQuoteService implements QuoteService {

    private final MockStore store;

    public MockQuoteService(MockStore store) {
        this.store = store;
    }

    @Override
    public synchronized RequestDetails findDetails(String requestId) {
        return new RequestDetails(store.quotes.stream().filter(q -> q.request().getId().equals(requestId))
                .sorted(Comparator.comparing(q -> q.current().total())).toList(),
                List.copyOf(store.amendments.getOrDefault(requestId, List.of())), store.invoices.get(requestId),
                store.appointments.stream().filter(a -> requestId.equals(a.getRequestId())).findFirst().orElse(null), List.of());
    }

    @Override
    public synchronized List<Quote> findOpenByArtisan(String artisanId) {
        return store.quotes.stream().filter(q -> q.artisan().getId().equals(artisanId))
                .filter(q -> q.request().getStatus() == RequestStatus.SENT || q.request().getStatus() == RequestStatus.QUOTE_RECEIVED)
                .toList();
    }

    @Override
    public synchronized void send(String artisanId, String requestId, QuoteForm form) {
        form.validate();
        List<ServiceRequest> incoming = store.incoming.getOrDefault(artisanId, new ArrayList<>());
        ServiceRequest r = incoming.stream().filter(x -> x.getId().equals(requestId)).findFirst()
                .or(() -> store.quotes.stream().filter(q -> q.artisan().getId().equals(artisanId)
                        && q.request().getId().equals(requestId)).map(Quote::request).findFirst())
                .orElseThrow(() -> new ServiceException("Cette demande ne vous a pas été adressée."));
        if (r.getStatus() != RequestStatus.SENT && r.getStatus() != RequestStatus.QUOTE_RECEIVED) {
            throw new ServiceException("Cette demande n'accepte plus de devis.");
        }
        incoming.remove(r);
        if (!store.requests.contains(r)) {
            store.requests.add(r);
        }
        Quote old = store.quotes.stream().filter(q -> q.artisan().getId().equals(artisanId) && q.request().equals(r))
                .findFirst().orElse(null);
        List<QuoteVersion> versions = new ArrayList<>(old == null ? List.of() : old.versions());
        versions.add(0, new QuoteVersion(versions.size() + 1, form.total(), form.durationDays(), form.note(),
                LocalDateTime.now(), List.copyOf(form.lines())));
        store.quotes.remove(old);
        store.quotes.add(0, new Quote(old == null ? MockStore.newId() : old.id(), r, store.artisan(artisanId),
                Quote.Status.SENT, versions));
        r.setStatus(RequestStatus.QUOTE_RECEIVED);
        countQuotes(r);
        store.notify(r.getClientId(), "Nouveau devis", store.artisan(artisanId).getDisplayName() + " propose "
                + Formats.mad(form.total()) + " pour « " + r.getTitle() + " ».");
    }

    private void countQuotes(ServiceRequest r) {
        r.setQuoteCount((int) store.quotes.stream()
                .filter(q -> q.request().equals(r) && q.status() != Quote.Status.REFUSED).count());
    }

    private Quote findForClient(String clientId, String quoteId) {
        Quote q = store.quotes.stream().filter(x -> x.id().equals(quoteId)).findFirst()
                .orElseThrow(() -> new ServiceException("Devis introuvable."));
        if (!q.request().getClientId().equals(clientId)) {
            throw new ServiceException("Cette demande ne vous appartient pas.");
        }
        if (q.request().getStatus() != RequestStatus.QUOTE_RECEIVED || q.status() != Quote.Status.SENT) {
            throw new ServiceException("Ce devis n'attend plus de réponse. Actualisez la page.");
        }
        return q;
    }

    private void setStatus(Quote q, Quote.Status status) {
        store.quotes.set(store.quotes.indexOf(q), new Quote(q.id(), q.request(), q.artisan(), status, q.versions()));
    }

    @Override
    public synchronized void accept(String clientId, String quoteId) {
        Quote chosen = findForClient(clientId, quoteId);
        ServiceRequest r = chosen.request();
        for (Quote q : List.copyOf(store.quotes)) {
            if (q.request().equals(r)) {
                setStatus(q, q.id().equals(quoteId) ? Quote.Status.ACCEPTED : Quote.Status.REFUSED);
            }
        }
        r.setAssignedArtisan(chosen.artisan());
        r.setAcceptedQuoteTotal(chosen.current().total());
        r.setStatus(RequestStatus.QUOTE_ACCEPTED);
        store.notify(chosen.artisan().getId(), "Devis accepté", r.getClientName() + " a accepté votre devis pour « "
                + r.getTitle() + " ».");
    }

    @Override
    public synchronized void refuse(String clientId, String quoteId) {
        Quote q = findForClient(clientId, quoteId);
        setStatus(q, Quote.Status.REFUSED);
        countQuotes(q.request());
        if (q.request().getQuoteCount() == 0) {
            q.request().setStatus(RequestStatus.SENT);
        }
        store.notify(q.artisan().getId(), "Devis refusé", q.request().getClientName() + " a refusé votre devis.");
    }

    @Override
    public synchronized void proposeAmendment(String artisanId, String requestId, String label, BigDecimal amount) {
        ServiceRequest r = store.job(artisanId, requestId);
        JdbcQuoteService.checkAmendment(r, label, amount);
        List<Amendment> list = store.amendments.computeIfAbsent(requestId, k -> new ArrayList<>());
        if (list.stream().anyMatch(a -> a.status() == Amendment.Status.PENDING)) {
            throw new ServiceException("Un avenant attend déjà la réponse du client.");
        }
        list.add(new Amendment(MockStore.newId(), label.trim(), amount, Amendment.Status.PENDING, LocalDateTime.now()));
        store.notify(r.getClientId(), "Avenant à valider", "Modification de " + Formats.mad(amount) + " pour « " + r.getTitle() + " ».");
    }

    @Override
    public synchronized void decideAmendment(String clientId, String amendmentId, boolean accept) {
        for (var entry : store.amendments.entrySet()) {
            for (Amendment a : List.copyOf(entry.getValue())) {
                if (a.id().equals(amendmentId) && a.status() == Amendment.Status.PENDING) {
                    ServiceRequest r = store.requests.stream().filter(x -> x.getId().equals(entry.getKey())).findFirst().orElseThrow();
                    if (!r.getClientId().equals(clientId)) {
                        throw new ServiceException("Cette demande ne vous appartient pas.");
                    }
                    entry.getValue().set(entry.getValue().indexOf(a), new Amendment(a.id(), a.label(), a.amount(),
                            accept ? Amendment.Status.ACCEPTED : Amendment.Status.REFUSED, a.createdAt()));
                    if (accept) {
                        r.setAcceptedQuoteTotal(r.getAcceptedQuoteTotal().add(a.amount()));
                    }
                    store.notify(r.getAssignedArtisan().getId(), accept ? "Avenant accepté" : "Avenant refusé",
                            "« " + r.getTitle() + " » : " + Formats.mad(a.amount()) + ".");
                    return;
                }
            }
        }
        throw new ServiceException("Vous avez déjà répondu à cet avenant.");
    }

    @Override
    public synchronized Invoice issueInvoice(String artisanId, String requestId) {
        ServiceRequest r = store.job(artisanId, requestId);
        if (!r.getStatus().isFinished()) {
            throw new ServiceException("La facture s'émet après la validation des travaux par le client.");
        }
        return store.invoices.computeIfAbsent(requestId, k -> {
            LocalDateTime now = LocalDateTime.now();
            String number = "F-" + now.getYear() + "-" + String.format("%04d", store.invoices.size() + 1);
            store.notify(r.getClientId(), "Facture disponible", "La facture " + number + " est disponible.");
            return new Invoice(number, r.getAcceptedQuoteTotal(), now);
        });
    }
}
