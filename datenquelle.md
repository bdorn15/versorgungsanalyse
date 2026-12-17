## Zensus 2022, Bevölkerung im 100-m-Gitter

- Quelle: Statistische Ämter des Bundes und der Länder, Zensus 2022
- Lizenz: dl-de/by-2-0
- Stichtag: 15.05.2022
- Datei: Zensus2022_Bevoelkerungszahl_100m-Gitter.csv
- Download: 06.11.2026
- Trennzeichen: Semikolon
- Spalten: GITTER_ID_100m, x_mp_100m, y_mp_100m, Einwohner
- Koordinaten: Mittelpunkt der Zelle in Metern
- CRS: EPSG:3035
- Sonderzeichen: `–` bedeutet null oder auf null gesetzt
- Zellen ohne Einwohner fehlen in der Datei
- Werte sind durch die Cell-Key-Methode leicht verändert, Summen können abweichen


### Aufbereitung
- CSV in QGIS als Punkte geladen (EPSG:3035)
- Zugeschnitten auf Braunschweig (Mittelpunkt innerhalb der Stadtgrenze)
- Ergebnis: 5.081 bewohnte Zellen, 252.754 Einwohner, Abweichung zur amtlichen Zahl (252.816) rund 0,02 %
- 100-m-Quadrate in EPSG:3035 gebaut, dort ist das Gitter definiert
- Danach nach EPSG:25832 umgerechnet, Fläche je Zelle dort knapp unter 10.000 m² (Projektionsverzerrung)


## Stadtgrenze, BKG VG250

- Quelle: Bundesamt für Kartographie und Geodäsie (BKG), VG250, Stand 01.01.2026
- Datei: DE_VG250.gpkg, Layer vg250_gem
- CRS: EPSG:25832 (beim Download als UTM32s gewählt)
- Auswahl: GEN = 'Braunschweig'
- AGS 03101000, BEZ Stadt, BEM kreisfrei, GF 4 (Landfläche)
- Maßstab 1:250.000, Grenze vereinfacht, kann um einige zehn bis hundert Meter vom exakten Verlauf abweichen
- Zuordnung der Zensus-Zellen: Zelle zählt zur Stadt, wenn ihr Mittelpunkt in der Stadtgrenze liegt
- Lizenz: dl-de/by-2-0, Quellenangabe © GeoBasis-DE / BKG (2026)

## Puffer für Einrichtungen

- stadtgrenze_puffer_1000: Stadtgrenze + 1.000 m (größter Radius)
- Grund: Randeffekt. Einrichtungen knapp hinter der Stadtgrenze versorgen Einwohner am Stadtrand mit
- Nur als temporärer Layer in QGIS erzeugt, nicht gespeichert. Die Einrichtungs-Layer sind bereits darauf zugeschnitten.

## Radien (Luftlinie)

| Einrichtung | Radius | Grundlage |
|---|---|---|
| ÖPNV-Haltestelle | 400 m | Nahverkehrspläne München und Berlin (300–500 m für Bus/Tram) |
| Supermarkt | 500 m | Nahversorgungsuntersuchung Braunschweig, 2004 |
| Apotheke | 1.000 m | BBSR: bis 1.000 m in der Regel fußläufig |
| Ladesäule | 500 m | Eigene Annahme, kein allgemeiner Richtwert gefunden |

Grenzen:
- Luftlinie statt Fußweg, das Ergebnis fällt daher etwas zu günstig aus.
- ÖPNV einheitlich 400 m, ohne Unterscheidung nach Verkehrsmittel.


### Messpunkt

- Abstand gemessen vom Mittelpunkt der Zensus-Zelle (`ST_Centroid`) zur Einrichtung, Luftlinie
- Begründung: Der Zensus ordnet die Einwohner der Zelle zu, ihre genaue Lage innerhalb der Zelle ist unbekannt. Der Mittelpunkt ist dafür der neutrale Stellvertreter, der Fehler geht in beide Richtungen.
- Verworfene Alternative: Messung ab der ganzen Zelle (nächster Rand). Das vergrößert den wirksamen Radius je nach Richtung um 50–70 m und überschätzt die Versorgung systematisch.

## OSM allgemein

