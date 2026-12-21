SELECT
    cast_int("ANNO") AS anno,
    CAST("GENERE" AS VARCHAR) AS genere,
    CAST("COD_QUALIFICA" AS VARCHAR) AS codice_qualifica,
    CAST("DESC_QUALIFICA" AS VARCHAR) AS desc_qualifica,
    cast_int("N_PERS_DR") AS numero
FROM raw_input
WHERE
    cast_int("ANNO") IS NOT NULL
    AND cast_int("N_PERS_DR") IS NOT NULL
