![[GetImage (8).jpeg]]![[GetImage (9).jpeg]]

**Atomar** = Wenn ein Befehl oben nicht ausgeführt werden kann wie Update, funktioniert das ganze Konstrukt nicht.

**Independant** = Es muss unabhängig sein von anderen Transaktionen 

**Duration** = Wenn abgeschlossen, muss eine neue Transaktion gestartet werden, also sie kann nicht schnell abgeändert werden. Nach dem Commit ist sie nicht wiederherstellbar. 

**Rollback** = Wenn ein Fehler eintritt, wird er so rückgängig gemacht 

**Tablelock** = Sie wird am Anfang der Transaktion gesperrt und am Ende wird die Tabelle wieder freigegeben. - Jedoch wird dadurch auch kein weiterer Kunde Transaktiert 

**Row level Locking** = Also wird nur der Row gelockt, der gelockt werden muss – langsamer als Tablelock 

**Page level Locking** = sollte ersichtlich sein 

**Locking und Management** ist einstellbar wenn man die Tabelle erstellt/ Datenbank erstellt


Commit; ist ein Command 
set autocommit=0; umgekehrt dann auf 1 wichtig wichtig
![[GetImage (10).jpeg]]