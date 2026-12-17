-- View: eine Zeile pro Zensus-Zelle mit Versorgung je Kategorie (true = versorgt)
-- Radien: Apotheke 1000 m, Supermarkt 500 m, Ladesäule 500 m, Haltestelle 400 m
-- Für QGIS: Primärschlüssel id, Geometrie geom
DROP VIEW IF EXISTS zellen_versorgung;
CREATE VIEW zellen_versorgung AS
SELECT z.id,
       z.einwohner,
       EXISTS (SELECT 1 FROM apotheken AS a
               WHERE ST_DWithin(ST_Centroid(z.geom), a.geom, 1000)) AS apotheke,
       EXISTS (SELECT 1 FROM supermaerkte AS s
               WHERE ST_DWithin(ST_Centroid(z.geom), s.geom, 500)) AS supermarkt,
       EXISTS (SELECT 1 FROM ladesaeulen AS l
               WHERE ST_DWithin(ST_Centroid(z.geom), l.geom, 500)) AS ladesaeule,
       EXISTS (SELECT 1 FROM haltestellen AS h
               WHERE ST_DWithin(ST_Centroid(z.geom), h.geom, 400)) AS haltestelle,
       z.geom
FROM zensus_zellen_25832 AS z;

-- Einwohner nach Anzahl fehlender Kategorien
-- Ergebnis 17.12.2026: 0: 160.790 | 1: 44.814 | 2: 28.374 | 3: 18.052 | 4: 724
WITH f AS (
  SELECT einwohner,
         (NOT apotheke)::int + (NOT supermarkt)::int
       + (NOT ladesaeule)::int + (NOT haltestelle)::int AS fehlend
  FROM zellen_versorgung
)
SELECT fehlend, COUNT(*) AS zellen, SUM(einwohner) AS einwohner
FROM f
GROUP BY fehlend
ORDER BY fehlend;