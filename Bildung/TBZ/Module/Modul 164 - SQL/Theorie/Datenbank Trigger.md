### Definition
In Datenbanken ist es neben der Speicherung und Abfrage von Daten auch möglich Logik selbst zu implementieren. Dies wird erforderlich, wenn die Daten Konsistenz gewährleistet werden muss.
Trigger gehören zum Bereich Logik und werden automatisch bei bestimmten Ereignissen, wie UPDATE, INSERT oder DELETE von Daten, ausgelöst. Trigger können Vor- oder nach einem Ereignis "abgefeuert" werden.

### Vorteile
- Trigger lösen automatisch aus; Der Benutzer muss sich nicht über weitere Vorgänge des Updates Gedanken machen (Fehlervermeidung)
- Trigger können Bedingungen bei INSERT, UPDATE oder DELETE Befehlen überprüfen
- Trigger werden einmal für eine bestimmte Tabelle und Aufgabe implementiert
- Trigger können in sich wiederum Trigger auslösen
- Trigger werden direkt im Datenbanksystem aufgerufen
- Trigger können den Client-Serververkehr entlasten

![[Trigger.png]]

### Nachteile und Warnungen
- Trigger können in sich wiederum Trigger auslösen (Belastung des Datenbanksystems)
- Debuggen wird erschwert, weil Statements in Triggern nicht beim Debuggen aufgeführt werden
- Mächtigkeit der Trigger fordert eine sehr gute Implementierung
- Fehlerhafte Trigger können Datenbestände beschädigen oder unbrauchbar machen
- Festlegung, wie oft ein Trigger ausgeführt werden soll (Entlastung des Datenbanksystems)

### Möglichkeiten von Triggern
- Oft ist es notwendig, bei einer Löschung eines Kunden oder Users, weitere Löschvorgange auszuführen.
- Protokollerstellung bei einem Löschvorgang
- Sicherung von Daten in eine Sicherungstabelle (s. Beispiel)
- Auslösung von Vorgängern bei einem bestimmten Fall (z.B.: Mitgliederzahl über 100)

## Trigger Syntax
### Erstellung einer Daten Tabelle
```sql
CREATE TABLE tbl_personen(
	id INT AUTO_INCREMENT PRIMARY KEY,
	Nachname VARCHAR(50) NOT NULL,
	Telefon VARCHAR(50) NOT NULL,
	Umsatz double
) ENGINGE=InnoDB DEFAULT CHARSET=utf32 AUTO_INCREMENT=1;
```

Beispiel Daten in tbl_personen einfügen:
```SQL
INSERT INTO tbl_personen (Nachname, Telefon, Umsatz)
 VALUES ('Kundert','+49 456 78 99','1000');

INSERT INTO tbl_personen (Nachname, Telefon, Umsatz)
 VALUES ('Meier','+41 453 25 21','500');
```

### Erstellung der Sicherungs- Tabelle
```sql
CREATE TABLE tbl_personen_backup (
id int(11) NOT NULL,
Nachname varchar(50) NOT NULL,
Telefon varchar(50) NOT NULL,
Umsatz double DEFAULT NULL,
date_backup datetime DEFAULT NULL,
Action varchar(15) DEFAULT NULL
) ENGINGE=InnoDB DEFAULT CHARSET=utf32;
```

### Erstellung des Triggers
```sql
DELIMITER $$


CREATE

 TRIGGER before_personen_update BEFORE UPDATE
 ON tbl_personen
 FOR EACH ROW

BEGIN

 INSERT INTO tbl_personen_backup

 SET ACTION='update'
  Nachname=OLD.Nachname,
  Telefon=OLD.Telefon,
  Umsatz=OLD.Umsatz
  date_backup=NOW();
 END$$



DELIMITER;
```
