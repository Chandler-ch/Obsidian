### Definition
Events sind immer dann nützlich, wenn Aufgaben zyklisch ausgeführt werden sollen. So ist beispielsweise ein Event denkbar, der jede Nacht die Datenbank bereinigt und alte Daten löscht. Zwar ist dies auch mit klassischen [[Cronjobs]] möglich, der eine PHP-Seite aufruft, die wiederum auf die Datenbank zugreift, der entscheidende Unterschied liegt aber auch hier wieder in der Performance.
Tutorial: http://www.mysqltutorial.org/mysql-triggers/working-mysql-scheduled-event/

### Vorteile
Während bei dem klassischen Weg, drei Komponenten beteiligt sind ([[Cronjobs]], PHP, MySQL), arbeitet die MySQL-Datenbank beim Event Scheduler komplett alleine. Die Anweisungen liegen fertig kompiliert in der Datenbank und können um ein Vielfaches schneller abgearbeitet werden, als dies mit PHP und dem Wechsel der Komponenten möglich ist.

### Voraussetzungen
Der Event Scheduler ist erst seit MySQL 5.1.6 fester Bestandteil von MySQL. Zunächst sollte man also überprüfen, ob man mindestens diese Version installiert hat. Zudem muss die globale Variable *event_scheduler* auf *on* gesetzt sein. Der Default-Wert ist *off* und daher braucht man entweder volle Zugriffsrechte für den Datenbank-Server (SUPER-Privileg) oder man muss seinen Hoster bitten, den Wert umzuschalten. Um Events zu verwalten, braucht man das neu eingeführte EVENT-Recht.

### EVENT erstellen
Die vereinfachte Syntax zur Erstellung eines zyklischen Events, lautet wie folgt:
```sql
CREATE EVENT Eventname ON SCHEDULE EVERY interval DO Anweisung;
```
Der Eventname ist dabei frei wählbar, als interval sind die üblichen Zeitintervalle (1 DAY, 6 HOUR, etc.) erlaubt und die Anweisung, eine beliebige SQL-Anweisung (meistens der Aufruf einer Routine).
Mit den Schlüsselworten BEGIN und END kann man auch mehrere Anweisungen ausführen lassen.
Um den Überblick zu behalten, würde ich aber eher zu einer Routine raten.

Ein Event, um ein Mal am Tag eine Aufräum-Prozeduraufzurufen, könnte zum Beispiel so aussehen:
```sql
CREATE EVENT cleanup_event ON SCHEDULE EVERY 1 DAY DO call cleanup();
```

Möchte man sicherstellen, dass das Event  zu einer bestimmten Uhrzeit ausgeführt wird, kann man mit STARTS zusätzlich einen optionalen Startzeitpunkt hinzufügen. Analog dazu kann man die Aufrufe mit ENDS nur bis zu einem bestimmten Zeitpunkt laufen lassen. So sähe der Befehl aus, um das Event immer um 4 Uhr nachts zu starten:
```sql
CREATE EVENT cleanup_event ON SCHEDULE EVERY 1 DAY STARTS '2020-08-24 04:00:00'
DO call cleanup();
```

Soll die Anweisung nicht zyklisch, sondern nur zu einem bestimmten Zeitpunkt in der Zukunft aufgerufen werden, sähe eine mögliche Anweisung so aus:
```sql
CREATE EVENT cleanup_event ON SCHEDULE AT '2020-08-24 04:00:00' DO

SQL Command oder Call Name of stored Procedure;
```


![[MySQL Scheduler.png]]