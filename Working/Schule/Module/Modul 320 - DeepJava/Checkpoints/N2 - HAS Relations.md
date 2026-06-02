#Java
## Level 5
## Ich kenne die Unterscheidung zwischen Assoziationen, Aggregation und Komposition
**Assoziationen** sind Beziehungen zwischen Klassen. Bei Assoziationen kennen sich die Objekte, existieren aber unabhängig voneinander.
~~~java
public class Customer {
	
	String name;
	Account myAccount;
}
~~~
**Aggregationen** bedeuten, die Klasse hat eine IST oder HAT Beziehung zu einer anderen. Zum Beispiel ein Baum hat mehrere Blätter oder ein Tisch mehrere Beine. Dies erreichen wir, indem wir die Objekte durcch eine Methode oder durch einen Konstruktor mitgeben.
~~~java
public class Cloud {
	
	//attributes:
	private Circle element1;
	private Circle element2;
	private Circle element3;
	
	public Cloud(Circle c1, Circle c2, Circle c3){
		
		element1 = c1;  
		element2 = c2;
		element3 = c3;
		
		element1.changeColor("grey");
		element2.changeColor("grey");
		element3.changeColor("grey");
		
		element1.moveUp();
		element2.moveRight();
		element3.moveDown();
		
		element1.makeVisible();
		element2.makeVisible();
		element3.makeVisible();
	}
~~~
**Komposition** ist eine Form die noch etwas weiter geht als die Aggregation, indem sie sagt, dass das Objekt nicht ohne die andere Klasse existieren kann.
Zum Beispiel die Blätter können nicht existieren ohne den Baum oder die Tischbeine können nicht existieren ohne den Tisch. Dies erreicht man, indem man die Objekte instanziert:
~~~java
public class Cloud {
	
	//attributes:
	private Circle element1;
	private Circle element2;
	private Circle element3;
	
		public Cloud(){
		element1 = new Circle();  //objects are instantiated
		element2 = new Circle();
		element3 = new Circle();
		
		element1.changeColor("grey");
		element2.changeColor("grey");
		element3.changeColor("grey");
~~~
## Ich weiss was eine unidirektionale und bidirektionale Beziehung ist
Im obigen Beispiel hat die Klasse Account nicht eine Referenz auf Customer und ist somit unidirektional. Wenn die Beziehung bidirektional ist, hat auch Customer das Attribut Account.