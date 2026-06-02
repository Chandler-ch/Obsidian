#Cloud #Docker 
## Unterschied Images & Container
Container-Workflow
────────────────────────────────

1) Container-Image (Bauplan)
   ┌──────────────────────────┐
   │ Schicht 1: Basis-OS       │  ← z. B. Ubuntu, Alpine Linux
   │ Schicht 2: Python         │  ← Richtige Version eingebaut
   │ Schicht 3: Packages       │  ← Alle benötigten Bibliotheken
   │ Schicht 4: App-Code       │  ← Dein Programm
   └──────────────────────────┘
   = "Eingefrorene" Vorlage, unveränderlich

2) Container (laufendes Exemplar)
   ┌──────────────────────────┐
   │  Alles wie im Image       │  ← Startet aus dem Image
   │  + Laufzeitdaten          │  ← z. B. Logs, temporäre Dateien
   └──────────────────────────┘
   = Instanz, die gestartet, gestoppt, gelöscht werden kann

3) Vorteil
   - Image bleibt immer gleich → gleiche Umgebung überall
   - Container kann beliebig oft gestartet werden

## Containerisierung
Code und Dateien/Bibliotheken werden gebündelt.
Mit Containisierung wird sichergestellt, dass die App überall komplett gleich läuft.
Ausserdem müssen keine manuellen Installationen mehr gemacht werden.

Wir packen den ganzen Code, die Packages und Python in einen Ordner, welchen wir in den Container packen. Dann müssen wir nur noch diesen Container managen und haben ihn überall gleich verfügbar.
~~~ less
Ohne Containerisierung                     Mit Containerisierung
──────────────────────────────             ──────────────────────────────
[ Laptop ]                                 [ Laptop ]
  App-Code                                   [Container]
  + Bibliotheken                               App-Code
  + Python                                     + Bibliotheken
  + Tools                                      + Python
  (alles manuell installiert)                  + Tools
       │                                             │
[ Server A ]                                  [ Server A ]
  App-Code   ❌ Fehler: andere Python-         [Container]  ✅ Läuft gleich
  version installiert

[ Server B ]                                  [ Server B ]
  App-Code   ❌ Fehlt Bibliothek X              [Container]  ✅ Läuft gleich

~~~
Die Containisierung ist quasi ein Image. 
Der Name beschreibt aber den kompletten Prozess, vom schreiben der Definition des Images, zum bauen des Images, starten des Containers bis zum laufen des Containers. 