#MariaDB #SQL
1. *Mit welchem SQL Befehl erzeugt man eine neue Datenbank?*
Mit CREATE DATABASE dbname;

2. *Mit welchem SQL Befehl löscht man eine Datenbank?*
Mit DROP DATABASE dbname;

3. *Mit welchem SQL Befehl erzeugt man eine neue Tabelle?*
Mit CREATE TABELLE  dbname Attribut - Attribut Beispiele sind zb ID, Name, Age, Adress, Mobile Number etc. bei einer Tabelle Namens "Mitarbeiter".

4. *Mit welchem Befehl löscht man eine Tabelle?* 
Mit DROB TABLE dbname;

5. *Was bedeutet der Modifier IF (NOT) EXISTS?*
Es wird quasi gecheckt ob die Bestimmung True ist und wenn sie true ist, wird sie ausgeführt.

6. *Mit welchem SQL Befehl kann man die Struktur einer Tabelle ändern?*
ALTER TABLE table_name RENAME TO new_table_name

7. *Welche Integer Typen stehen MariaDB zur Verfügung und wie unterscheiden sich diese?*
INT - Integer von -2147483648 bis 2147483647
SMALLINT - von -32768 bis 32767
MEDIUMINT - von -8388608 bis 8388607

8. *Welchen Datentyp nimmt man für einen Fremdschlüssel?*
Man nimmt den INT Datentyp.

9. *Welchen Datentyp nimmt man für einen Primärschlüssel?*
Man nimmt ebenfalls den INT Datentyp.

10. -
11. *Welche Eigenschaft setzt man in MariaDB für einen automatischen Integer Primärschlüssel?*
AUTO_INCREMENT damit er automatisch für jeden neuen Eintrag um 1 erhöht wird.

12. *Wie wird ein Fremdschlüssel definiert?*
`foreign key (fk_Orte_id) references Orte(OrteID)
Der Fremdschlüssel zeigt quasi auf den Primärschlüssel der Tabelle, die man haben will.

13. *Wie können Sie verhindern, dass in einem Feld NULL-Werte gespeichert werden?*
NOT NULL (Attribut)

14. *Wie können Sie einen Standard-Wert für ein Feld definieren?*
`ALTER TABLE Persons`
`ALTER City SET DEFAULT 'Sandes'`

15. *Wie legen Sie fest, dass in einem Feld ein bestimmter Wert nur einmal vorkommen darf?*
UNIQUE (Attribut)

