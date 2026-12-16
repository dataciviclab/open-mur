-- Clean: mur_afam_personale
-- Due fonti (docente, ATA) unite con inject_column `tipo_personale`.
-- Le due fonti hanno misure e qualifiche diverse:
--   docente -> TIPOLOGIA_CONTRATTUALE + PERS_DOCENTE
--   ATA     -> QUALIFICA + PERSONALE_TA
-- Normalizzate in `qualifica` e `numero`.

WITH personale_raw AS (
    SELECT
        cast_int(SPLIT_PART(r."ANNO_ACCADEMICO", '-', 1)) AS anno_accademico,
        -- Le due fonti coprono 2017/18-2025/26 e dal 2026-11-19 usano
        -- ID_STRUTTURE (prima COD_ISTITUTO).
        normalize_string(r."ID_STRUTTURE") AS cod_istituto,
        normalize_string(r."NOME_ISTITUTO") AS nome_istituto,
        normalize_string(r."TIPO_ISTITUTO") AS tipo_istituto,
        normalize_string(r."AREA_ISTITUTO") AS area_istituto,
        normalize_string(r."COMUNE_SEDE") AS comune_sede,
        normalize_string(r."REGIONE_ISTITUTO") AS regione,
        normalize_string(tipo_personale) AS tipo_personale,
        COALESCE(
            normalize_string(r."TIPOLOGIA_CONTRATTUALE"),
            normalize_string(r."QUALIFICA")
        ) AS qualifica,
        -- Per i docenti TIPOLOGIA_CONTRATTUALE coincide con qualifica; per
        -- l'ATA preserva il tipo di contratto (prima collassato nella SUM).
        COALESCE(
            normalize_string(r."TIPOLOGIA_CONTRATTUALE"),
            normalize_string(r."TIPOLOGIA_PERSONALE")
        ) AS tipologia_personale,
        normalize_string(r."GENERE") AS genere,
        COALESCE(
            cast_int(r."PERS_DOCENTE"),
            cast_int(r."PERSONALE_TA")
        ) AS numero
    FROM raw_input r
    WHERE COALESCE(
        cast_int(r."PERS_DOCENTE"),
        cast_int(r."PERSONALE_TA")
    ) IS NOT NULL
),
-- cod_istituto non è univoco nella fonte (6 codici con più sedi): il join
-- usa la coppia (cod_istituto, comune_sede) per evitare fan-out e geografie
-- incoerenti. L'anagrafica ha 3 coppie con 2 righe (stessi valori geo):
-- si aggrega con MIN sulla coppia.
anagrafica AS (
    SELECT
        cod_istituto,
        comune_sede,
        MIN(cod_reg_istat) AS cod_reg_istat,
        MIN(regione) AS regione,
        MIN(provincia) AS provincia
    FROM read_parquet('{support.mur_afam_istituti.mart}')
    GROUP BY cod_istituto, comune_sede
)
-- La fonte docente ha più righe per la stessa combinazione di dimensioni:
-- il clean aggrega al grano esposto sommando il numero, come fa il mart.
-- Per l'ATA la TIPOLOGIA_PERSONALE è esposta in `tipologia_personale`.
SELECT
    r.anno_accademico,
    r.cod_istituto,
    r.nome_istituto,
    r.tipo_istituto,
    r.area_istituto,
    r.comune_sede,
    COALESCE(a.regione, r.regione, 'N/A') AS regione,
    COALESCE(a.cod_reg_istat, 'N/A') AS cod_reg_istat,
    COALESCE(a.provincia, 'N/A') AS provincia,
    r.tipo_personale,
    r.qualifica,
    r.tipologia_personale,
    r.genere,
    CAST(SUM(r.numero) AS INTEGER) AS numero
FROM personale_raw r
LEFT JOIN anagrafica a
    ON r.cod_istituto = a.cod_istituto
   AND r.comune_sede = a.comune_sede
GROUP BY
    r.anno_accademico,
    r.cod_istituto,
    r.nome_istituto,
    r.tipo_istituto,
    r.area_istituto,
    r.comune_sede,
    COALESCE(a.regione, r.regione, 'N/A'),
    COALESCE(a.cod_reg_istat, 'N/A'),
    COALESCE(a.provincia, 'N/A'),
    r.tipo_personale,
    r.qualifica,
    r.tipologia_personale,
    r.genere
