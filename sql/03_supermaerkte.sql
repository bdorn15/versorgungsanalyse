-- Einwohner ohne Supermarkt im Umkreis von 500 m (Luftlinie ab Zellmittelpunkt)
-- Ergebnis 17.12.2026: 2138 Zellen, 65.274 Einwohner (25,8 %)
--
-- Vergleich: Die Nahversorgungsuntersuchung Braunschweig (2004) nennt 82 %
-- versorgte Einwohner, hier sind es 74,2 %. Mögliche Ursachen:
--   - Methode: Zellmittelpunkt im 100-m-Gitter statt (vermutlich) Adressen/Baublöcke
--   - Zeit: Stand 2004 gegenüber OSM 2026 und Zensus 2022
--   - Abgrenzung: nur shop=supermarket; was 2004 als Lebensmittelmarkt
--     gezählt wurde, ist nicht bekannt

SELECT COUNT(*) AS zellen, SUM(z.einwohner) AS einwohner
FROM zensus_zellen_25832 AS z
WHERE NOT EXISTS (
  SELECT 1
  FROM supermaerkte AS s
  WHERE ST_DWithin(ST_Centroid(z.geom), s.geom, 500)
);