#Testing
#### Testarten
- Unit-Test: Testen einzelne Module oder Komponenten isoliert
- Integrationtest: Überprüfen das Zusammenspiel mehrerer Komponenten.
- Systemtests: Testen die komplette Anwendung unter realistischen Bedingungen.
- End-to-End-Tests: Simulieren reale Benutzerinteraktionen.
- Aktzeptanztests: Überprüfen, ob die Anforderungen aus Nutzersicht erfüllt sind.

Ziel:
Viele Unit Tests, weniger Integratontests, noch weniger End-to-End-Tests, um die Testressourcen effizient zu nutzen.


#### Test Driven Development (TDD)
Hier schreibt man zuerst die Tests, bevor man den Source Code überhaupt schreibt. Schreibt anschliessend Code, bis die Tests Grün sind und versucht dann danach das ganze zu refactorn, damit man besseren Code geschrieben hat.
![[Pasted image 20241217145901.png]]
#### Triple-A
Schema für den Testaufbau
- Arrange
Umgebung für den Test aufbauen (zb Mocks)
- Act
Ausführen der zu testenden Methode
- Assert
Prüfen ob der Test erfolgreich war

#### Given-When-Then Schema
Stammt aus dem **Behaviour Driven Design** (BDD) und erlaubt Testfälle klar und verständlich zu gestalten.
- Given - definiert den Anfangszustand
"Gegen sei ein aktives Benutzerkonto"
- When - beschreibt die auszuführende Aktion
"Wenn der Benutzer sich anmeldet"
- Then - definiert das zu erwartete Ergebnis
"Dann erhält der Benutzer Zugriff"

#### Best Practices für das Testing
- Schreiben Sie isolierte Tests
Jeder Test sollte unabhängig sein und keine Seiteneffekte haben. Dies gewährleistet, dass die Ergebnisse präzise und verlässlich sind.

- Automatisieren Sie so viel wie möglich
Nutzen Sie Automatisierungstools, um Effizienz zu steigern. Überlegen Sie sorgfältig, welche Tests manuell durchgeführt werden sollten, um eine optimale Balance zwischen Automatisierung und manueller Überprüfung zu erreichen.

- Anwendung des KISS-Prinzips
Gestalten Sie ihre Tests einfach und leicht verständlich. Komplexität in Tests kann zu Fehlern führen und die Wartbarkeit erschweren.

- Führen Sie regelmässig Tests durch
Integrieren Sie Tests in ihre Continous Integration (CI), um Fehler frühzeitig zu erkennen und die Softwarequalität kontinuierlich zu verbessern.

- Decken Sie Edge Cases ab
Testen Sie auch ungewöhnliche Szenarien, um sicherzustellen, dass die Software unter allen erdenklichen Bedingungen robust funktioniert.

- Wählen Sie geeignete Tools
Finden Sie das Framework, das am besten zu den Anforderungen und der Technologie Ihres Projekts passt.