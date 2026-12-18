# Portail opérateur

Espace de pilotage de la plateforme : indicateurs clés, graphiques, filtres avancés et exports de documents.
Les chiffres viennent de la base MySQL : `JdbcAnalyticsService` renvoie une ligne (`OpsRecord`) par demande de
service, relue à chaque ouverture d'une page. En mode démonstration, `OpsDataset` génère des données fictives.

## Accès

```bash
mvn javafx:run
```

Se connecter avec `operateur@fixi.ma` (mot de passe `fixi1234`, créé par `db/seed_iteration3.sql`).
Avec `FIXI_MODE=demo`, l'application utilise des données fictives, sans base.

Pour des graphiques bien remplis, `db/seed_historique.sql` (facultatif) ajoute 600 demandes **fictives** sur deux ans,
reconnaissables à leur référence `H-…`. L'en-tête du fichier indique comment les supprimer.

## Écrans

| Menu | Contenu |
|---|---|
| Vue d'ensemble | période (7 j, 30 j, 90 j, 12 mois), ville, métier, filtres avancés ; 6 indicateurs comparés à la période précédente avec mini-courbe ; évolution des demandes, répartition par statut, volume d'affaires, demandes par métier, entonnoir de conversion, performance par ville |
| Interventions | panneau de filtres avancés (dates, recherche, villes, métiers, statuts, urgence, type de client, montant, note, artisans vérifiés), synthèse, tableau trié, fiche détaillée (double-clic), export CSV / PDF |
| Exports | périmètre (filtres courants), 4 modèles de documents en PDF ou CSV, historique de la session |

Les filtres sont partagés entre les trois pages. Sous 1000 px de largeur utile, la vue d'ensemble passe sur
2 colonnes et le panneau de filtres des interventions s'ouvre en dialogue.

## Exports

- **CSV** : séparateur `;`, BOM UTF-8, décimales françaises — s'ouvre directement dans Excel.
- **PDF** : A4 portrait, pages mises en page avec les composants de l'application puis assemblées par
  `PdfWriter` (sans dépendance ajoutée). La liste des interventions en PDF est limitée à 300 lignes (le CSV
  contient tout).

## Code

| Paquet | Rôle |
|---|---|
| `ma.fixi.view.operator` | données, filtre, calculs, exports, panneau de filtres |
| `ma.fixi.view.chart` | courbes, histogramme, barres classées, barre segmentée, entonnoir, mini-courbes |
| `ma.fixi.controller.Ops*Controller` | les trois pages |

Couleurs des graphiques : violet Fixi puis orange, turquoise, jaune, rose (ordre fixe), palette vérifiée
pour le contraste et le daltonisme.
