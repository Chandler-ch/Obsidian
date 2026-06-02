#Codierung 
**Erstellen Sie eine leere Tabelle mit 6 Kolonnen und 16 Zeilen. Füllen Sie diese wie folgt aus:**
**1. Kolonne: Dezimalzahlen von 0 bis 15.**
**2. Kolonne: Hexadezimalzahlen von 0 bis F**
**3. Kolonne, 4. Kolonne, 5. Kolonne und 6. Kolonne: die entsprechenden Binärzahlen.**
**Studieren Sie nun ihre fertig ausgefüllte Tabelle. Insbesondere die Kolonnen mit den Binärwerten.**
**Was stellen Sie fest?**
![[Codierungen.png]]
Die Binärabstände sind immer grösser, je weiter nach vorne die Binärzahl kommt.

**Wandeln Sie die folgende Dezimalzahl ohne Taschenrechner in die entsprechende Binärzahl um: 911**
Wir nehmen die jeweilige Dezimalzahl und teilen durch 2. Dabei entsteht ein Quotient mit Rest oder ohne Rest. Der Quotient wird dann wieder durch 2 geteilt bis er 0 ist. Der entstehende Rest ist unsere Binärzahl.

0011 1000 1111 - von unten nach oben lesen! (Nach vorne schieben)
911 /2 = 455 Rest 1
455 /2 = 227 Rest 1
227 /2 = 113 Rest 1
113 /2 = 56 Rest 1

56 / 2 = 28 Rest 0
28 / 2 = 14 Rest 0
14 / 2 = 7 Rest 0
7 / 2 = 3 Rest 1

3 / 2 = 1 Rest 1
0.5 = 0 Rest 1
0 = 0 Rest 0
0 = 0 Rest 0

#### Wandeln Sie die folgende Binärzahl ohne Taschenrechner in die entsprechende Dezimalzahl um: 1011'0110
1x2 hoch 7 = 128
1x2 hoch 5 = 32
1x2 hoch 4 = 16
1x2 hoch 2 = 4
1x2 = 2

182
![[Binary to Decimal.png]]

#### Wandeln Sie die folgende Binärzahl ohne Taschenrechner in die entsprechende Hexadezimalzahl um: 1110'0010'1010'0101
Mit der Tabelle immer 4 Binarys nehmen und umrechnen
1110 = E
0010 = 2
1010 = A
0101 = 5

#### Was ergibt die Addition der beiden binären Zahlen 1101'1001 und 0111'0101? - Beachten Sie, dass für das Resultat ebenfalls nur 8 Binärstellen zur Verfügung stehen.

Die Binary Zahl wird gecarried.
0001 0100 1110

![[Addition.png]]

#### Was könnten die beiden folgenden binären Wert für eine Bedeutung haben?
**a=** 1100'0000.1010'1000.0100'1100.1101'0011
**b=** 1011'1110-1000'0011-1000'0101-1101'0101-1110'0100-1111'1110

Die erste Zahl hat dieselbe Form wie eine IP Adresse, wenn ich die in den DEC Converter eingebe, bekomme ich diese Zahl: 192.65742224454879760742

B sieht von der Schreibweise mit den Strichen sehr aus wie eine MAC-Adresse. Und da diese in Hex angegeben ist, würde ich behaupten, dass dies eine MAC-Adresse sein wird.

#### Für Linux-Fans: Was könnte die folgende in einem Bash-Script entdeckte Zeile für eine Bedeutung haben? ```chmod 751 CreateWeeklyReport```
Hier wird eine Berechtigung vergeben für das File "CreateWeeklyReport" als nächstes wird das wahrscheinlich in die Automatische-Abläufe Liste reingepackt und wöchentlich per Automatik aufgerufen.

