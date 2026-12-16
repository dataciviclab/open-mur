# Note tecniche — mur_afam_personale

## Fonte

- CKAN MUR/USTAT, due risorse: personale docente e personale ATA, unite con
  colonna `tipo_personale` (`docente` / `ATA`).
- `anno_accademico` è l'anno di inizio (a.a. 2017/18-2025/26).

## Struttura

- Raw: 18.755 righe (docente 7.816 + ATA 10.939); clean: 17.781 righe, 14
  colonne, anni 2017-2025.
- Mart: `mart_afam_personale` (36 righe).

## Grano e chiave

Una riga = anno accademico × istituto/sede × tipo di personale × qualifica ×
genere × tipologia personale.
Chiave naturale: `[anno_accademico, cod_istituto, tipo_personale, qualifica,
genere, tipologia_personale]` (0 duplicati, 0 null sulla chiave).

`tipologia_personale` preserva il tipo di contratto della fonte: per l'ATA è
`TIPOLOGIA_PERSONALE` (tempo indeterminato/determinato/collaboratore a
contratto), per i docenti coincide con `qualifica` (`TIPOLOGIA_CONTRATTUALE`).
La fonte docente ha più righe per la stessa combinazione di dimensioni: il
clean aggrega con `SUM(numero)` al grano sopra, mantenendo il totale di fonte
(186.807 unità). Il calo raw→clean del 5,2% (974 righe) è l'effetto
dell'aggregazione sulla fonte docente, non una perdita di copertura.

## Qualità

- `nome_istituto` null in 3.317 righe (buco di fonte).
- `numero` va da 1 a 764.
- `qualifica` per i docenti corrisponde alla `TIPOLOGIA_CONTRATTUALE` della
  fonte; per l'ATA è la qualifica professionale.
- Geografia: join su `(cod_istituto, comune_sede)` come gli altri dataset AFAM;
  le sedi decentrate (es. 14597 ROMA, 48751 MILANO) hanno regione e provincia
  coerenti con `comune_sede`.

## Cautele

- Il mart aggrega per anno accademico, tipo di personale e genere: non usare il
  clean per confronti tra singole qualifiche senza tenere conto della diversa
  semantica docente/ATA.
