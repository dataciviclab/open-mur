# Note tecniche — mur_tasso_abbandono

## Fonte

- CKAN MUR/USTAT, risorsa `tasso_abbandono` (tasso di abbandono entro il 1° anno).
- Dataset di supporto (`category: support`).

## Struttura

- Clean e mart: 14 righe, 6 colonne (partizione 2025).
- Contenuto: a.a. 2011/12-2024/25; `anno_accademico` è l'anno iniziale
  (2011-2024), `anno_accademico_full` riporta l'a.a. completo.
- Mart: `mart_tasso_abbandono` (14 righe), aggiunge `gap_genere = tasso_f - tasso_m`.

## Grano e chiave

Una riga per anno accademico: `[anno_accademico]` (0 duplicati, 0 null).

## Qualità

- `tasso_m` 6,1-8,4; `tasso_f` 5,7-7,9; `tasso_totale` 5,9-8,1.
- `note` è null in tutte le 14 righe (la fonte non la valorizza).
- `tasso_m`/`tasso_f`/`tasso_totale` sono percentuali già normalizzate dalla
  fonte (virgola convertita in punto).

## Cautele

- `gap_genere` positivo = abbandono femminile maggiore del maschile (dipende
  dall'ordine dei fattori: verificare il segno prima di commentare).
