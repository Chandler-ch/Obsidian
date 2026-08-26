#Kotlin
Es gibt einen weiteren Operator, basically wie ein Switch Case.
Die Nutzung funktioniert so:
~~~kotlin
when(mode) {  
    Operation.Addition -> result = addition.addNumbers(a, b)  
    Operation.Subtraction -> result = subtraction.subtractNumbers(a, b)  
    Operation.Multiplication -> result = multiplication.multiplyNumbers(a, b)  
    Operation.Division -> result = division.divideNumbers(a, b)  
}
~~~
