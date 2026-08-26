#Kotlin
Enums müssen Klassen sein und ist eine Deklaration von Variablen, die bestimmte zugewiesene Werte haben.
~~~kotlin
enum class Operation(val mode: Int) {  
    Addition(1),  
    Subtraction(2),  
    Multiplication(3),  
    Division(4);
    }
~~~

Das Semikolon bezeichnet hierbei das Ende der Deklaration. Die Namen stehen für die Variablennamen die daraus hervor gehen und die Werte rechts für.. tatsächlich die Werte, die die Enums haben.
Benutzen kann man die Enums ziemlich gut. Einerseits kann man in diesem Fall "Operation" als Typ benutzen und mit zb "Operation.Addition" auf den Wert 1 verweisen:
~~~kotlin
fun makeCalculation(mode: Operation, a: Double, b: Double): Double {  
    when (mode) {  
        Operation.Addition -> result = addition.addNumbers(a, b)  
        Operation.Subtraction -> result = subtraction.subtractNumbers(a, b)  
        Operation.Multiplication -> result = multiplication.multiplyNumbers(a, b)  
        Operation.Division -> result = division.divideNumbers(a, b)  
    }  
    return (result * 1000.0).roundToInt() / 1000.0  
}
~~~

Zb Zahlen aber zum Operation Typ hinzuzufügen ist schon etwas schwieriger.
Dafür geht man jedes Entry innerhalb des Enums durch und validiert es dahingehend. Man muss angeben, was passiert, falls die Zahl nicht passt, in meinem Fall wirft es dann eine Exception.
Diese Funktion muss sich innerhalb der Enum Klasse befinden.
~~~kotlin
fun convertToOperation(int: Int): Operation {  
    return entries.find { it.mode == int} ?: throw IllegalArgumentException("This operation does not exist. Program aborting..")  
}
~~~
In meinem Fall ist diese ausserdem in einem [[Companion Object]].