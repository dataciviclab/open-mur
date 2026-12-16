# Note tecniche — mur_laureati

## Fonte

- CKAN MUR/USTAT, risorsa `laureati_ateneo` (laureati per ateneo e sesso).

## Struttura

- Clean: 4.283 righe, 8 colonne, anni 2001-2025 (un'unica partizione 2025).
- Mart: `mart_laureati_efficienza` (2.146 righe).

## Grano e chiave

Una riga = anno × ateneo × sesso. Chiave: `[anno, ateneo_cod, sesso]`
(0 duplicati, 0 null).

## Qualità

- Nessun valore null; `laureati` va da 1 a 16.045.
- `macro_area`, `provincia` e `regione` sono quelle della **sede
  dell'ateneo** (costanti per ateneo), non della residenza dello studente.

## Cautele

- Per join su dati di studenti usare `ateneo_cod`, non `provincia`.
- La serie 2001-2025 include il 2009 (a differenza di `mur_iscritti`, dove il
  2009 è un gap della fonte).
