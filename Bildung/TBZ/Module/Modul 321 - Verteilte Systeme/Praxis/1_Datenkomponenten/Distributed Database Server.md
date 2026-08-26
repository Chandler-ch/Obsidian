Theodor Mohler & Amelia Chandler

Bei der Relationalen Datenbank wird zu einer Hauptnode verbunden und bei den anderen beiden sind es weite Teile, die angefragt werden, wenn etwas Bestimmtes gebraucht wird.  
Die Request wird in ein Programm gegeben, dieses Programm schickt dann die Request als Instructions zum Datenbankserver.

NoSQL Databases priorisieren Verfügbarkeit und haben durch die Nodes sehr gute horizontale Skalierungsmethoden  -> einfach noch eine Node dazugeben

Clusterfilesysteme speichert Daten wie Files auf dem Rechner  
Erstellt in jeder Node eine Directory – In dieser Directory sind in jeder Node die gleichen Dateien verfügbar

|   |   |   |   |
|---|---|---|---|
|Beispiele|Features|Vorteile|Nachteile|
|Relational Database|-          One main node<br><br>-          Database|-          Bessere Performance<br><br>-          Man braucht keine Synchronisation|-          Schlechte/Keine Redundanz<br><br>-          Keine Horizontale Skalierbarkeit|
|NoSQL Database|-          different nodes<br><br>-          Database|-          Grosse Redundanz<br><br>-          Sehr gute Skaliermöglichkeiten<br><br>-          Priorisiert Verfügbarkeit|-          Negativer Einfluss auf die Performance<br><br>-          Zwang zur Homogenität<br><br>-          Grosse Komplexität|
|Cluster File<br><br>Systems|-          Different same nodes<br><br>-          Filesystem|-          Sehr grosse Redundanz<br><br>-          Aufbereitung grosser Dateien auf mehrere Nodes durch Sharding|-          Negativer Einfluss auf die Performance<br><br>-          Wenig Einstellungsmöglichkeiten|
