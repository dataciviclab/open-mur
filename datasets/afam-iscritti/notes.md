# Note tecniche — mur_afam_iscritti

## Fonte

- CKAN MUR/USTAT, tre risorse: 2010-2014, 2015-2019, 2020-2025.
- `anno_accademico` è l'anno di inizio (2025 = a.a. 2025/26).

## Struttura

- Raw: 122.583 righe; clean: 122.581 righe, 16 colonne, anni 2010-2025.
- Mart: `mart_afam_iscritti_area` (302 righe).

## Grano e chiave

Una riga = anno accademico × istituto/sede × area e tipo corso × scuola × classe × corso × genere.
Chiave naturale: `[anno_accademico, cod_istituto, comune_sede, area_corso, tipo_corso, scuola, corso, genere]`
(0 duplicati, 0 null sulla chiave).

La fonte ha righe duplicate sulla stessa combinazione di dimensioni (1 coppia
identica e 1 coppia 2011 con valori 2 e 3): il clean aggrega con `SUM(iscritti)`
al grano sopra, lasciando invariato il totale (1.151.286 iscritti).

## Qualità

- `nome_istituto` null in 12.922 righe; `classe` null in 599.
- `iscritti` va da 1 a 794.
- `cod_istituto` non univoco in anagrafica (6 codici multi-sede): il join usa
  la coppia `(cod_istituto, comune_sede)`; `comune_sede` distingue le sedi
  decentrate (es. 14597 ROMA vs MILANO, 48751 ROMA vs MILANO). I codici senza
  anagrafica sono `59050`, `59070`, `59090`, `72391` (per 7232 ROMA la regione
  viene dalla fonte, provincia e codice regione restano `N/A`).

## Cautele

- La copertura del nome è un buco della fonte (~89,5% delle righe).
- Per una lettura per istituto usare `cod_istituto`; per la geografia `regione`.
