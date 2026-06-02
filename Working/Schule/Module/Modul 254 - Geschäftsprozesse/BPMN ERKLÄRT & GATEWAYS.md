#Diagramm
Youtube Videos: https://www.youtube.com/playlist?list=PL2MUfsxasfQ0Yqkz9641SoGPgXMZh6YUA
------------------------------------------------------------------------------------------------------------!

Dies sind die verschiedenen Grundelemente von BPMN. Das steht für *Business, Process, Model and Notation*. <br>
Es wird verwendet für die Darstellung von Geschäftsprozessen.
Hier ist ein super Beispiel für ein BPMN, ein Bestellvorgang:
![testing](Image%20(3).jpeg)
## Die verschiedenen Elemente
Die **Kreisförmigen** Elemente, sind **Ereignisse**. Es kann mehrere Start und End Eregnisse enthalten. Zwischenereignisse sind möglich. Die Kreisart zeigt, ob es sich um ein Startereignis, ein Endereignis oder ein Zwischenereignis handelt. Zwischenereignisse sind hierbei doppelt umrandet.
Als nächstes haben wir **Viereckige mit abgerundeten Ecken** Elemente, die sogenannten **Aktivitäten**. Sie bezeichnen einzelne Aufgaben innerhalb eines Prozesses.
Die **Normalen Pfeile** sind **Sequenzflüsse**. Sie definieren die normale Abfolge von einzelnen Aktivitäten innerhalb des Prozesses. 
Um **Verzweigungen** darzustellen, werden **Gateways** eingesetzt. Diese übernehmen die Unterteilung oder Zusammenführung von Sequenzflüssen.
**Daten-Objekte** sind hierbei die Kundendaten. Ein Prozess benötigt äussere Daten und die werden mit diesem Filesymbol dargestellt. Hierbei sind der Pfeil und die Kundendaten gemeint.
Um zu Wissen wer für die Sachen zuständig ist oder wo der Prozess ausgeführt wird, werden **Pools und Lanes** verwendet. Das ist die Überschrift ganz links vor den Spalten. Das sind Teilnehmer innerhalb des Prozesses und können Organisationen oder Rollen sein. Pools ist hierbei der Überbegriff und Lanes sind die Unterbegriffe.
# Die verschiedenen Arten von Gateways
![Gateways](Gateways.jpeg)
### Exklusives Gateway
Dieses Gateway dient zur Modellierung, alternativer Pfade. Entweder Oder Entscheidung. Die Leere Raute und die gleiche Raute mit dem X bedeutet dasselbe. Eine einheitliche Einheit sollte genutzt werden. Es kann sinnvoll sein, die Pfade wieder zusammenzuführen und dazu wird dieses hier auch verwendet. Hierbei werden die Pfade einfach zusammengeführt und es gibt keine Beschreibung oder so. Dies wird als XOR-Join bezeichnet. Tatsächlich können die Pfade aber auch direkt beide in eine Aktivität gehen und dann zusammengeführt leben.
![exclusive](Gateway-Exclusive.png)
### Paralleles Gateway
Hier gibt es 3 Pfade. Es wird auch AND-Gateway genannt. Die Sequenzflüsse werden alle gleichzeitig aktiviert und verfolgt. Die Zusammenführung muss hier durch das Parallele Gateway wieder stattfinden.
![Parallel](Paralleles-Gateway.png)
### Inklusives Gateway
Dies ist quasi das OR-Gateway. Es werden je nach Bedingung einen oder mehrere Pfade ausgeführt.
![or](Inklusives-Gateway.png)
### Ereignisbasiertes Gateway
Dieses Gateway wird durch ein Ereignis ausgelöst.
![bilde](Ereignisbasiertes-Gateway.png)
### Ereignisbasiertes Exklusives Gateway
Es hat grundsätzlich die Gleiche Funktion wie das Ereignisbasierte Gateway, allerdings steht es am Anfang eines Prozesses und darf keine eingehende Pfeile haben.
### Ereignisbasiertes Paralleles Gateway
Es steht wieder nur am Anfang. Der Prozess startet erst, nachdem alle anderen Prozesse durch sind.
![ereignis](Ereignis%20Paralell.png)
### Komplexes Gateway
Dieses ermöglicht das Festlegen von Komplexen Verzweigungsregeln mittels Textanmerkung. Hierbei steht zb dass mindestens 2 von 3 Routen genutzt werden müssen.
![Gateway](Komplex.png)
