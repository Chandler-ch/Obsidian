#Linux
Wenn auf ein File mit Spaces zugegriffen werden möchte, wird der Name einfach mit "" umringt.
Somit sieht unser Command so aus: 
~~~sh
cat "--spaces with filename--"
~~~
Jedoch führt das ebenfalls zu einem Fehler, welcher so aussieht:
~~~sh
cat: unrecognized option '--spaces in this filename--'
~~~
Das kann man beheben, indem man zwei -- vor dem Filename hinzufügt.
Am Ende sieht unser Command dann so aus:
~~~sh
cat -- "--spaces with filename--"
~~~