# Note tecniche — mur_afam_personale

## Fonte

- CKAN MUR/USTAT, due risorse: personale docente e personale ATA, unite con
  colonna `tipo_personale` (`docente` / `ATA`).
- `anno_accademico` è l'anno di inizio (a.a. 2017/18-2025/26).

## Struttura

- Raw: 18.755 righe; clean: 15.095 righe, 13 colonne, anni 2017-2025.
- Mart: `mart_afam_personale` (36 righe).

## Grano e chiave

Una riga = anno accademico × istituto × tipo di personale × qualifica × genere.
Chiave naturale: `[anno_accademico, cod_istituto, tipo_personale, qualifica, genere]`
(0 duplicati, 0 null sulla chiave).

La fonte ha più righe per la stessa combinazione di dimensioni (e per l'ATA la
`TIPOLOGIA_PERSONALE` non è esposta nella clean): il clean aggrega con
`SUM(numero)` al grano sopra, mantenendo il totale di fonte (186.807 unità).
Il calo raw→clean del 19,5% è l'effetto dell'aggregazione, non una perdita di
copertura.

## Qualità

- `nome_istituto` null in 2.789 righe (buco di fonte).
- `numero` va da 1 a 764.
- `qualifica` per i docenti corrisponde alla `TIPOLOGIA_CONTRATTUALE` della
  fonte; per l'ATA è la qualifica professionale.

## Cautele

- Il mart aggrega per anno accademico, tipo di personale e genere: non usare il
  clean per confronti tra singole qualifiche senza tenere conto della diversa
  semantica docente/ATA.
