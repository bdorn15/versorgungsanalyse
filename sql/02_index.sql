-- Räumliche Indizes
-- ogr2ogr legt beim Import automatisch einen GiST-Index auf geom an.
-- Prüfung, erwartet: 6 Zeilen
SELECT tablename, indexname
FROM pg_indexes
WHERE schemaname = 'public' AND indexdef LIKE '%gist%';

-- Statistiken für den Query-Planer nach dem Import aktualisieren
ANALYZE;