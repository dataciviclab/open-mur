# Note tecniche — mur_interventi

## Fonte

- CKAN MUR/USTAT, risorsa annuale `{year}-contribuzione-e-interventi-atenei`
  ("Numero interventi atenei").
- Lettura dal CSV diretto (`prefer_datastore: false`), delimitatore `;`,
  encoding `cp1252`.

## Struttura

- 10 partizioni: 2016-2025 (anno finale dell'a.a.); contenuto `anno_accademico`
  2015-2024 (anno di inizio).
- Clean: 25.672 righe, 13 colonne.
- Mart: `mart_interventi_per_ateneo` (980 righe), `mart_interventi_per_tipo` (264 righe).

## Grano e chiave

Una riga = anno accademico × ateneo × codice intervento.
Chiave: `[anno_accademico, cod_ateneo, codice_intervento]` (0 duplicati, 0 null).

## Qualità

- Nessun valore null nel clean.
- `totale` = laurea + laurea_extra_ue + dottorato + specializzazione + master;
  va da -20 a 29.000, con 81 righe negative (rettifiche di fonte).
- Il 2020 è completo (>2.000 righe) perché si legge il CSV diretto: il
  DataStore MUR su quell'anno restituiva ~1.250 righe contro ~2.530 del CSV.

## Cautele

- La partizione è l'anno finale dell'a.a., `anno_accademico` è l'anno iniziale.
- Non sommare interventi (numero di iniziative) ed esoneri (studenti): unità
  di misura diverse.
