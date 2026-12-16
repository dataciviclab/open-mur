# Note tecniche — mur_immatricolati

## Portale CKAN

- URL base API: `https://dati-ustat.mur.gov.it/api/3/action`
- Redirect HTTP → HTTPS
- Dataset contiene 20 risorse (CSV + 1 XLSX informativo)
- Encoding: latin-1 (ISO-8859-1)

## Perimetro v0

Risorse selezionate:
- **ateneo**: immatricolati per ateneo, sesso (4.811 righe, 28 anni × ~86 atenei × 2 sessi)
- **gruppo**: immatricolati per gruppo disciplinare, sesso (840 righe)
- **classe**: immatricolati per classe di laurea, sesso (3.233 righe)

## Estensioni future

- Aggiungere risorse per: anno di nascita, residenza, tipo diploma, voto
- Aggiungere risorse internazionali (paese, ateneo, classe)
- Arricchire atenei con regione/provincia (da COD ateneo → lookup MUR)

## Grano, chiave e qualità

- Clean: 3.233 righe, 5 colonne, anni 1998-2025.
- Chiave: `[anno, classe_cod, classe_nome, sesso]` (0 duplicati, 0 null).
  `classe_nome` è necessaria perché lo stesso codice (es. `L-39`, `LMG/01`)
  compare con due denominazioni in alcuni anni.
- `immatricolati` va da 1 a 154.942; nessun valore null.
- Mart `mart_immatricolati_area`: 1.638 righe, chiave `[anno, classe_cod]`.
