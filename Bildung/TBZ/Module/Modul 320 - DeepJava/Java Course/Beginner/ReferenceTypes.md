#Java
Reference Types sind aus anderen Klassen. Deswegen muss man diese erst importieren und kann sie danach auf eine Variable draufpasten.
Als Beispiel wird hier die KlassenFunktion 'Date' aus einem anderen Package genommen, und daraufhin in die Variable 'now' gepresst, die die Funktion *Date()* jetzt innehält.
![ReferenceType](ReferenceTypes.png)
*Now* ist jetzt ein Objekt, was die Instanz der Klasse *Date* beinhaltet.
## Verwendung
Jetzt können wir *now.* eingeben und bekommen alle Funktionen aufgelistet, welche in der *Date* Klasse drin sind. Und wir können sie auch benutzen! Heisst wenn wir *now.getTime()* ausführen, bekommen wir die aktuelle Zeit im Moment wieder.