# Note tecniche — mur_afam_diplomati

## Fonte

- CKAN MUR/USTAT (`https://dati-ustat.mur.gov.it/api/3/action`), due risorse:
  serie 2010-2019 e serie 2020-2025, unite per nome colonna.
- `anno` è l'anno solare di conseguimento del diploma accademico.
- `SCUOLA` / `SCUOLA_AGGREGAZIONE` e `COD_ISTITUTO` / `ID_STRUTTURE` sono
  normalizzati in `scuola` e `cod_istituto`.

## Struttura

- Clean: 65.703 righe, 16 colonne, anni 2010-2025 (un'unica partizione 2025).
- Mart: `mart_afam_diplomati_area` (284 righe).

## Grano e chiave

Una riga = anno × istituto/sede × area e tipo corso × scuola × classe × corso × genere.
Chiave naturale: `[anno, cod_istituto, comune_sede, area_corso, tipo_corso, scuola, corso, genere]`
(0 duplicati, 0 null sulla chiave).

## Qualità

- `nome_istituto` null in 9.849 righe e `classe` null in 23.158 (buchi della fonte).
- `diplomati` va da 1 a 215.
- `cod_istituto` non è univoco nell'anagrafica AFAM (6 codici con più sedi): il
  join usa la coppia `(cod_istituto, comune_sede)`; `regione`, `cod_reg_istat` e
  `provincia` arrivano dall'anagrafica (per i codici assenti resta la regione
  della fonte e provincia/codice regione sono `N/A`).
- `comune_sede` distingue le sedi decentrate dello stesso codice (es. 14597
  ROMA vs MILANO, 48751 ROMA vs MILANO).
- I codici senza anagrafica sono il set noto `59050`, `59070`, `59090`, `72391`.

## Cautele

- Non sommare diplomati e iscritti: sono coorti e unità temporali diverse
  (anno solare vs anno accademico).
- Per analisi per istituto considerare la copertura dell'anagrafica AFAM.
