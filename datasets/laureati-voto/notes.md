# Note tecniche — mur_laureati_voto

## Fonte

- CKAN MUR/USTAT, risorsa `laureati_voto` (laureati per voto di laurea).

## Struttura

- Clean: 2.841 righe, 9 colonne, anni 2022-2024 (un'unica partizione 2025).
- Mart: `mart_laureati_per_voto` (36 righe), `mart_voto_per_ateneo` (1.438 righe).

## Grano e chiave

Una riga = anno × ateneo × classe di voto × genere.
Chiave: `[anno, cod_ateneo, classe_voto, genere]` (0 duplicati, 0 null).

## Qualità

- Nessun valore null; `laureati` va da 1 a 4.799.
- Nel clean sono escluse le righe con `AteneoCOD = 'TTTTT'` (totale aggregato
  della fonte) e i valori di laureati non numerici o negativi.
- `macro_area` arriva dall'anagrafica atenei; `regione` e `area_geo` dalla fonte.

## Cautele

- `voto_ponderato_sum`/`voto_ponderato_den` nel mart sono un proxy con pesi
  fissi per classe di voto, non la media esatta dei voti.
- Le classi di voto sono fasce della fonte: non confrontare anni con fasce
  diverse senza verificare la copertura.
