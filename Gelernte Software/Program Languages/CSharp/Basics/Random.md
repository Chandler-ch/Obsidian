#CSharp 
Es gibt eine Funktion namens Random, welche einen zufälligen Integer mit der Länge von 32 Bits generiert.
Dabei ist es möglich einen Seed festzulegen, wie zb 15, damit die Zufälligkeit immer die gleichen Daten nacheinander generiert. Besonders geeignet für Testdaten.
~~~c#
var rng = new Random(15);
~~~

Um die monströse Grösse von 32 Bits zu verhindern, kann man eine Zahl definieren, welche das ganze einschränken.
~~~c#
DueDate = this.initTimestamp.AddDays(1 + rng.Next(200)),
~~~
Hier werden zb zufällig viele Tage hinzugerechnet. Mindestens ein Tag wird immer dazugerechnet. Und das Maximum der generierten Tage wird 201 sein.