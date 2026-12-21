SELECT
    cast_int(SUBSTR(AnnoA, 1, 4)) AS anno,
    CAST(ClasseNUMERO AS VARCHAR) AS classe_cod,
    CAST(ClasseNOME AS VARCHAR) AS classe_nome,
    CAST(Sesso AS VARCHAR) AS sesso,
    cast_int(Immatricolati) AS immatricolati
FROM raw_input
WHERE
    cast_int(SUBSTR(AnnoA, 1, 4)) IS NOT NULL
    AND cast_int(Immatricolati) IS NOT NULL
    AND Immatricolati >= 0
