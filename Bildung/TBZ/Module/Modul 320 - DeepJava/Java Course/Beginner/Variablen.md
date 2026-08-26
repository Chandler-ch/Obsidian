#Java #Codierung 
Variablen declairt man mit einem Datentyp vorne dran und meist einem Value dahinter. So kann man Werte speichern, wiederverwenden, ganz nach Lust und Laune was sehr hilfsreich ist.
Man kann tatsächlich auch Mehrere Variablen pro Line erstellen, indem man ein ',' zwischen die beiden Variablen setzt.. Jedoch macht das den Code unstrukturiert. Deshalb sollte man dies eher vermeiden.
![Variablen](Variablen.png)
**Variablen sollten ebenfalls im camelCase geschrieben werden!**
# Variablen Typen
Je mehr Bytes wir haben, desto grössere Variablen können wir speichern.
*Float* und *Double* können Dezimalzahlen storen.
![Primitive Types](VariablenTypes.png)
Jedoch kann der Java Compiler nur denken dass alles was er an Zahlen sieht, einem **Integer** gehört, weswegen bei Zahlen über 2B ein 'L' ans Ende der Zahl packen muss, um dem Compiler zu sagen, dass es sich hier um einen *Long* Type handelt.
![Long](VariableLong.png)
Bei **Float** ist es genauso, dass es die Zahl nur als double ansehen kann, weswegen wir am Ende der Zahl ein 'F' hinschreiben müssen um zu signalisieren, dass es sich hier um einen *float* Datentyp handelt.
## Readable
Um in Java grosse Zahlen besser lesen zu können, benutzt man '_' um die Zahlen zu trennen.
![VariableReadable](VariableReadable.png)
## Flaws
Man muss aufpassen wenn man sowas wie hier schreibt:
![VariablesFlaw](VariableFlaw.png)
Am Ende wird der x Wert gechanged aber der y Wert bleibt gleich! Heisst: x = 2 und y = 1.
Tatsächlich ist das aber bei Reference Types nicht so.
![ReferenceFlaw](VariableReferenceFlwar.png)
**Skript:**
![VariableSkript](VariableSkript.png)
## Konstanten
Konstanten sind wichtig um Fehler im Code zu vermeiden. Man macht einen ganzen Taschenrechner mit pi und plötzlich wird die Zahl von Pi verändert? Alle Berechnungen sind nutzlos geworden. Deswegen verwenden wir Konstanten um dies zu verhindern.
Konstanten erzeugt man anders als in anderen Sprachen nicht mit einem *const* sondern mit einem *final* vor der Datentyp deklaration.
![VariableKonstanten](VariableConstant$.png)