#### Dimensionieren Sie für den Matterhorn-Express, wo insgesamt 107 Gondeln die Touristen von Zermatt auf den Trockenen-Steg befördern, die Codebreite des Binärcodes für die Kabinenzählung.
Ich würde sagen das sind 2 4er Stellen. Das kann man festmachen indem man die Bitanzahl hochrechnet. Oder diese Grafik anschaut. Eine Dezimal Zahl die grösser als 256 ist, braucht ine 3. 4er Stelle.

#### Sie untersuchen einen Arbeitsspeicher mit 12-Bit-Adress- bzw. 16-Bit-Datenbus. Welche Speicherkapazität in kiB besitzt dieser? (Hinweis: 1kiB=1024B)
lange geschichte

#### Zwei Geräte sind mit einer seriellen Leitung und zusätzlichem Taktsignal verbunden. Das Taktsignal beträgt 1MHz.

#### Wie viele Bytes pro Sekunde könnten übertragen werden, wenn die Verbindung der beiden Geräte nicht seriell, sondern 8 Bit-parallel wäre?
1,048,576 Bytes

#### Bei den bisherigen Aufgaben zu Binärcodes, handelte es sich immer um positive, numerische Werte. Bei den Programmiersprachen spricht man vom Datentyp "unsigned integer". Bei den Programmiersprachen spricht man vom Datentyp "unsigned integer". Hin und wieder möchte man aber auch die negative Zahlenwelt miteinbeziehen, man nennt dies dann "signed integer", was mit vorzeichenbehafteter Ganzzahl übersetzt werden kann. *(Wobei man gut beraten ist, abzuwägen, ob der Mehraufwand für negative Zahlen tatsächlich gerechtfertigt ist, wie folgendes Beispiel aus der Physik zeigt: Die Celsius-Temperaturskala kennt negative Werte, die Kelvin-Temperaturskala hingegen nicht und beide Sklen messen dieselbe Temperatur. Zum Beispiel entspricht der absolute Temperatur-Nullpunkt (nichts kann kälter sein, dass ist in diesem Fall entscheidend) -273 Grad Celsius aber eben auch 0 Grad Kelvin, Wasser schmilzt bei 0 Grad Celsius bzw. 273 Grad Kelvin und der heutige Sommer bot angenehme 35 Grad Celsius oder eben 308 Grad Kelvin)* Möchte man den binären Zahlenstrahl in den negativen Bereich erweitern, liegt die Versuchung nahe, das erste Bit (MSB) als Vorzeichen u verwenden. Funktioniert leider nicht bzw. nicht in allen Fällen! Die Lösung die funktioniert, nennt man Zweierkomplement. Was darunter zu verstehen ist, wird im Internet unzählige Male erklärt. Nun zur Aufgabe: Wir gehen von einer Verarbeitungsbreite von einem Byte aus. (Datenbusbreite:1Byte)
Zusammengefasst: Wir haben bisher nur positive Binärcodes uns angesehen die positive numerische Werte gefasst hatten. -> unsigned Integer
-255 wäre hier in Binärcode ein signed Integer
Ob das alles den Aufwand gerecht ist, steht jedenfalls in den Sternen da es auch ohne gut funktioniert.

![[Ganzzahlen.png]]

RECHNUNG: +4+-4 = 0
Beispiel: 8bit -> -128bit

Wertigkeit -> da wird das vorderste Bit Minus gerechnet und dann von hinten wieder den Betrag addiert damit das passt.
2er Komplement -> Die Binary Zahl wird umgedreht und am Ende wird noch eine 1 hinzugerechnet.

#### a) Nennen Sie kleinster und grösster Binärwert bzw. Dezimaläquivalent im Falle von unsigned bzw. Vorzeichenlos. -> unsigned = ohne Minus
Der grösste Binärwert ist 4,294,967,295 - Aufgerundet 4,3Mia
Der kleinste Binärwert ist 0

#### b) Nennen Sie kleinster und grösster Binärwert bzw. Dezimaläquivalent im Falle von signed bzw. Vorzeichenbehaftet. -> signed = mit Minus
Der grösste Binärwert ist 2,147,483,647
Der kleinste Binärwert ist -2,147,483,647

