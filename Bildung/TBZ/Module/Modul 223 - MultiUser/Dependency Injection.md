#Java #Container 
Wenn ein Container einen Service nutzt, dann haben diese beiden Klassen abhängig voneinander, haben also 1 Dependency (what)

Ohne Dependency Injection würde man im Controller eine Instanz der Service Klasse erstellen.
~~~java
EntryService entryService = new Entryservice
~~~
Nachteile: 
Die Testbarkeit, kann man keinen Unit Test schreiben ohne die Service Klasse mitzutesten.

So sieht Dependency Injection aus:
~~~java
@Inject
EntryService entryService
~~~

#### Was macht Dependency Injection? (DI)
Dependency Injection vereinfacht das Erstellen und Verwalten von Abhängigkeiten.
Anstatt dass der Controller selbst den Service erstellt, übernimmt ein sogenannter "Dependency Injection-Container" die Aufgabe.
Der DI-Container stellt sicher, dass der Controller alle benötigten Abhängigkeiten automatisch bekommt, ohne dass der Controller sie selbst erzeugen muss.

#### Wie funktioniert Dependency Injection?
Es gibt eine übliche Methode, wie man angeben kann, welche Abhängigkeiten eine Klasse benötigt: Konstruktor-Parameter, Annotation (Attribut)
Durch DI gibt die Klasse die Verantwortung für das erstellen der Abhängigkeiten an eine zentrale Komponente (den DI-Container) ab. Das nennt man Inversion of Control.
