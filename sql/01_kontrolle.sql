-- Kontrolle nach Import
-- Erwartet: 63 / 113 / 260 / 1419
SELECT COUNT(*) AS apotheken FROM apotheken;
SELECT COUNT(*) AS supermaerkte FROM supermaerkte;
SELECT COUNT(*) AS ladesaeulen FROM ladesaeulen;
SELECT COUNT(*) AS haltestellen FROM haltestellen;

-- Erwartet: 5081 | 5081 | 252754
SELECT COUNT(*) AS zellen, COUNT(einwohner) AS mit_wert, SUM(einwohner) AS einwohner
FROM zensus_zellen_25832;

-- Erwartet: 0 | 0
SELECT COUNT(*) AS ungueltig_zellen FROM zensus_zellen_25832 WHERE NOT ST_IsValid(geom);
SELECT COUNT(*) AS ungueltig_grenze FROM stadtgrenze WHERE NOT ST_IsValid(geom);