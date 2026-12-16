# Note tecniche — mur_offerta_formativa

## Fonte

- CKAN MUR/USTAT, risorsa `offerta_formativa` (elenco corsi di laurea per ateneo).
- Dataset di supporto (`category: support`).

## Struttura

- Raw: 5.228 righe; clean: 5.204 righe, 9 colonne (24 duplicati esatti rimossi con `DISTINCT`).
- Contenuto: anno 2020 (partizione 2025).
- Mart: `mart_offerta_per_ateneo` (3.906 righe), `mart_offerta_per_area` (1 riga).

## Grano e chiave

Una riga = anno × ateneo × classe × corso × sede (comune/provincia) × lingua.
Chiave: `[anno, ateneo_cod, classe, corso, sede_comune, sede_provincia, lingua]`
(0 duplicati, 0 null sulla chiave).
`lingua` è null in 4.418 righe (buco di fonte) ed è parte della chiave perché
lo stesso corso può comparire con lingue diverse.

## Qualità

- `lingua` valorizzata solo per una minoranza dei corsi: `inglese` 490,
  `italiano, inglese` 279, altre combinazioni 17; null 4.418.
- Nel mart `mart_offerta_per_area` `corsi_in_inglese` conta i corsi con
  `LOWER(lingua) = 'inglese'` (490, 9,4%); i corsi bilingui italiano/inglese
  non sono inclusi in questo conteggio.
- `n_corsi` nel mart per ateneo usa `COUNT(*)` dopo la deduplicazione del clean.

## Cautele

- La fonte ha duplicati esatti sulla stessa chiave: non usarne il conteggio
  grezzo senza il clean deduplicato.
- `anno` nel clean è l'anno iniziale dell'a.a. (2020): verificare la
  corrispondenza con la partizione 2025 prima di join temporali.
