# MUR Iscritti — Note Implementative

## Approccio

Stessa strategia di `mur_immatricolati`: `http_file` con URL CSV diretto invece del plugin CKAN.

## Risorsa scelta

`Iscritti per ateneo` — la più semplice e stabile:
- 25 anni accademici (2000–2025), con il **2009 assente** (gap anagrafico MUR)
- 4.362 righe nell'ultimo snapshot clean
- Colonne: AnnoA, AteneoNOME, AteneoCOD, SESSO, Isc

## Encoding

Il CSV è in latin-1. Specificato `encoding: "latin-1"` in dataset.yml.

## Altre risorse disponibili

Il CKAN espone 24 risorse per `iscritti`. Tra le più interessanti:
- `Iscritti per classe` — per classe di laurea (sconsigliato: API DataStore 404)
- `Iscritti per ateneo e gruppo` — per gruppo disciplinare
- `Iscritti per corso di studi` — per corso, anni più limitati (2010-2025)

Per v0 si tiene solo `Iscritti per ateneo`. Future espansioni possono aggiungere altre risorse.

## Grano, chiave e qualità

- Clean: 4.362 righe, 8 colonne, 25 anni (2000-2025; 2009 assente per gap MUR).
- Chiave: `[anno, ateneo_cod, sesso]` (0 duplicati, 0 null).
- `iscritti` va da 1 a 81.716; nessun valore null.
- `provincia`, `regione` e `macro_area` sono quelli della sede dell'ateneo
  (costanti per ateneo), non la residenza degli studenti.
- Mart `mart_iscritti_concentrazione`: 2.180 righe, chiave `[anno, ateneo_cod]`.
