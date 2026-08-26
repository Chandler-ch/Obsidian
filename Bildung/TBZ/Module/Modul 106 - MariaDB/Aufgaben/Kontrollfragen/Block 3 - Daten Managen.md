#MariaDB
1. *Mit welchem SQL Befehl erzeugt man einen neuen Benutzer?*
```sql
CREATE USER 'benutzername'@'host' IDENTIFIED BY 'passwort';
```

2. *Mit welchem SQL Befehl wird ein Benutzer gelöscht?*
```sql
DROP USER 'benutzername'@'host';
```

3. *Mit welchem SQL Befehl werden Zugriffsrechte auf eine Datenbank erteilt?*
```sql
GRANT rechte ON objekt TO benutzer;
```
Für weitere Informationen in den SQL Files nachschauen.

4. *Mit welchem SQL Befehl werden Zugriffsrechte auf eine Datenbank entzogen?*
```sql
REVOKE rechte ON objekt FROM benutzer;
```

5. *Wie können Sie die Zugriffsrechte eines Benutzers testen?*
Man kann sich probably ganz einfach anmelden und versuchen die Daten zu bekommen oder zu ändern oder zu löschen. Je nachdem was man für Permissions gegeben hat.

6. *Mit welchem SQL Befehl können Sie einen neuen Datensatz erzeugen?*
Mit INSERT INTO.

7. *Wie können Sie mit einem einzigen SQL Statement mehrere Datensätze anlegen?*
INSERT INTO; INSERT INTO, mehrere Sachen machen.

8. *Mit welchem Befehl können Sie einen bestehenden Datensatz ändern?*
Ganz einfach mit UPDATE.

9. *Mit welchem Befehl können Sie einen bestehenden Datensatz löschen?*
Ganz einfach mit DELETE.

10. *Was passiert, wenn Sie beim Ändern oder Löschen keine WHERE Bedingung angeben?*
Es werden nur die gelöscht/geändert die auf die WHERE Bedingung zutreffen.

11. *Wozu dienen Datenbank Transaktionen?*
Damit man eine Datenbank zurücksetzen kann, falls etwas verkackt wurde mässig.

12. *Mit welchem SQL Befehl startet man eine neue Transaktion?*
Mit Start Transaction;

13. *Mit welchem SQL Befehl wird eine Transaktion erfolgreich abgeschlossen?*
Mit Commit;

14. *Mit welchem SQL Befehl werden alle Änderungen einer Transaktion verworfen?*
Mit einem Rollback;