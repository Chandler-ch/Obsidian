#Java
Vererbungen sind basically dazu da um den Code strukturierter und einfacher zu schreiben. So verhindert man wiederholungen und sorgt dafür dass der Code einfacher zu schreiben ist.
Es gibt sogenannte **Superklassen** welche die Klassen über den anderen ist und von denen die Vererbung quasi kommt und dann gibt es noch die **Sub-Klassen** welche die Klassen unter denen sind die die Vererbung geben.
Hier ist ein Beispiel wie man eine **Sub-Class** definiert:
![Inheritance](Inheritance.png)
## How
In der Superclass gibt es eine Funktion namens *go()*. Da wir nun unsere Sub-Class mit dem *Vehicle* File verbunden haben, können wir unsere Methode aufrufen indem wir die Instanz laufen lassen.
![Inheritance2](InstanceCar.png)
In dem Fall ist *Car* eine Instanz auf das File. Aber die Methode ist somit ausführbar obwohl nichts im *Car* File geschrieben wurde.
## Statement
Man kann also sagen dass die Subklassen ganz normale Klassen sind und auf alles was eine Superklasse hat, halt noch zusätzlich Zugriff haben.