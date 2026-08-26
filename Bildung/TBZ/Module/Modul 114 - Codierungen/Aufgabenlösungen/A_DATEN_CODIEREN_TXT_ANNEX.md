#Codierung 
# Lösungen zum TXT Teil des Abschnittes A.
**Suchen sie im Internet nach einer Webseite, wo Unicode-Zeichen gelistet sind und merken bzw. notieren sie sich den Link.** <br>
Dieser Link hier führt zu einer sehr guten Webseite, die die Zeichen sehr übersichtlich und geordnet auflistet. <br> https://symbl.cc/en/unicode/table/#cjk-unified-ideographs
## ZIP Datei Tasks <br>
Ich erhalte 3 Textfiles und muss herausfinden welche in ASCII, welche in UTF-8 und welche in UTF-16 codiert ist.

**Welche der Dateien ist nun ASCII-codiert, welche UTF-8 und welche UTF-16 BE-BOM?** 
Ich öffne die Dateien in Notepad++ und kann vom Encoding Tab ablesen, in was für einer Codierung diese stecken.
Textsample1 ist ASCII - Textsample2 ist UTF-8 - Textsample3 ist UTF-16

**Alle drei Dateien enthalten denselben Text. Aus wie vielen Zeichen besteht dieser?**
Dieser Text besteht tatsächlich aus 68 Zeichen.

**Was sind die jeweiligen Dateigrössen? Wie erklären Sie sich die Unterschiede?**
Passend zur Zeichengrösse ist die Byteanzahl des Texsample1 68 Bytes.
Der Textsample2 hingegen hat eine Grösse von 71 Bytes
Als letztes, der Textsample3 hat die grösste Grösse mit 138 Bytes.
Ich denke mal das hat mit der Reichweite der Codierungen zu tun. Da ASCII weniger Zeichen hat als die anderen Beiden, liegt sie in der Filegrösse zuunterst von den 3 Files. Je grösser das Codierungssystem darunter ist, desto grösser ist auch die Byte-Anzahl. Der Byteindex ist einfach weniger.

**Bekanntlich ist UTF-8 in den ersten 128 Zeichen deckungsgleich mit ASCII. Untersuchen sie nun die beiden HEX-Dumps und geben sie an, welche Zeichen unterschiedlich codiert sind.**
Hex-Dump des Textsample1 (ASCII): <br> *5061726974 E   474205363687765697A 65722D4672616E6B656E207A75204575 726F2062656465757465743A20313030 43484620656E74737072656368656E20 313030 80     2E* <br>
Hex-Dump des Textsample2 (UTF-8): <br> *5061726974 C3A 474205363687765697A 65722D4672616E6B656E207A75204575 726F2062656465757465743A20313030 43484620656E74737072656368656E20 313030 E282AC 2E* <br>
So, im ersten Abschnitt haben wir eine unterschiedliche Codierung: <br> *E zu C3A* und das Ende *80 zu E282AC*.

**Was bedeuten die beiden Ausdrücke, denen wir z.B. bei UTF-16 begegnen: Big-Endian (BE), Little-Endian (LE)?**
Das sind quasi zwei Wege um MultiBytes Wörter zu organisieren. Basically wenn wir ein Wort haben mit dem Hex-Wert von 0x12345678 dann wird es im Big Endian so gehandhabt: 12 34 56 78 und im Little Endian so: 78 56 34 12. Eine umgekehrte Ordnung. 

**Im Notepad++ kann man unter dem Menüpunkt Codierung von ASCII zu UTF umschalten. Spielen sie damit etwas herum und notieren sie sich, was in der Darstellung jeweils ändert.**
Es kommen komische Zeichen auf, die genau an den Stellen waren, bei welchen sich die Hex-Codes nicht übereingestimmt haben.
![ASCIItoUTF](ASCIItoUTF.png)
Umgekehrt tauchen komische Zeichen auf die wahrscheinlich an der Stelle im ASCII Code zutreffen, aber im HexCode woanders wären.
![UTFtoASCII](UTFtoASCII.png)
**Für Anspruchsvolle: Der UTF-8-Code kann je nach Zeichen ein, zwei, drei oder vier Byte lang sein. Wie kann der Textreader erkennen, wann ein UTF-8 Zeichencode beginnt und wann er endet? Untersuchen sie dies anhand der beiden Textsamples und lesen sie in z.B. Wikipedia die entsprechende Theorie zu UTF-8 durch. Tipp: Startbyte und Folgebyte.** <br>
Sind die höchsten beiden Bits eines Bytes 11, handelt es sich um das Startbyte eines Mehrbytezeichens, sind sie 10, um ein Folgebyte. Ein Beispiel: 1110xxxx 10xxxxxx 10xxxxxx 110101010
## QR Codes
**Einfacher QR-Code erstellen und lesen**
![QRCode](qrcode.png)
**Zusammengesetzte Daten in einem QR-Code** <br>
*Ihre Firma wird mit dem Design von Tickets für ein Fussballstadion beauftragt. Das*
*Eintrittsticket soll mit einem QR-Code versehen sein, der alle wichtigen Informationen*
*zur Buchung enthält. Dies soll ermöglichen, das Ticket jederzeit und überall von*
*Offline-QR-Readern lesen und überprüfen zu lassen bzw. Zugang zu den*
*Stadionbereichen zu gewähren. Das Ticket soll die folgenden, codierten*
*Informationen enthalten:*
*a. Datum und Uhrzeit der Veranstaltung*
*b. Fortlaufende, alphanumerische Ticketnummer (Ticketnummern seit Tag-0)*
*c. Numerische Sitzplatznummer (Jeder Sitzplatz hat eigene Nummer)*
*d. Tribünensektor A-Z (Für einfache Platzeinweisung der Besucher)*
*e. ID- oder Passnummer des Besuchers (Tickets nicht übertragbar)*
**Überlegen sie sich, ob das Ticket fälschungssicher ist. Braucht es allenfalls noch eine Prüfziffer, Checksum etc.?** <br>
Ich denke mal er ist relativ fälschungssicher. Man kennt ja die normale WebseiteURL nicht die hingeleitet wird und ausserdem stell ich es mir schwer vor, diesen QR-Code von Hand mit Einzeldaten, nachzumachen.
Ich hab irgendwie nicht mehr als das hier gefunden, was mich ein Event erstellen lässt aber ich bin mir sicher das obere Funktioniert und ich kann es mir gut vorstellen.
![qr](QR.png)
## Notizen
Schauen wir uns mal den HexEditor an, Hexed.it und dann laden wir jpeg hinein und alle Bits in der Datei werden angenommen. Er versucht den Bildtext zu analysieren und Tags zu finden jedoch vieles bekommt er nicht hin. Er sieht zb Photoshop und sieht dass dieses Bild aus Photoshop stammt.
Nimmt er die zweite Datei, Text.txt und öffnet das im Hexed.it und sieht in diesem File die HEX ASCII Zeichen zu den richtigen Buchstaben die eingefügt werden.
Im HEX Editor kann man auch mit HEX den Text schreiben.
HEX ist eine einfachere Binärdarstellung. 1 HEXstelle ist 4 Bits. 
Ein A oder ein Buchstabe ist wie ein Bild. Dieses Bild wird dargestellt durch die Umwandlung von HEX in dem jeweilligen ASCII oder UTF-X Codierung. -> Alphanumerisch