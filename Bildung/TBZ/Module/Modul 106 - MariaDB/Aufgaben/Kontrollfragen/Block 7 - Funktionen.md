#SQL 
1. *Wozu verwendet man GROUP BY?*
```sql
SELECT Kategorie, SUM(Menge) AS Gesamtmenge FROM Verkäufe GROUP BY Kategorie;
```

![[Group By.png]]

2. *Was ist der Unterschied zwischen WHERE und HAVING?*
- **`WHERE`-Klausel:** Wird verwendet, um Zeilen **vor** der Gruppierung oder Aggregation zu filtern. Sie schränkt die Datensätze ein, die in die Gruppierung einfließen.
- **`HAVING`-Klausel:** Wird verwendet, um Gruppenergebnisse **nach** der Gruppierung oder Aggregation zu filtern. Sie schränkt die Gruppen ein, die nach der `GROUP BY`-Klausel erstellt wurden.

3. *Was ist der Vorteil von INNER JOIN gegenüber Komma und WHERE Bedingung?*
Es ist basically viel übersichtlicher.

![[join or where.png]]

4. *Wie unterscheiden sich LEFT und RIGHT JOIN?*
Ein `LEFT JOIN` gibt alle Datensätze aus der linken Tabelle zurück, unabhängig davon, ob es eine Übereinstimmung in der rechten Tabelle gibt. Wenn es keine Übereinstimmung gibt, werden die Spalten aus der rechten Tabelle mit `NULL` aufgefüllt.
```sql
SELECT A.spalte1, B.spalte2 FROM tabelleA A LEFT JOIN tabelleB B ON A.id = B.id;
```
Ein `RIGHT JOIN` gibt alle Datensätze aus der rechten Tabelle zurück, unabhängig davon, ob es eine Übereinstimmung in der linken Tabelle gibt. Wenn es keine Übereinstimmung gibt, werden die Spalten aus der linken Tabelle mit `NULL` aufgefüllt.

5. *Was versteht man unter Subquery?*
```sql
SELECT * FROM Mitarbeiter 
WHERE Abteilung_ID IN (SELECT Abteilung_ID FROM Abteilungen WHERE Abteilungsname = 'HR');
```
Ich denke der Subquery ist ersichtlich.