# Note tecniche — mur_esoneri

## Fonte

- CKAN MUR/USTAT, risorse annuali `{year}-contribuzione-e-interventi-atenei`
  ("Esonero totale atenei" e "Esonero parziale atenei"), unite con
  `tipo_esonero` (`totale` / `parziale`).
- Lettura dal CSV diretto (`prefer_datastore: false`), delimitatore `;`,
  encoding `cp1252`.

## Struttura

- 10 partizioni: 2016-2025 (anno finale dell'a.a.); contenuto `anno_accademico`
  2015-2024 (anno di inizio, es. partizione 2025 = a.a. 2024/25).
- Clean: 12.108 righe, 13 colonne.
- Mart: `mart_esoneri_per_ateneo` (1.960 righe), `mart_esoneri_per_causa` (140 righe).

## Grano e chiave

Una riga = anno accademico × ateneo × tipo esonero × codice esonero.
Chiave: `[anno_accademico, cod_ateneo, tipo_esonero, codice_esonero]`
(0 duplicati, 0 null).

## Qualità

- Nessun valore null nel clean.
- `totale` = laurea + dottorato + specializzazione + master; va da -12 a 34.616.
  In 82 righe il totale è negativo (rettifiche della fonte): non filtrare via
  queste righe senza motivo.
- `cod_ateneo` è normalizzato a intero per allinearsi all'anagrafica atenei.
- `macro_area`/`regione` arrivano dall'anagrafica atenei (fallback `N/A`).

## Cautele

- La partizione è l'anno finale dell'a.a., mentre `anno_accademico` è l'anno
  iniziale: non confrontare direttamente i due campi.
