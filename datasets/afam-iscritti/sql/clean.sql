-- Clean: mur_afam_iscritti
-- Tre serie storiche (2010-2014, 2015-2019, 2020-2025) unite per nome.
-- Le serie più recenti usano SCUOLA, le precedenti SCUOLA_AGGREGAZIONE:
-- normalizzate in un'unica colonna `scuola`.

WITH iscritti_raw AS (
    SELECT
        cast_int(SPLIT_PART(r."ANNO_ACCADEMICO", '-', 1)) AS anno_accademico,
        -- Le serie 2020-2025 usano ID_STRUTTURE (rinominata da MUR il 2026-11-19),
        -- le precedenti COD_ISTITUTO.
        COALESCE(
            normalize_string(r."COD_ISTITUTO"),
            normalize_string(r."ID_STRUTTURE")
        ) AS cod_istituto,
        normalize_string(r."NOME_ISTITUTO") AS nome_istituto,
        normalize_string(r."TIPO_ISTITUTO") AS tipo_istituto,
        normalize_string(r."Area_Istituto") AS area_istituto,
        normalize_string(r."COMUNE_SEDE") AS comune_sede,
        normalize_string(r."REGIONE_ISTITUTO") AS regione,
        normalize_string(r."AREA_CORSO") AS area_corso,
        normalize_string(r."TIPO_CORSO") AS tipo_corso,
        COALESCE(
            normalize_string(r."SCUOLA"),
            normalize_string(r."SCUOLA_AGGREGAZIONE")
        ) AS scuola,
        normalize_string(r."CLASSE") AS classe,
        normalize_string(r."CORSO") AS corso,
        normalize_string(r."GENERE") AS genere,
        cast_int(r."ISCRITTI") AS iscritti
    FROM raw_input r
    WHERE cast_int(r."ISCRITTI") IS NOT NULL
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
-- La fonte contiene righe duplicate sulla stessa combinazione di dimensioni
-- (1 coppia identica e 1 coppia con valori 2/3 nel 2011): il clean aggrega al
-- grano esposto sommando gli iscritti, come fa il mart.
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
    r.area_corso,
    r.tipo_corso,
    r.scuola,
    r.classe,
    r.corso,
    r.genere,
    CAST(SUM(r.iscritti) AS INTEGER) AS iscritti
FROM iscritti_raw r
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
    r.area_corso,
    r.tipo_corso,
    r.scuola,
    r.classe,
    r.corso,
    r.genere
