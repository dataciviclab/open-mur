# Note tecniche — mur_crosswalk_stem

## Fonte

- CKAN MUR/USTAT, risorsa `cod_foet2013` (crosswalk classi di laurea → ISCED-F 2013).

## Struttura

- Clean: 334 righe, 10 colonne (nessun asse anno; partizione 2025).
- Mart: `mart_crosswalk_stem` (334 righe, copia ordinata per classe).

## Grano e chiave

Una riga per classe di laurea. Chiave: `[classe]` (0 duplicati, 0 null).
`tipo_corso` e la descrizione accompagnano la classificazione.

## Qualità

- Nessun valore null sulle 10 colonne.
- `area_stem` è il flag di classificazione STEM; `isced_1dgt/2dgt/3dgt` sono i
  livelli della classificazione ISCED-F con le rispettive descrizioni.

## Cautele

- Dataset di supporto puro: serve come dizionario di join per classe; non è una
  serie storica.
