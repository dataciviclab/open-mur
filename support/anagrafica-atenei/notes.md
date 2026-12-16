# Note tecniche — mur_anagrafica_atenei

## Fonte

- CKAN MUR/USTAT, risorsa `atenei` (anagrafica atenei italiani).
- Dataset di supporto (`category: support`), letto dai dataset MUR per
  arricchire regione, macro_area e provincia.

## Struttura

- Clean e mart: 112 righe, 12 colonne (partizione 2025).
- `mart_anagrafica_atenei` è la copia ordinata dell'anagrafica.

## Grano e chiave

Una riga per ateneo: `[cod_ateneo]` (0 duplicati, 0 null).

## Qualità

- `citta` null in 11 righe; nessun altro null.
- Lookup statico provincia MUR → sigla + codice ISTAT a 3 cifre (112 tuple:
  110 province + 2 alias AOSTA/BOLZANO); le tuple non mappate restano con
  `sigla_provincia`/`cod_provincia_istat` null.
- `provincia` è la provincia della **sede dell'ateneo**, costante per ateneo:
  non usarla come chiave di join su dati di studenti (usare `cod_ateneo`).

## Cautele

- Per la geografia usare `regione` o `macro_area`; per i join `cod_ateneo`.