#### c) Wandeln Sie die Dezimalzahl +83 in einen vorzeichenbehafteten Binärwert um. (signed)
83 /2 = 41 Rest 1
41 /2 = 20 Rest 1
20 /2 = 10 Rest 0
10 /2 = 5 Rest 0

5 /2 = 2 Rest 1
2 /2 = 1 Rest 0
1 /2 = 0 Rest 1
0 /2 = 0 Rest 0

0101 0011

#### d) Wandeln Sie die Dezimalzahl -83 in einen vorzeichenbehafteten Binärwert um. Signd mit 2er-Komplement:

1010 1100 +1
1010 1101

#### e) Addieren Sie die beiden erhaltenen Binärwerte zusammen. Es sollte 0 ergeben!
0101 0011
1010 1101
0000 0000

Tatsächlich

#### f) Wandeln Sie die Dezimalzahl 0 in einen vorzeichenbehafteten Binärwert um. (signed). Hat Ihre vorangegangene Addition auch diesen Binärwert ergeben?
0000 0000 und ja die Addition hat tatsächlich diesen Wert ergeben.

#### g) Warum können Sie bei der gegebenen Datenbusbreite von 1 Byte die Dezimalzahl +150 nicht in eine vorzeichenbehafteten Binärwert umwandeln? (Ziehen Sie daraus Ihre Lehren für zukünftige Programmiersprachkurse: Immer den korrekten Datentyp in der verlangten Grösse wählen)
Da es einen Overflow gibt, weil die Dezimalzahl einfach nicht reinpasst. 1Byte ist nur 128bit gross und da hat es nicht genug Platz für die 150.

#### Bisher haben wir immer von ganzen Zahlen gesprochen. Oft genügt das in der realen Welt aber nicht. Dazu ein Beispiel: Teile ich die Ganzzahl 1 durch die Ganzzahl 3 und multipliziere sie darauf wieder mit der Ganzzahl 3 erhalte ich, sofern der Compiler/Interpreter nicht trickst, die Ganzzahl 0, was bekanntlich falsch ist. Dies weil das Resultat der Division nicht als 0.3333333 sondern als ganze Zahl 0 (Nachkommastellen werden ignoriert) zwischengespeichert wird. Benötigt wird also ein Datentyp, der mit Fliesskommazahlen (Floating Point Numbers) klarkommt. Wie würden Sie eine solche Fliesskommazahl definieren, und wie sie digital abspeichern? Machen Sie dazu einen Vorschlag.
Das sind Floats! Hier ist ein ganzer Beitrag dazu, ist wirklich interessant.
![[Floats.png]]

#### Erstellen Sie die Wahrheitstabellen für die folgenden Funktionen:
#### a) Logisch UND/AND (mit zwei Eingangs- und einer Ausgangsvariablen)
Die Ausgabevariable ist 1111 1111 wenn die Iteration stimmt.
#### b) Logisch ODER/OR (mit zwei Eingangs- und einer Ausgangsvariablen)
Die Ausgangsvariable ist 1111 1111 wenn nur eine davon richtig ist.
#### c) Logisch NICHT/NOT (mit einer Eingangs- und einer Ausgangsvariablen)
Wenn die Eingangsvariable falsch ist, wird die Ausgangsvariable umgekehrt und True gemacht (111 1111)
#### d) Logisch EXOR (mit zwei Eingangs- und einer Ausgangsvariablen)
kp

#### Thema Speicher
![[Speicher.png]]

#### Eine in der Computertechnik wichtige mathematische Funktion ist die Restwert- oder Modulo-Funktion mit dem in z.B. Java und C verwendeten Operationszeichen %. Versuchen Sie nun die folgende Berechnungen auszuführen. Was stellen Sie fest?

11 % 2 = 1
10 % 2 = 0
10 % 3 = 1
10 % 5 = 0
10 % 9 = 1
Es geht wieder um Einsen und Nullen, als wäre es ein Binärcode!