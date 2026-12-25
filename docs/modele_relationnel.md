# Modèle relationnel

Le schéma reprend les entités visibles dans le modèle conceptuel du sujet (page 1) : `ingredient`, `focaccia`, `client`, `menu`, `marque` et `boisson`.

| Table | Rôle | Clé / relations |
|---|---|---|
| `ingredient` | Référentiel des ingrédients | `id_ingredient` |
| `focaccia` | Catalogue et prix des focaccias | `id_focaccia` |
| `comprend` | Association N:N focaccia–ingrédient, avec quantité | PK composée, deux FK |
| `marque` | Marques des boissons | `id_marque` |
| `boisson` | Boissons proposées | FK `id_marque` obligatoire |
| `menu` | Menus commercialisés | `id_menu` |
| `est_constitue` | Composition d'un menu par une focaccia | Association N:N |
| `contient` | Boissons incluses dans un menu | Association N:N |
| `client` | Informations clients | `id_client`, email unique |
| `achete` | Achat d'un menu par un client, daté | Association avec `date_achat` |

## Règles d'intégrité

- Les noms des ingrédients, focaccias, marques et boissons sont uniques.
- Les prix et quantités sont strictement positifs.
- Les clés étrangères empêchent les références orphelines.
- Les suppressions de référentiels utilisés sont restreintes ; les lignes d'association sont supprimées en cascade lorsque leur parent est supprimé.
- `client.email` est unique et obligatoire ; `code_postal` est stocké en texte pour préserver les zéros initiaux.

## Limite des données sources

Les quatre classeurs fournis contiennent les ingrédients, focaccias, marques et boissons. Ils ne contiennent aucune ligne client ou menu. Ces tables et leurs associations sont donc créées mais restent vides après l'import initial. Les quantités des associations `comprend` reprennent les quantités indiquées dans le classeur `focaccia.xlsx` ; les valeurs entre parenthèses dans la recette remplacent la quantité par défaut.
