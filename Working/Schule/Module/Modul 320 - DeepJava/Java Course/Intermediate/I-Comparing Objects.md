#Java
## Inheritance - 8
Nun wir erstellen einen Constructer und haben 2 Instanzen. Points1 und Points2. Beide haben die exakt gleichen Parameter bekommen jedoch wenn man sie einfach in einem *System.print.out* vergleicht, ein **False**. Die beiden sind anscheinend nicht gleich. 
Wie es alle bereits wissen wird dies durch die Java Referenz gehandhabt, weil das 2 verschiedene Points sind, sind die nicht gleich. Da sind die Parameter ziemlich irrelevant.
![Bild](InheritanceComparing.png)
Hier overriden wir wieder einmal den Java Compiler und setzen den Fokus auf die beiden Parameter Punkte, statt auf die Referenz zu schauen.
Somit wird es nun true ausgeben.
Natürlich davor mit nem kleinen Check, ob  die Instanz wirklich zu den Punkten gehört.
![Bild2](InheritanceCompare.png)