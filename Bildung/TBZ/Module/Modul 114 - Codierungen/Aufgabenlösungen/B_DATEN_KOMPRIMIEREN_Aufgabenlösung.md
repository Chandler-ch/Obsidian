#Codierung 
**Huffman-Algorithmus: Wir beschäftigen uns hier mit sogenannten Baumstrukturen. Kennen sie noch andere Gebiete in der IT, wo Baumstrukturen zur Anwendung kommen?**
Bei den Verkabelungen in einem Computerverkabelungssystem, gibt es auch ein Baumssystem, bei welchem die Computer nach unten mehr werden. <br>
Ein anderes Beispiel wäre der Morsecode, der ebenfalls aufgrund von Tönen, automatisch in eine Baumstruktur gepackt wird. Je nachdem welcher Ton kommt, werden weniger Möglichkeiten möglich sein. Dies geht immer nach unten, bis nur noch eine Möglichkeit offen liegt.

**Beim Huffman handelt es sich sogar um eine spezielle Baumstruktur, nämlich einem sogenannten binären Baum. Was unterscheidet einen binären Baum von einem nicht binären Baum?**
Dateifiles, nicht-binärer Baum ist zb ein Filessystem mit mehr als nur 2 Möglichkeiten.
Ein binärer Baum ist genauer in der Struktur und kann besser erkennen, wann ein Buchstabe zuende ist und wann es weitergeht. Ausserdem ist er sehr platzsparend und hat theoretisch mehrere mögliche Zusammensetzungen.

**RLC: Wie könnte die Komprimierung ausschauen, wenn es sich anstatt um ein Schwarz/Weissbild, um ein Farbbild handelt?**
Es wird so gehandhabt, dass bei jeder Farbänderung die Pixel geändert werden. 11 Pixel Weiss, dann 2 Schwarze Pixel, dann wieder 5 Weisse Pixel etc.
Das heisst, solange die Übergänge nicht mehr werden, verbraucht es auch nicht mehr Bytes!
Da aber in dem Beispiel mehr Farbübergänge passieren, verbraucht es mehr Bytes.
![Picutre](RLC.png)

**Benachbarte Pixel mit identischer Farbe werden ja bei RLC bekanntlich nicht einzeln genannt, sondern zu einer Anzahl zusammengefasst wie z.B. 11xGrün, 6xBlau, 3xWeiss etc. oder in binärer Schreibweise 1011Grün, 0110Blau, 011Weiss. Welche Bitbreite (1011Grün ergäbe 4 Bit) wäre bei einem quadratischen Bild mit 20 Pixel Kantenlänge sinnvoll?** 
Die RLC Schreibweise wäre sinnvoll. Da es immer mehr als 3x die gleichen Pixel hat, ergäbe diese Schreibweise sinn, da somit Pixel gespart werden würden.

**Was wäre, wenn dieses Bild nur aus einer Farbe besteht?**
Dann könnte man das ganze Bild in einem RLC-geschriebenen Byte zusammenfassen.

**RLC: Sie erhalten diesen RL-Code: *0101 0001 1110 0100 1001 0010 0100 1001 0010 0101 1001 0110 0100 1001 0010 0100 1001 0010 001* Folgendes ist ihnen dazu bekannt: Es handelt sich um eine quadratische Schwarz-Weiss-Rastergrafik mit einer Kantenlänge von 8 Pixel. Es wird links oben mit der Farbe Weiss begonnen. Eine Farbe kann sich nicht mehr als siebenmal wiederholen. Zeichnen sie die Grafik auf. Was stellt sie dar?**
Wenn sich eine Farbe nicht mehr als 7x wiederholen kann, ist die Bitbreite 3. *8 4 2* <br>
-> Excel File Farben 

**Erstellen sie die LZW-Codierung für das Wort «ANANAS» und überprüfen sie mit der Dekodierung ihr Resultat.**
-> Excel File LZW

**Erstellen sie die BWT-Transformation für das Wort ANANAS und überprüfen sie mit der Rücktransformation ihr Resultat.**
S2N3A1
oder
SNNAAA1 <br>
-> Excel File BWT

**Sie erhalten den Code IICRTGH6 in der Burrows-Wheeler-Transformation. Welches Wort verbirgt sich dahinter?**
Richtig <br>
-> Excel File BWT

**Wir wollen die Effizienz bei der ZIP-Komprimierung untersuchen. Dazu sollen sie ASCII-Textdateien erstellen**
*Die erste enthält 10, die zweite 100, die dritte 1000, die vierte 10'000 und die fünfte 100'000 ASCII-Zeichen. Machen Sie das mit Textgeneratoren, damit die Zeichen möglichst zufällig sind.* <br>
*Kopieren sie jede dieser fünf Textdateien in eine eigene ZIP-Datei. In der Folge erhalten sie fünf ZIP-Dateien.*

**Werten sie nun in einer EXCEL-Tabelle die erforderlichen Speichergrössen aus: ASCII-Datei-Grösse zu ZIP-Datei-Grösse. Versuchen sie nun, ihr Resultat zu interpretieren bzw. zu begründen.**
So, die ZIP Dateien sind bei der ersten deutlich grösser. Die anderen ZIP Dateien sind allesamt kleiner bis zur 100'000 Zeichen ZIP-Datei die sich nur auf 4000 Bytes beschränkt. Ich denke da wurde eine Codetabelle mitgereicht, sodass die erste dadurch mehr Speicher bekam und alle darüber lohnten sich viel mehr um diese Codetabelle einzufügen.

**Nun legen wir noch einen drauf: Erstellen sie eine ASCII-Textdatei mit 100'000 Zeichen. Diesmal aber nicht zufällig (random) befüllt, sondern ausschliesslich mit dem Buchstaben A, danach zippen sie. Vergleichen sie nun die beiden ZIP-Dateien. Wie erklären sie sich den Unterschied der Speichergrössen?**
Normal hat es 97,8kB. Gezipt sind es nur noch kleine 223B. Dadurch vergrössert sich mein Verdacht, dass die Komprimierung mit CodeTabellen passiert.