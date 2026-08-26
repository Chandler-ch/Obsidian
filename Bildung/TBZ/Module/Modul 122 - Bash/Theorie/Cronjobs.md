#Bash
Ein Cronjob ist eine planmässige Aufgabe vom System, die zu einer festgelegten Zeit/Datums ausgeführt wird.
Wie man Sie erstellt, schauen wir jetzt an:

### Cronjobs erstellen
Um die aktuellen Cronjobs anzuschauen schreiben wir einfach 
```bash
crontab -l
```
ins Linux Terminal. Dies zeigt alle Cronjobs von dem Benutzer auf, den wir gerade benutzen.

Um einen anderen User zu sehen, schreiben wir einfach 
```bash
crontab -u exampleuser -l
```

Um deine Cronjobs zu editieren, schreibst du 
```Bash
crontab -e
```

Um einen Cronjob zu erstellen, schreibst du
```bash
crontab /path/to/my_cron_jobs.txt
```

### Syntax
Cronjobs haben spezielles Syntax. Du musst basically die Zeit angeben, wann sie sich wiederholen sollten. Ein Cronjob sieht im Grunde so aus:

30 00 * * * /path/to/script
Bedeutet, der Cronjob wird alle 30min ausgeführt um 0 Uhr.

Ein Cron Job besteht aus fdiesen sechs:

<minute> <hour> <day of month> <month> <day of week> <command>

field          allowed values  
—–          ————–  
minute         0-59  
hour           0-23  
day of month   1-31  
month          1-12 (or names, see below)  
day of week    0-7 (0 or 7 is Sun, or use names)

Wenn du den Tag der Woche festlegst, beides Tag 0 und Tag 7 stellen beide den Sonntag da.

Ein feld mit einem Sternchen(*), steht immer für das erste bis letzte.

Namen für  ‚Monat‘ und ‚Tag der Woche‘ können ebenso in den Feldern stehen. Benutze die ersten 3 Buchstaben des jeweiligen Tages oder Monats(die englische Bezeichnung), z.B. sun oder SUN für Sonntag oder mar / MAR für März..