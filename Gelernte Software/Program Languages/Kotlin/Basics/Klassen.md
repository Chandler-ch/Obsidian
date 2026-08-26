#Kotlin
Es ist eigentlich ziemlich simpel, eine Klasse in Kotlin nutzt das "fun" Keyword und dann ist sie auch schon definiert.
Nach den Parametern wird ein Doppelpunkt geschrieben und der Rückgabetyp definiert. Falls es keinen Rückgabetyp gibt, nennt man dies "Unit" statt void. Dies muss aber nicht extra geschrieben werden.
~~~kotlin
fun askNum(): Double {  
    println("Which number do you want to use for calculation?")  
    return scanner.nextDouble()  
}
~~~

Es gibt noch eine besondere Art Funktionen zu schreiben, denn wenn sie basically nur aus einem Oneliner bestehen, kann man sie auch fast wie eine Variable schreiben.
~~~kotlin
fun askDouble(): Double = scanner.nextDouble()
~~~