### Forwarden
Das bedeutet, dass MySQL Workbench die Tabellen auf die Online Datenbank pusht.

1. Die 2 Kästchen immer markieren, damit die vorherige Datenbank wirklich zu 100% gelöscht wird, bevor die neue reingeladen wird. Ausser man hat etwas reingeschrieben und will die gleiche überschreiben dann markier es nicht. Es löscht die alten Daten, weil es die Sachen überschreibe, die soesehen in einer "alten" Regel reingekommen sind. Also wir sprechen von den Daten, die man in die Tabellen schreibt auf phpAdmin. Übrigens Punkte vermeiden bei der Namensgebung. Das sind Syntaxe und können Fehler verursachen. Lieber mit __ arbeiten.![[one.png]]

2. Pro Tabelle gibt es ein Objekt. Wenn man mehr als 1 Objekt hat, kann man dieses unter Show Filter entweder rausnehmen oder umgekehrt ein rausgenommenes Objekt wieder reintun.![[second.png]]

3. XAMPP Admin MySQL um auf die phpAdmin Seite zu kommen.
   Dann in XAMPP den Apache und MySQL Server anschalten um eine Verbindung mit der Datenbank herzustellen. Dann bei der MySQL auf "Admin" drücken, um auf die phpAdmin Seite zu kommen. Dort sind die Datenbanken gespeichert.![[third.png]]