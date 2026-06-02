#Java
## Beispiel 1/7
Hier wollen wir die Auszahlungen für alle Mitarbeiter festlegen. Das kann man machen über eine einzige Klasse wie zb Main, aber dann wird der Code sehr lang, kompliziert und nicht anpassbar.
Viel einfacher ist es, wenn man es über eine extra Klasse macht und dann ein Objekt erstellt.
![Objekt](KlassenEmployee.png)
Als erstes legen wir die beiden Integer fest, die in unserer Klasse vorkommen und als zweites erstellen wir eine Methode mit (*HourlyRate*) innen drin, da dies die Variable ist, die wir konstant ändern wollen.
Unten ist dann eine Rechnung um das Endergebnis zu bekommen. Ist bei uns hier nur Nebensache.
Hier sieht es dann im Main aus, wenn wir unser Objekt instanzieren:
![Klasseninstanz](KlassenInstanz.png)
Oben geben wir den Variablen einen Wert über die Klasse und dann kommt die Instanz, mit welcher wir *hourlyRate* festlegen und die Methode gleichzeitig ausführen um das alles auszurechnen. Danach printen wir unser Ergebnis in der Konsole aus.

