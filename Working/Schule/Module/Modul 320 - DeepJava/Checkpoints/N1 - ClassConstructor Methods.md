#Java
# Level 3
## Ich weiss wie man eine Klasse schreibt
Eine Klasse fängt an mit dem normalen Klassentag, welcher sich öffnet und in diesem schreibt man dann erst Variablen und Instanzen, die man bekommt. Wie zb 
´´´Scanner scanner = new Scanner(System.in)´´´
Nach diesen Initialisierungen schreibt man neue Methoden im camelCase, welche man benennt, dass die Funktion selbstverständlich erscheint und in dieser Methode schreibt man dann seinen Code. 
## Ich kann Objekte aus einer Klasse initialisieren
![N1-ObjektInitialisieren](N1-Object_initialise.png)
## Ich kann den Zustand eines Objekts verändern.
Das macht man anscheinend mit der *Setter* und *Getter* Funktion, ich habe hier einfach mal ein Beispiel gemacht.
Auf der Klasse:
~~~java
// getter and setter here
    public String getFamilyName() {
        return familyName;
    }
    public void setFamilyName(String familyName) {
        this.familyName = familyName;
    }
~~~
Auf der anderen Klasse:
~~~java
String familyName = houseSmith.getFamilyName();
      System.out.println(familyName);
      System.out.println(houseSmith.getNumberOfRooms());
~~~