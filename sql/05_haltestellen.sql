-- Einwohner ohne ÖPNV-Haltestelle im Umkreis von 400 m (Luftlinie ab Zellmittelpunkt)
-- Ergebnis 17.12.2026: 415 Zellen, 8.811 Einwohner (3,5 %)
--
-- Hinweis: Haltestellen-Duplikate (z. B. bus_stop und platform am selben Halt)
-- sind nicht bereinigt. Für NOT EXISTS ohne Einfluss, da nur zählt, ob
-- mindestens eine Haltestelle im Umkreis liegt.
SELECT COUNT(*) AS zellen, SUM(z.einwohner) AS einwohner
FROM zensus_zellen_25832 AS z
WHERE NOT EXISTS (
  SELECT 1
  FROM haltestellen AS h
  WHERE ST_DWithin(ST_Centroid(z.geom), h.geom, 400)
)