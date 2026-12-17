-- Einwohner ohne Apotheke im Umkreis von 1000 m (Luftlinie ab Zellmittelpunkt)
-- Ergebnis 17.12.2026: 1041 Zellen, 28616 Einwohner (11,3 %)
SELECT COUNT(*) AS zellen, SUM(z.einwohner) AS einwohner
FROM zensus_zellen_25832 AS z
WHERE NOT EXISTS (
  SELECT 1
  FROM apotheken AS a
  WHERE ST_DWithin(ST_Centroid(z.geom), a.geom, 1000)
);