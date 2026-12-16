# Note tecniche — mur_afam_istituti

## Fonte

- CKAN MUR/USTAT, risorsa `afam_istituti` (anagrafica istituti AFAM).
- Dataset di supporto (`category: support`), usato dai dataset AFAM.

## Struttura

- Clean e mart: 204 righe, 21 colonne (partizione 2025).
- `mart_afam_istituti` è la copia ordinata dell'anagrafica; i dataset AFAM
  leggono `{support.mur_afam_istituti.mart}`.

## Grano e chiave

Una riga per istituto/sede: `[cod_istituto, id_istituto, comune_sede]`
(0 duplicati, 0 null).
`cod_istituto` **non** è univoco: 6 codici hanno più sedi. I dataset AFAM fanno
join sulla coppia `(cod_istituto, comune_sede)`, aggregando l'anagrafica sulla
coppia con `MIN` (3 coppie hanno 2 righe con id diverso ma stessa geografia); non usare
il solo `cod_istituto` nel join (fan-out).

## Qualità

- Null attesi: `cap`, `indirizzo`, `web` in 38 righe; `data_chiusura` in 166;
  `annotazioni` in 135.
- `nome_istituto` è riempita con `tipo_istituto` quando la fonte è vuota.
- `cod_prov_istat` e `cod_reg_istat` sono esposti come VARCHAR dalla fonte
  (es. provincia a 2 cifre): non confrontarli direttamente con i codici ISTAT a
  3 cifre di `mur_anagrafica_atenei` senza normalizzare.

## Cautele

- I codici non presenti in anagrafica negli iscritti sono il set noto
  `59050`, `59070`, `59090`, `72391`.
