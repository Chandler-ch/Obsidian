#SQL 
1. *Wie zeigt man die Anzahl der Tupel aus einer Query an?*
Mit COUNT(Entity)

2. *Wie filtert man die Anzeige der Tupel in einem Query?*
Mit verschiedenen Funktionen

3. *Wie kann man die Anzahl Tage zwischen zwei Daten berechnen?*
```sql
SELECT (return_date - rental_date)/60 /60 /24 AS difference FROM rental
```

4. *Wie kann man eine Anzahl Jahre zu einem bestimmten Datum dazuaddieren?*
```sql
SELECT Interval 12 Year + '2008-12-31';
```

5. *Wie berechnet man den Durchschnitt einer Spalte über ein Query?*
AVG(Spalte)

6. *Wie prüft man ob ein Wert in einem Tupel gesetzt ist oder nicht?*
```sql
SELECT * FROM rental WHERE return_date IS NULL;
```

7. *Wie sortiert man über eine bestimmte Spalte?*
Order by()

8. *Wie filtert man die Anzeige der Tupel mitels eines Suchmusters?*
Mithilfe von Funktionen.