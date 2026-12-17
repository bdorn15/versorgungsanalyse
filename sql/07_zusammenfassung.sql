-- Einwohner ohne Versorgung je Kategorie, absolut und in Prozent
-- Radien: Apotheke 1000 m, Supermarkt 500 m, Ladesäule 500 m, Haltestelle 400 m
-- Ergebnis 17.12.2026: identisch mit 03–06 (Kontrolle bestanden)
-- Tipp: in psql vorher \x für untereinander stehende Ausgabe

WITH zellen AS (
  SELECT z.einwohner,
         EXISTS (SELECT 1 FROM apotheken AS a
                 WHERE ST_DWithin(ST_Centroid(z.geom), a.geom, 1000)) AS apotheke,
         EXISTS (SELECT 1 FROM supermaerkte AS s
                 WHERE ST_DWithin(ST_Centroid(z.geom), s.geom, 500)) AS supermarkt,
         EXISTS (SELECT 1 FROM ladesaeulen AS l
                 WHERE ST_DWithin(ST_Centroid(z.geom), l.geom, 500)) AS ladesaeule,
         EXISTS (SELECT 1 FROM haltestellen AS h
                 WHERE ST_DWithin(ST_Centroid(z.geom), h.geom, 400)) AS haltestelle
  FROM zensus_zellen_25832 AS z
)
SELECT
  SUM(einwohner) FILTER (WHERE NOT apotheke)    AS ohne_apotheke,
  ROUND(100.0 * SUM(einwohner) FILTER (WHERE NOT apotheke)    / SUM(einwohner), 1) AS pct_apotheke,
  SUM(einwohner) FILTER (WHERE NOT supermarkt)  AS ohne_supermarkt,
  ROUND(100.0 * SUM(einwohner) FILTER (WHERE NOT supermarkt)  / SUM(einwohner), 1) AS pct_supermarkt,
  SUM(einwohner) FILTER (WHERE NOT ladesaeule)  AS ohne_ladesaeule,
  ROUND(100.0 * SUM(einwohner) FILTER (WHERE NOT ladesaeule)  / SUM(einwohner), 1) AS pct_ladesaeule,
  SUM(einwohner) FILTER (WHERE NOT haltestelle) AS ohne_haltestelle,
  ROUND(100.0 * SUM(einwohner) FILTER (WHERE NOT haltestelle) / SUM(einwohner), 1) AS pct_haltestelle
FROM zellen;