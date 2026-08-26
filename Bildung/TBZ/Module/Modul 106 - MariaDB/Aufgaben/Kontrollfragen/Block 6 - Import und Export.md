#SQL #MariaDB
1. *Was versteht man unter einer CSV Datei?*
Ein einfaches Textbasiertes Dateiformat, dass zum Speichern von tabellarischen Daten verwendet wird. Basically eine Datei/Sicherung der Datenbank mit Attributen drin.
```
Name,Alter,Stadt 
Anna,28,Berlin 
Max,35,Hamburg 
Lisa,22,München
```

2. *Wie können Sie das Resultat eines Queries als CSV Datei speichern?*
Mit Views würde ich sagen.

3. *Was versteht man unter einem SQL-Dump?*
Quasi ist das eine Backup Datei.

4. *Mit welchem Programm können Sie bei MariaDB einen SQL-Dump einer Datenbank erzeugen?*
Mit mysqldump.

5. *Mit welchem Befehl können Sie Daten aus einer CSV Datei in eine Tabelle laden?*
```sql
LOAD DATA INFILE '[Pfad zur Datei mit normalen /]'
INTO TABLE tablename
CHARACTER SET 'latin1'
FIELDS
	TERMINATED BY ','
	ENCLOSED BY '"'
	TERMINATED BY '\r\n';
```

6. *Worauf müssen Sie aufpassen, wenn Sie eine Textdatei, die LATIN-1 kodiert ist in eine Datenbank laden wollen?*
Es gibt Codierungen, bei welcher so Zeichen wie äöü zum Beispiel nicht gespeichert sind. Da muss man aufpassen.