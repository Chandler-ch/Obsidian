#Testing #Java 
#### Welche Formen von Tests kennen Sie aus der Informatik? Arbeiten Sie zu zweit und erläutern Sie mind. drei Beispiele, die Sie aus der Praxis kennen. Wie werden die Tests durchgeführt?
**Unit Tests** = Javatests für Applikationsabdeckung und Klassen
Diese werden oft eingesetzt auch für kleine Sachen und werden im Anschluss dann automatisch ausgeführt.

**E2E Tests** = UI Tests für Kunden
Etwas grosses Testen, wie zum Beispiel eine gesamte Transaktion. Es gibt Tools die dieses automatisch für einen übernehmen, solange man es programmiert hat. Echte Userdaten werden dann simuliert und verwendet.

**Last Tests / Performance Tests** = Auslastung oder Crash auf dem PC, wieviele Abfragen können gesetzt werden, Loadbalancer? PODs oder so gut? Etc.

#### Nennen Sie ein Beispiel eines SW-Fehlers und eines SW-Mangels. Nennen Sie ein Beispiel für einen hohen Schaden bei einem SW-Fehler.
Ein **Software-Fehler** wäre ein Programm welches 2 Zahlen addieren sollte, allerdings bei einer Eingabe von 3+5, NOT A NUMBER ausgegeben wird.

Ein **Software-Mangel** wäre ein als Beispiel Schachbrett, bei welchem die Figuren Weiss und Hellpink angezeigt werden. Die Farben sind schwierig voneinander zu unterscheiden und deshalb ein wenig blöd, jedoch ist das ganze trotzdem spielbar und ohne Fehler.

Ein **gravierener Software-Fehler** wäre ein Fehler bei einer Transaktion. Dieser könnte zu viel oder zu wenig Geld abheben und das wäre überhaupt nicht gut.

#### Eine Software gliedert sich in der Regel in eine Reihe von Teilsystemen, die wiederum aus einer Vielzahl elementarer Komponenten besteht. Wir haben im V-Modell gesehen, dass es verschiedene Teststufen gibt. Wir wollen in diesem Zusammenhang nun ein Beispiel der untersten Stufe anschauen.
*In der Auto-Verkauf Software werden Preise mit Rabatten versehen. Wir haben folgende Elemente und Regeln: Es besteht ein Grundpreis (_baseprice_), abzüglich Händlerrabatt (_discount_). Dazu kommen Sondermodellaufschlag (_specialprice_) und der Preis für weitere Zusatzaustattungen (_extraprice_). Wenn drei oder mehr Zusatzausstattungen ausgewählt (_extras_) werden, dann erfolgt ein Rabatt von 10% auf diesen Ausstattungen. Wenn es fünf oder mehr Zusatzausstattungen sind, dann ist der Rabatt bei 15%. Der Händlerrabatt bezieht sich auf den Grundpreis. Der Zubehörrabatt gilt nur für den Preis der Zubehörteile. Ein Code würde somit so aussehen:*
```java
double calculatePrice(double baseprice, double specialprice, double extraprice, int extras, double discount) {
        double addon_discount;
        double result;
        
        if (extras >= 3) 
            addon_discount = 10;
        else if (extras >= 5)
            addon_discount = 15;
        else 
            addon_discount = 0;
        
        if (discount > addon_discount)
            addon_discount = discount;
        
        result = baseprice/100.0 * (100-discount) + specialprice
                + extraprice/100.0 * (100-addon_discount);
        
        return result;
    }
```
*Setzen Sie diesen Code in Ihrer Entwicklerumgebung um. Erstellen Sie nun einen entsprechenden _Testtreiber_, um diese Preisberechnung zu testen. Ein Testtreiber ist ein Programm, das die jeweiligen Schnittstellenaufrufe (Methoden-Aufruf) ausführt und anschliessend das Resultat zurückerhält. Skizzenhaft würde das so aussehen:*
```java
boolean test_calculate_price(){
    double price;
    boolean test_ok = true;
    < your code>
}
```
#### Antwort
Ich rufe die gegebene Funktion mit allen Parametern und schaue ob sie genau das Resultat herausgibt was wir suchen. Falls ja, geben wir ein TRUE zurück und falls nicht dann geben wir ein FALSE zurück.
Ausserdem ist an der oberen Stelle etwas komisch:
```       
    	if (extras >= 3)
             addon_discount = 10;
        else if (extras >= 5)
            addon_discount = 15;
```
Diese Codestelle macht keinen Sinn, da bei einer 7, beide IFs korrekt wären. Wenn etwas höher als eine 5 ist, wird Sie immer auch höher als eine 3 sein. Deswegen wird der untere Code niemals ausgeführt werden.