#Java
## Inheritance - 9
Basically erlaubt einem Objekt mehrere Formen anzunehmen.
Stell dir vor:
Es gibt 1 Main.java und dort schreibt man ein Array hinein und versucht dort 2 Objekte der jeweilligen Klassen zu instanzieren.
Einmal Mario und einmal Luigi.
Da diese aber nicht gleich sind, trotz super Klasse muss man ein langes If Statement deklarieren das quasi checkt, dass Mario nicht plötzlich grüne Klamotten trägt.
Müsste man, aber es geht auch einfacher!
Man deklariert eine render() Methode in der ParentKlasse von den beiden, die nennen wir jetzt mal Pilzkönigreich. Die Pilzkönigreich render() Methode lassen wir leer. Ohne Inhalt.
Mit der @Override funktion nehmen wir nun auf sie Bezug innerhalb der Mario und innerhalb der Luigi Klasse. Somit setzen wir einmal die render() Methode im Main.java File und beide haben ihren ganz eigenen Weg sie zu benutzen und am Ende hat Mario rote Kleider und Luigi grüne.
Luigis Override
![Luigi](InheritanceLugi.png)
Main.java
![Main](InheritanceAusführung.png)