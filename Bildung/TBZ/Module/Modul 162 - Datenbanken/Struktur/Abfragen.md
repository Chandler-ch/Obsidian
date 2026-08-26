Man sagt *SELECT* aber man holt *FROM Personen*, die Daten, wie wenn man telefonieren will. 
*SELECT Personen.Nachname* es geht auch *P.Nachname*, aber nur entweder oder nicht. Beides aka *P.Nachname* und dann *Personen.Vorname* oder so geht nicht.
Wenn man *P.Nachname* nutzen will, muss man das im *FROM Personen P* so schreiben.

So kann man die Sachen verbinden:
Orte ID = 1 und dann auf Personen fk_O 1 dann ist es verbunden.
*Join Orte on Orte.ID = P.fk_O*![[GetImage (3).png]]

## Theorie

![[GetImage (4).png]]

### SQLYog
SQLYog ist eine sehr nützliche und sinnvolle Software um SQL-Abfragen zu machen.

![[GetImage (5).png]]