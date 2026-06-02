#Testing
- Ich kenne die verschiedenen Stufen von Testing
Basically macht man ganz am Anfang Unit Tests um den Code auf Fehler zu prüfen, dann geht man rüber zu Integration Tests um die Funktion Datenbankdaten zu gewährleisten, System Testing welches ein Tester durchgeht und dann die Beta-Test Phase, bei welchem die Kunden das Programm testen.
![[Pasted image 20240830110437.png]]

- Ich kenne Begrifflichkeiten wie White-Box und Black-Box
Bei Blackbox wird Code getestet, ohne dass man den Code wirklich kennt, das Programm wird durchgespielt. Bei Whitebox Testing wird Code getestet mit dem eigenen Code und das ganze spielt sich mehr auf der Programmiererebene ab.

- Ich weiss welche Stufen von welchen Rollen abgedeckt sind
Am Anfang ist der Developer dabei und dann geht es immer weiter in Richtung Kunden. Auf der letzten Stufe testen die tatsächlichen Kunden die Applikation.
1 = Developer
2 = Developer & Tester
3 = Tester
4 = End User / Customer

- Sie kennen den funktionale und nichtfunktionale Anforderungen
Funktionale Anforderungen sind spezifisch, gut nachvollziehbar und umsetzbar.
Nicht funktionale Anforderungen sind schwammig, komisch formuliert und ohne messbare Vorstellungen.

---

- Ich weiss was Unit-Tests sind
Unit Tests sind Methoden, die Teile des Source Codes testen. 

- Ich weiss wozu es Unit-Tests braucht
Unit Tests braucht es um dem Programm eine bestimmte Qualität Sicherung zu geben und zu gewährleisten, dass die getesteten Stellen im Source Code funktionieren. So kann nicht plötzlich ein Fehler auftreten aufgrund eines alten Codes und niemand weiss, woher oder warum dieser Fehler aufgetreten ist.

- Ich weiss was gute Unit-Tests auszeichnet
Gute Tests:
-sind isoliert: Sie sind voneinander unabhängig, so dass die Reihenfolge ihrer Ausführung das Testergebnis nicht beeinflusst. Schlägt ein Test fehl, so führt dies nicht dazu, dass weitere Tests fehlschlagen.
-sichern jeweils genau eine Eigenschaft ab. Ein Problem äußert sich immer in genau einem fehlschlagenden Test.
-sind vollständig automatisiert
-sind schnell ausführbar
-sind Wiederholbar und liefern immer das gleiche Ergebnis
-sind leicht verständlich und kurz.
-weisen eine genau so hohe Codequalität auf, wie der Produktivcode selbst (Redundanzen, Code Conventions,...).
-testen relevanten Code (und z.B. keine Getter/Setter).
-werden idealerweise vor dem zu testenden Code geschrieben (siehe mehr dazu im Thema Test Driven Development)