- Abruf über QuickOSM (Overpass API), Gebiet: Ausdehnung von stadtgrenze_puffer_1000
- QuickOSM liefert auch getaggte Eckpunkte der Gebäude, etwa Eingänge. Diese wurden über den Tag gefiltert.
- Umrechnung aller OSM-Daten von EPSG:4326 nach EPSG:25832
- Lizenz: ODbL, Quellenangabe © OpenStreetMap-Mitwirkende

## OSM Apotheken
- Abruf: 09.12.2026 über QuickOSM, Tag amenity=pharmacy
- Rohdaten: 64 Punkte, 6 Umrisse (data/raw/osm/apotheken_2026-12-09.gpkg)
- Auf Tag geprüft: keine falschen Objekte gefunden
- Umrisse mit „Punkt auf Oberfläche“ umgewandelt
- Doppelte geprüft (Sichtprüfung der Umrisse): keine gefunden
- Behalten: Stadt + 1.000 m Puffer
- Ergebnis: 63 Apotheken (58 aus Punkten, 5 aus Umrissen)

## OSM Supermärkte
- Abruf: 09.12.2026 über QuickOSM, Tag shop=supermarket
- Rohdaten: Punkte und Umrisse (data/raw/osm/supermaerkte_2026-12-09.gpkg)
- 45 Punkte ohne shop-Tag entfernt (Eckpunkte der Gebäude, z. B. Eingänge)
- Danach 72 Punkte und 53 Umrisse, Umrisse mit „Punkt auf Oberfläche“ umgewandelt
- Doppelte geprüft (schneidet, dann 20-m-Puffer): keine gefunden
- Behalten: Stadt + 1.000 m Puffer
- Ergebnis: 113 Supermärkte
- Abgrenzung: nur shop=supermarket, keine Kioske (shop=convenience)

## OSM Ladesäulen
- Abruf: 10.12.2026 über QuickOSM, Tag amenity=charging_station
- Auf Tag gefiltert, 6 private Säulen entfernt (access=private)
- Behalten: access leer, yes, customers. Leer = Annahme öffentlich
- Umrisse mit „Punkt auf Oberfläche“ umgewandelt
- Doppelte nur über „schneidet“ geprüft, keine gefunden. Nahe Punkte nicht zusammengefasst, Anzahl daher ungefähr
- Behalten: Stadt + 1.000 m Puffer
- Ergebnis: 260 Punkte

## OSM Haltestellen
- Abruf: 10.12.2026 über QuickOSM
- Tags: highway=bus_stop, public_transport=platform, railway=tram_stop/station/halt
- Nicht verwendet: public_transport=stop_position (liegt neben der Plattform)
- Rohdaten: 1.175 Punkte, 484 Linien, 36 Umrisse (Gesamt: 1.695)
- Auf Tags gefiltert, Linien und Umrisse mit „Punkt auf Oberfläche“ umgewandelt
- Doppelte nicht geprüft: mehrere Punkte pro Haltestelle sind normal, für die Versorgung ohne Einfluss
- Behalten: Stadt + 1.000 m Puffer
- Ergebnis: 1.419 Punkte

## Import nach PostGIS (Phase 2)

- Werkzeug: ogr2ogr (GDAL), Quelle data/processed/braunschweig.gpkg
- Importiert: stadtgrenze, zensus_zellen_25832, apotheken, supermaerkte, ladesaeulen, haltestellen
- M-Wert der Zensus-Geometrien entfernt (-dim XY)
- Geometriespalte geom, Primärschlüssel id, GiST-Index automatisch angelegt
- Kontrolle: Anzahlen, Einwohnersumme und Geometrie-Gültigkeit identisch mit Phase 1 (sql/01_kontrolle.sql)

## Plausibilität

### Supermärkte vs. Nahversorgungsuntersuchung Braunschweig 2004

- Referenz 2004: 82 % der Einwohner versorgt (500 m)
- Ergebnis Phase 2: 74,2 % versorgt (65.274 von 252.754 Einwohnern ohne Supermarkt im Umkreis von 500 m)
- Mögliche Ursachen der Abweichung:
  - Methode: Zellmittelpunkt im 100-m-Gitter statt vermutlich Adressen oder Baublöcke
  - Zeitstand: 2004 gegenüber OSM 2026 und Zensus 2022
  - Abgrenzung: nur `shop=supermarket`; welche Märkte 2004 als Lebensmittelmarkt gezählt wurden, ist nicht bekannt
- Bewertung: Abweichung von rund 8 Prozentpunkten ist mit diesen Unterschieden erklärbar; Sichtprüfung in QGIS steht noch aus