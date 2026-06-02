**Event** : SQL, Datenbank aufgaben. Ein Event hat  
-ein Name 
-ein Time 
-Startbedingung 
-Endbedingung

SQL Befehl wird demnach gestartet 
-SELECT 
-INSERT 
-DELETE 
-UPDATE 
-STORED PROCEDURE (Call.., gibt es vllt rechts unter Datenbank, Store Procs)

![[GetImage (2).jpeg]]

Der INSERT wird ausgeführt (markiert) 
Gerade wird ein Event erstellt.

TRUNCATE "Datenbank/Tabelle Ding" löscht Events? 
SHOW VARIABLES LIKE "EVENT_SCHEDULER" und dann zeigt der Value Off an und das heisst es ist nicht eingeschaltet 
SET GLOBAL event_scheduler = ON; so wird es eingeschaltet. 
SHOW EVENT; zeigt ob Events existieren bisher 
SHOW PROCESSLIST; Zeigt Prozessliste auch den scheduler dass der auf nen Job wartet, einfach Informationen.

Wenn man einen Fehler gemacht hat und das Event löschen will, stopp man den event_schedule und schreibt DROP EVENT "name" und somit wird das Event gedroppt.


So wird ein Event erstellt:![[GetImage (3).jpeg]]

Alle 10s wird das Event ausgeführt ig – nicht sehr schlau 
Unter dem DO ist der SQL Befehl 
Hinten steht "every 10s', NOW());

Wenn man nach dem das Event gelaufen ist, SELECT * FROM tbl_messages; eingibt, werden die ganzen Messages gezeigt.

Ausschalten geht wieder ganz einfach mit " = OFF

![[GetImage (4).jpeg]]
Zweites Event. 
RECCURING im Type heisst, dass er sich wiederholt.

### Trigger
Protokolliert, was passiert überhaupt in meiner Datenbank wie zb die Personaldaten werden geändert. Wie Gitlab so die Sachen davor anschauen

Reagiert auf Insert, Update und Delete 
Wenn eine Bedingung stimmt, führt es einen SQL-Befehl aus wie zum sehen was wurde in der Datenbank gemacht.

AFTER 
BEFORE

![[GetImage (5).jpeg]]
![[GetImage (6).jpeg]]
![[GetImage (7).jpeg]]
![[GetImage (18).png]]