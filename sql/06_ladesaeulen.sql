-- Einwohner ohne Ladesäule im Umkreis von 500 m (Luftlinie ab Zellmittelpunkt)
-- Ergebnis 17.12.2026: 1827 Zellen, 55.913 Einwohner (22,1 %)
--
-- Hinweis: Anzahl der Ladesäulen (260) ist ungefähr, Duplikate nur über
-- "schneidet" geprüft (siehe datenquellen.md). Radius 500 m ist eigene Annahme.
SELECT COUNT(*) AS zellen, SUM(z.einwohner) AS einwohner
FROM zensus_zellen_25832 AS z
WHERE NOT EXISTS (
  SELECT 1
  FROM ladesaeulen AS l
  WHERE ST_DWithin(ST_Centroid(z.geom), l.geom, 500)
);