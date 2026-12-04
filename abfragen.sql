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