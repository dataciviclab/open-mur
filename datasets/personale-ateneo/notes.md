# Note tecniche — mur_personale_ateneo

## Fonte

- CKAN MUR/USTAT, risorsa `personale_accademico_profilo` (personale accademico per ateneo).

## Struttura

- Clean: 27.030 righe, 10 colonne, anni 2014-2025 (un'unica partizione 2025).
- Mart: `mart_personale_per_ateneo` (8.885 righe), `mart_personale_per_grade` (48 righe).

## Grano e chiave

Una riga = anno × ateneo × grade × genere × classe di età.
Chiave: `[anno, cod_ateneo, grade, genere, classe_eta]` (0 duplicati, 0 null).

## Qualità

- Nessun valore null; `numero` va da 1 a 770.
- Nel clean sono escluse le righe con `CODICE_ATENEO = 'TTTTT'` (totale aggregato).
- `macro_area` arriva dall'anagrafica atenei (fallback `area_geo`).

## Cautele

- Nel confronto tra atenei tenere conto di `grade`, `classe_eta` e genere:
  aggregare solo per ateneo mescola livelli di carriera diversi.
