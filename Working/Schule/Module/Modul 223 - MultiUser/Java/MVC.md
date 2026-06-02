#Quarkus #HTTP #Java 
### Was ist MVC?
Das Bedeutet **Model**, **View**, **Control**. 

Das **Model** repräsentiert die Daten und deren Logik. Es ist quasi die Datenbank, da dort zb eine User Klasse definiert ist mit den Attributen wie "name", "id" oder "email". 

Die **View** ist das Frontend, welches dem User angezeigt wird. 

Der **Controller** verarbeitet Benutzeranfragen, kommuniziert mit dem Model und liefert die entsprechende View.

### Wie werden damit MultiUser Applikationen erstellt?
Beim developen werden Model und Controller beide gleich gelassen und nur das Frontend aka die View muss neugemacht werden. Zb wenn eine IOS App erstellt wird, muss die View neugemacht werden, falls diese App auch zu Android Handys gehen möchte.

### Wie funktioniert das ganze mit Quarkus?
Benutzeranfrage: Ein Benutzer schickt eine Anfrage. (zb an /users/1). 
Controller: Der Controller verarbeitet die Anfrage und ruft die Daten aus dem Model ab. 
Model: Das Model stellt die Daten bereit.
View: Die Daten werden im gewünschten Format (zb JSON oder HTML) dem Benutzer präsentiert.


### Model & Control Beispiel - Entry
Beim Beispiel hatten wir eine Entity Klasse, diese war mit dem Namen der Entität beschrieben. Zum Beispiel **Entry.java**. Dies ist das Model. Wie in der Datenbank ist es quasi eine View des Konstrukts, ohne inside Daten.

Als nächstes haben wir den **EntryController.java**. In dieser Klasse werden HTML Methods definiert und deren outcome.
GET, POST, DELETE, UPDATE & PATCH.
Ausserdem noch den **EntryService.java**. Hier drin beschreiben wir quasi alle Methoden, was passiert, wenn ein Client auf eine Request drauf kommt vom EntryController. Hier stehen zb Abfragen für die Datenbank, damit diese Daten dann im GET dem Client gegeben werden können.

Wenn das ganze noch mit einer View gepaart wäre, wäre dies eine echte MultiUser Applikation, jedoch haben wir keine View bekommen.