Es gibt verschiedene Funktionen:
- Aggregierfunktionen
- Rechnende Funktionen
- Macht Dinge mit Zahlen

Max() | Grösster Wert, (Zahlen) 
Min() | kleinster Wert, (Zahlen) 
Count() | Zählt Einträge in einer Tabelle, (Zahlen, Text) 
Sum() |Bildet Summe über Zahlen Attribute, (Zahlen) 
Avg() | Gibt den Durchschnittswert Zurück, (Zahlen)

- Group Functions 
Distinct() | Duplikate eliminieren (beim anzeigen), (Zahlen, Text) 
First() | Zeigt erster Eintrag, (ID) 
Last() | Zeigt letzter Eintrag, (ID)

- Filter Funktionen 
Where = , like %

- Verknüpfungsfunktionen 
OR/AND - Kann man sooft verwenden wie man will

- Berechnungsfunktionen 
SELECT 5 + 4 AS Resultat 
Zeigt Resultat als Titel und 9 darunter, generell mit jeglicher Rechnung funktioniert das

- Datumsfunktionen 
SELECT TIMESTAMPDIFF (YEAR, '2012-06-06 15:20:18', NOW() ) - Resultat = 10 | 10 Jahre, weil YEAR, geht auch mit MONTH oder DAY glaube ich – oder SECONDS, MINUTE etc aber nur im 24h Zeitraum – heisst nicht über 1 Tag 
NOW() - Gibt heutiges Datum

- SELECT MAX (ID) - Zeigt höchste ID an

Verknüpfungen, Rechnen, Ableitungen etc: 
Grouping() 
CHECKSUM | Verschlüsselt