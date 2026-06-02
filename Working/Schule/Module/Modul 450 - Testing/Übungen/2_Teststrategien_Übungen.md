#Testing #Java
*Über die Verkaufssoftware kann das Autohaus seinen Verkäufern Rabattregeln vorgeben: Bei einem Kaufpreis von weniger als 15’000 CHF soll kein Rabatt gewährt werden. Bei einem Preis bis zu 20’000 CHF sind 5% Rabatt angemessen.Liegt der Kaufpreis unter 25’000 CHF sind 7% Rabatt möglich, darüber sind 8,5 % Rabatt zu gewähren.*

**Leiten Sie aus dieser Beschreibung Testfälle ab. Wir wollen beide Varianten von Testfällen untersuchen.**
- Eine Tabelle mit abstrakten Testfällen. Hier verwenden Sie logische Operatoren wie > , < , etc.
If (Price < 15000 && Rabatt == 0) { Test = correct}
If (Price > 25000 && Rabatt == 8.5) {Test = correct}

- Eine Tabelle mit konkreten Testfällen. Hier verwenden Sie ganz konkrete Eingabe-Werte um die Testfälle zu erstellen.
INPUT = 35000;
// 8.5% Rabatt = 2975
// Endergebnis 32025
If (INPUT == 32025) {Test = correct}

---

**Suchen Sie sich eine Webseite zum Thema Autovermietung**.

Definieren Sie _funktionale Black-Box Tests_, die Sie brauchen, um diese Plattform zu betreiben. _Listen Sie die 5 wichtigsten Testfälle auf_

**Erstellen Sie eine Tabelle mit diesen Testfälle als Markdown und stellen Sie diese in Ihr Repository. Hier eine Idee als Tabelle:**

| ID  | BESCHREIBUNG                                | ERWARTETES RESULTAT                                                       | EFFEKTIVES RESULTAT                                                               | STATUS  | MÖGLICHE URSACHE                          |
| --- | ------------------------------------------- | ------------------------------------------------------------------------- | --------------------------------------------------------------------------------- | ------- | ----------------------------------------- |
| 1   | Programm startet korrekt                    | Nach dem Aufruf des Programms auf der Konsole öffnet sich ein Fenster.    | Programm stürzt ab mit Fehler X00234                                              | Fehler  | Zugriff auf DB-Server evtl. nicht möglich |
| 2   | Richtiges Fahrzeug angezeigt                | Nach dem Aufruf kommen **nur** Transportwagen                             | Es werden mir 3 Transporter angezeigt                                             | Success |                                           |
| 3   | Kein vergangenes Datum soll auswählbar sein | Die Daten sind ausgeblendet die bisher vergangen sind                     | Ist sogar so, dass nur der aktuelle Monat angezeigt wird                          | Success |                                           |
| 4   | Änderbare Sprache                           | Die Sprache ist änderbar und jedes Wort ist übersetzt                     | Die Sprache wurde geändert und selbst die Zeiten werden im Sprachformat angezeigt | Success |                                           |
| 5   | Ist die Webseite erreichbar                 | Die Webseite kann auf jegliche GETs von mir Antworten                     | Die Webseite zeigt mir alles existierende was sie hat                             | Success |                                           |
| 6   | Anmeldung ohne Probleme                     | Ich kann mich problemlos anmelden und abmelden ohne eingeloggt zu bleiben | Hat funktioniert. Ist tatsächlich öfters der Fall, dass man eingeloggt bleibt     | Success |                                           |

![Vermietungsbild](Working/Schule/Module/Modul%20450%20-%20Testing/Übungen/Bilder/2_2.png)

---
**Sie haben folgende Software einer simplen Bank-Software. Laden Sie das Source-Zip herunter und erstellen Sie ein lokales Projekt in Ihrer IDE.**
- Identifzieren Sie mögliche Black-Box Testfälle, welche Sie als Benutzer testen können.
Das hier ist ein gutes Beispiel, hier werden Bankaccounts angelegt für einige Individuen. Es gibt 3 verschiedene Währungen genutzt. Ausserdem gibt es eine IOException die gethrowed wird, sobald ein Fehler auftritt.

![blackbox](Working/Schule/Module/Modul%20450%20-%20Testing/Übungen/Bilder/2_3.png)

Ist nicht wirklich ein Test, aber 
![zweit](Working/Schule/Module/Modul%20450%20-%20Testing/Übungen/Bilder/2_3_1.png)

- Welche Methoden im Code könnten für White-Box Testfälle verwendet werden?
Diese Codestellen können gut für White-Box Testfälle verwendet werden, da aufgrund des Textes, dies nur in einem echten Test getestet werden kann.
![test](2_3_2.png)

- Was würden Sie am Code generell verbessern, welche Best Practices fallen Ihnen ein?
![[Pasted image 20240830095333.png]]
Öfters wird der Code 2x angezeigt, pretty bad
Ausserdem steht ziemlich viel im Main, auch eine Funktion und das sollte nicht sein.