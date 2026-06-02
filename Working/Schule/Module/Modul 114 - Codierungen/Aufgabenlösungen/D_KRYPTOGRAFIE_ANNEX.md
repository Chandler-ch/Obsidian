#Codierung #Security 
## Symmetrische Verschlüsselungstechnik
*Schon der römische Feldherr und spätere Kaiser Julius Cäsar kannte den folgenden Verschlüsselungstrick und nutzte ihn bei seinen geheimen Botschaften: Ersetze jeden Buchstaben durch den, der eine bestimmte Anzahl Stellen später im Alphabet folgt! Somit konnte Cäsar effektiv geheime Botschaften übermitteln, wie z.B. diese Zitate: <br> GHU DQJULII HUIROJW CXU WHHCHLW GLH ZXHUIHO VLQG JHIDOOHQ LFK NDP VDK XQG VLHJWH WHLOH XQG KHUUVFKH*

**Benutzen Sie nun Ihr CrypTool1 und finden Sie heraus, um welche Zitate es sich handelt! Die Rotationschiffre ist übrigens ein klassisches, symmetrisches Verfahren. Nun aber nicht einfach drauflos probieren. Machen Sie etwas Kryptoanalyse mit einem ASCII-Histogramm.**
Die Häufigste Ziffer im Alphabet ist "E". Demnach suchen wir nach dem Häufigsten Buchstaben im Text und schauen wieviel Buchstaben später dieser vorkommt. In dem Fall ist es "H". H ist 3 Buchstaben später als E dran und demnach ist der gesamte Text einfach 3 Buchstaben nachhinten gerückt worden.

**Um etwas warm zu laufen, verschlüsseln wir, diesmal ohne Cryptool, das Wort BEEF mit dem Schlüsselwort AFFE. Wer will, kann sich hier noch an einer Entschlüsselung des Geheimtexts WRKXQT mit dem Schlüsselwort SECRET versuchen.**
Dies ist ein anspruchvolles Verfahren, was schwer aus dem Kopf zu lösen ist, aber unser Codewort wäre bei dieser Aufgabe: BJJJ

**Verschlüsseln sie die Dezimalzahl 4711 von Hand als XORStromchiffre. Der binäre Schlüssel lautet: 1000'1101. Zur Kontrolle entschlüsseln sie die erhaltene Chiffre wieder.**
Unser Key ist 1000'1101 <br>
Die Zahl ist 0001'0010'0110'0111 <br>
Das Ergebnis in dem Fall ist: 1001'1111'1110'1010
*Mit dem Cryptool1 kann man mithilfe von relativ kurzen Schlüsseln und längerem Text, sehr gut die Verschlüsselungen automatisch herausfinden. Ist der Schlüssel aber mehrere Zeilen lang, wird es sehr schwer für das Programm, diesen Key herauszufinden.
## Asymmetrische Verschlüsselungstechnik
**Spielen sie in Cryptool1 einen Schlüsseltausch gemäss Diffie-Hellman durch. Experimentieren sie mit verschiedenen, auch eigenen Parametern.** <br>
Das ist ein gutes Prinzip zum erklären. Ich und Bob halten beide einen Private Key. Diesen Key werd ich nun zusammenmischen mit dem Public Key des anderen. Danach bekomme ich irgendwas und dieses wird dann mit der anderen Person getauscht. Diese andere Person kann dann mit ihrem Private Key dieses Gemisch entschlüsseln und bekommt dann einen String zustande, der auf den private Schlüssel der Person abgepasst ist.

**RSA-Verschlüsselung: <br> Erzeugen sie zwei asymmetrische Schlüsselpaare: Eines für «Muster Felix» und eines für «Hasler Harry» <br> Verschlüsseln Sie nun eine Nachricht für Muster Felix und versuchen sie danach, den Text als Hasler Harry, danach als Muster Felix zu entschlüsseln. <br> Was stellen sie fest?**
Die Option ist bei mir aus unerfindlichen Gründen leider ausgegraut, aber ich kann mir gut vorstellen, dass Hasler Harry hier den Text hätte entschlüsseln können.

**Im Gegensatz zum Diffie-Hellman-Verfahren (für Schlüsseltausch) kann RSA einen kompletten Text verschlüsseln. Sehen sie sich dazu die RSA-Demo an.**
Ich kann einen langen Text eingeben und diesen Verschlüseln lassen mithilfe von mehreren Zufallsgeneratoren wie es scheint: <br>
Somit wird aus "Ich gebe Harry einen Hustler", dieser lange Verschlüsselungsstring: "49873 # 22028 # 51552 # 41646 # 00089 # 07539 # 33764 # 07539 # 41646 # 42816 # 45045 # 51764 # 51764 # 39074 # 41646 # 07539 # 37343 # 48257 # 07539 # 48257 # 41646 # 42816 # 23248 # 45972 # 53474 # 38993 # 07539 # 51764"

**Moderne Verschlüsselungsverfahren arbeiten hybrid. Schauen sie sich dazu die beiden Demos zu RSA-AES an.**
Hybrid ist das Zusammenspiel von beiden Seiten. Einerseits gibt es hier einen Symmetrischen Part und andererseits einen Asymmetrischen. Hierbei wähle ich ein beliebiges Dokument aus, welches ich verwenden werde um die Verschlüsselung durchzuführen. Als nächstes generiere ich mir einen Session-Key und wähle den Asymmetrischen Schlüssel von Harry Hasler aus. <br>
Als nächstes verschlüssele ich das Dokument mithilfe des Session Keys, was eine symmetrische Verschlüsselung ergibt. Den asymmetrischen Schlüssel von Harry kombiniere ich nun mit dem Session Key von vorhin. Am Ende habe ich ein verschlüsseltes Dokument und einen verschlüsselten Session Key. Um nun die Verschlüsselung zu vollenden kombiniere ich beides miteinander und habe das Dokument verschlüsselt.
![RSA-AES](RSA-AES.png)
**Dokument signieren: Erstellen sie ein kurzes Dokument und signieren sie dieses. <br> Nehmen sie am signierten Dokument eine kleine Änderung vor und überprüfen sie die Signatur erneut. Was stellen sie fest?** <br>
Selbst wenn man etwas im Dokument anpasst, die Signatur bleibt dieselbe. Das bedeutet, wenn jemand das Dokument im nachhinein zu etwas bösem ändert, bleibt die Signatur trotzdem bestehen! Das ist pretty bad.