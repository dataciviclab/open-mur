# Note tecniche — mur_formazione_post_laurea

## Fonte

- CKAN MUR/USTAT, due risorse: dottorati di ricerca e master di I livello,
  unite con `livello` (`dottorato` / `master_I`).
- `anno_accademico` è l'anno iniziale estratto da `AnnoA`.

## Struttura

- Clean: 3.381 righe, 9 colonne, anni 2015-2024 (partizione 2025).
- Mart: `mart_post_laurea_area` (100 righe).

## Grano e chiave

Una riga = anno accademico × ateneo × livello × tipo corso × sesso.
Chiave: `[anno_accademico, ateneo_cod, livello, tipo_corso, sesso]`
(0 duplicati, 0 null).

## Qualità

- Nessun valore null; `iscritti` va da 1 a 20.731.
- Nel clean sono scartate le righe con `Isc` non numerico o negativo.
- `macro_area`/`regione` arrivano dall'anagrafica atenei (fallback `N/A`).

## Cautele

- Dottorati e master sono livelli con bacini e durate diverse: non sommarli
  senza dichiarare il perimetro.
