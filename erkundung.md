# Erkundung der Datenbank neckarparts.db

## 1. Anzahl Zeilen
- lieferanten: 25
- teile: 70
- bestellungen: 1500

Plausibilitätscheck: 25 Lieferanten für 70 Teile und 1.500 Bestellungen im Jahr sind für einen mittelständischen Zulieferer realistisch.

## 2. Primary Key der Tabelle teile
Antwort: `teil_nr`. Jede Teilenummer kommt genau einmal vor und bezeichnet genau ein Teil, wie die Materialnummer im SAP-Materialstamm. Eine Bezeichnung wie "Clip A" wäre ungeeignet, weil sie sich ändern oder doppelt vorkommen kann.

## 3. Primary Key der Tabelle lagerbestand
Antwort: `werk` + `teil_nr` (zusammengesetzter Schlüssel / Composite Key). Dasselbe Teil kann in mehreren Werken gelagert sein. Die Teilenummer allein ist deshalb nicht eindeutig, erst die Kombination aus Werk und Teil.

## 4. Verbindung teile → lieferanten
Antwort: Die Spalte `lieferant_id` in der Tabelle `teile` ist ein Foreign Key (Fremdschlüssel). Sie verweist auf den Primary Key `lieferant_id` der Tabelle `lieferanten`, vergleichbar mit der Lieferantennummer im Materialstamm.

## 5. XVERWEIS von Hand (bestell_id = 1)
- Teil: NP-0011 (Clip A, Kunststoffteil), 100 Stück, bestellt am 07.08.2026
- Werk: Stuttgart
- Lieferant: Vistula Glass (ID 18), Toruń, Polen

Weg: bestellungen → teile (über teil_nr) → lieferanten (über lieferant_id). In SQL geht das später mit einem JOIN in einer einzigen Abfrage.

## 6. Ein leeres Feld (NULL)
Antwort: In der Tabelle `lieferanten` hat "Shenzhen Microparts" (ID 20) kein Land eingetragen. In der Praxis bedeutet das: Stammdaten sind nicht gepflegt, was z. B. Zoll, Transportplanung und Länderauswertungen erschwert.
NULL ist aber nicht immer ein Fehler: In `lieferungen.reklamationsgrund` ist NULL gewollt, denn ohne Reklamation gibt es keinen Grund.

## 7. Datentypen in bestellungen
Antwort:
- INTEGER (ganze Zahlen): `bestell_id`, `lieferant_id`, `menge`
- TEXT: `teil_nr`, `werk`, `bestelldatum`, `wunschtermin`
