#Kotlin
Tatsächlich kann man Klassen überschreiben, die man zb im Scanner Package findet.
Man fügt ganz einfach eine Funktion zur Klasse hinzu.

~~~kotlin
fun Scanner.nextOperation(): Int {  
    var int = nextInt()  
    int++  
    return int  
}
~~~