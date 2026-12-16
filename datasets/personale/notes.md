# Note tecniche — mur_personale

## Fonte

- CKAN MUR/USTAT, risorsa `personale_genere_qualifica` (personale per genere e qualifica).

## Struttura

- Clean: 314 righe, 5 colonne, anni 1997-2025 (un'unica partizione 2025).
- Mart: `mart_personale_distribuzione` (128 righe).

## Grano e chiave

Una riga = anno × genere × codice qualifica × descrizione qualifica.
Chiave: `[anno, genere, codice_qualifica, desc_qualifica]` (0 duplicati, 0 null).

## Qualità

- Nessun valore null; `numero` va da 2 a 17.241.
- Lo stesso `codice_qualifica` può avere più `desc_qualifica` nello stesso anno
  (es. `3RTD` con contratti L. 230/2005 e L. 240/2010): la chiave include la
  descrizione per non collassare qualifiche distinte.
- Il mart aggrega per anno e codice qualifica, sommando le descrizioni.

## Cautele

- Le descrizioni delle qualifiche cambiano nel tempo (riforme contrattuali):
  per serie storiche verificare la mappa codice → descrizione anno per anno.
