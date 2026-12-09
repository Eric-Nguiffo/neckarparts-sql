-- =========================================
-- NeckarParts GmbH: SQL-Abfragen
-- Woche 3, Tag 1: SELECT, FROM, DISTINCT, AS
-- =========================================

-- Aufgabe 1: Alle Angaben zu den Logistikdienstleistern
SELECT *
FROM dienstleister;

-- Aufgabe 2: Name und Land aller Lieferanten
SELECT name, land
FROM lieferanten;

-- Aufgabe 3: Teilenummer, Bezeichnung und Preis aller Teile
SELECT teil_nr, bezeichnung, preis_eur
FROM teile;

-- Aufgabe 4: In welche Werke wird bestellt? (ohne Dubletten)
SELECT DISTINCT werk
FROM bestellungen;

-- Aufgabe 5: Wert des Sicherheitsbestands je Teil
-- Befund: NP-0018 hat Preis 0,00 EUR -> wert_sb = 0 (Stammdatenfehler)
SELECT teil_nr, preis_eur, sicherheitsbestand,
       preis_eur * sicherheitsbestand AS wert_sb
FROM teile;

-- T1: Liefer-ID, Lieferdatum und gelieferte Menge aller Lieferungen
SELECT liefer_id, lieferdatum, gelieferte_menge
FROM lieferungen;

-- T2: Welche Warengruppen gibt es?
SELECT DISTINCT warengruppe
FROM teile;

-- T3: Kartons je Bestellung (50 Stück pro Karton)
-- Achtung: Ganzzahl-Division schneidet ab (10 / 50 = 0, 60 / 50 = 1)
SELECT bestell_id, menge, menge / 50 AS kartons
FROM bestellungen;

-- T3b: Kartons exakt und logistisch aufgerundet (50 Stk. pro Karton)
SELECT bestell_id,
       menge,
       menge / 50.0        AS kartons_exakt,
       (menge + 49) / 50 AS kartons_benoetigt
FROM bestellungen;


-- =========================================
-- Woche 3, Tag 2: WHERE, AND, OR, IN, BETWEEN
-- =========================================

-- W1: Alle Bestellungen für das Werk Stuttgart (481 Zeilen)
SELECT bestell_id, teil_nr, menge, werk
FROM bestellungen
WHERE werk = 'Stuttgart';

-- W2: Welche Teile kosten mehr als 50 EUR? (21 Zeilen)
SELECT teil_nr, bezeichnung, preis_eur
FROM teile
WHERE preis_eur > 50;

-- W3: Alle Lieferungen mit Reklamation (65 Zeilen)
-- reklamation ist ein Kennzeichen: 1 = Reklamation, 0 = keine
SELECT liefer_id, reklamation, reklamationsgrund
FROM lieferungen
WHERE reklamation = 1;

-- W4: Bestellungen für Heilbronn ab 500 Stück (55 Zeilen)
SELECT bestell_id, menge, werk
FROM bestellungen
WHERE werk = 'Heilbronn' AND menge >= 500;

-- W5: Lieferanten aus Polen oder Tschechien (4 Zeilen)
SELECT lieferant_id, land
FROM lieferanten
WHERE land IN ('Polen', 'Tschechien');

-- W6: Bestellungen im März 2026 (119 Zeilen)
SELECT bestell_id, bestelldatum
FROM bestellungen
WHERE bestelldatum BETWEEN '2026-03-01' AND '2026-03-31';

-- W7: Plausibilitätscheck – Lieferungen mit Menge 0 oder weniger (1 Zeile)
-- Befund: Lieferung 902 hat gelieferte_menge = -200
-- Mögliche Ursache: Erfassungsfehler (Vorzeichen) oder falsch gebuchte Retoure
SELECT liefer_id, gelieferte_menge
FROM lieferungen
WHERE gelieferte_menge <= 0;

-- W8: Teile der Warengruppen Elektronik oder Guss über 50 EUR (17 Zeilen)
-- IN fasst beide Warengruppen zusammen -> keine Klammer-Falle mit AND/OR
SELECT bezeichnung, warengruppe, preis_eur
FROM teile
WHERE warengruppe IN ('Elektronik', 'Guss') AND preis_eur > 50;

-- =========================================
-- Woche 3, Tag 3: ORDER BY, LIMIT
-- =========================================

-- O1: Die 10 teuersten Teile
SELECT teil_nr, bezeichnung, preis_eur
FROM teile
ORDER BY preis_eur DESC
LIMIT 10;

-- O2: Die 5 größten Bestellungen für Stuttgart
-- Tiebreaker: bei gleicher Menge die neueste Bestellung zuerst
SELECT werk, menge, bestell_id, bestelldatum
FROM bestellungen
WHERE werk = 'Stuttgart'
ORDER BY menge DESC, bestelldatum DESC
LIMIT 5;

-- O3: Alle Lieferanten alphabetisch
SELECT lieferant_id, name, land
FROM lieferanten
ORDER BY name ASC;

-- O4: Top 5 Teile nach Wert des Sicherheitsbestands
-- ROUND(..., 2) beseitigt Floating-Point-Rundungsreste
SELECT teil_nr, preis_eur, sicherheitsbestand,
       ROUND(preis_eur * sicherheitsbestand, 2) AS wert_sb
FROM teile
ORDER BY wert_sb DESC
LIMIT 5;

-- O5: Die 3 Lieferanten mit der längsten Zusammenarbeit
-- "am längsten" = frühestes Startjahr = ASC
SELECT lieferant_id, name, seit_jahr
FROM lieferanten
ORDER BY seit_jahr ASC
LIMIT 3;

-- O6: Die 5 neuesten reklamierten Lieferungen
-- "neueste" = spätestes Datum = DESC
SELECT liefer_id, lieferdatum, reklamationsgrund
FROM lieferungen
WHERE reklamation = 1
ORDER BY lieferdatum DESC
LIMIT 5;