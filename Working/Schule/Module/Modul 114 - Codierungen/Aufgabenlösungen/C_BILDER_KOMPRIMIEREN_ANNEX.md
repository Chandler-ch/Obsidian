#Codierung 
*Um ein gewisses Verständnis für die Luminanz-Chrominanz-Beschreibung von Farben zu erhalten, lösen sie die folgenden Aufgaben.* <br>
**RGB 255/255/255 entspricht Weiss und ergibt in YCbCr:** 1 0 0
**RGB 0/0/0 entspricht Schwarz und ergibt in YCbCr:** 0 0 0

**Y:0, Cb:0.5, Cr:0 entspricht der Farbe:** Rot
**Y:0, Cb:-0.5, Cr:0 entspricht der Farbe:** Grün
**Y:0, Cb:0, Cr:0.5 entspricht der Farbe:** Blau
**Y:0, Cb:0, Cr:-0.5 entspricht der Farbe:** Dunkelgrün
**Y:0.3, Cb:0.5, Cr:-0.17 entspricht der Farbe:** Leuchtrot

**Ein RGB-Farbbild benutzt nur die Farbe Weiss als Hintergrund und ein Hellblau mit folgenden Werten: R=33, G=121, B=239 (8 Bit pro Farbkanal). Das Bild soll in ein Graustufenbild umgewandelt werden. Berechnen sie den für das Hellblau entsprechende Grauwert. (8 Bit pro Farbkanal)**
Die Umrechnung funktioniert so: GRÜN * 60%, ROT * 30% und BLAU * 10%
Somit wäre das 33 * 30%, 121 * 60% und 239 * 10% = 106.4 - Graustufenwert = 106. Das wäre dann Y das Graustufenbild was die 4 darstellt, bei 4:1:1

**Berechnen sie, wieviel Speicher eingespart wird, wenn ein Bild mit Subsampling 4:1:1 komprimiert wird.**
Die Hälfte wird eingespart. Von 300% zu 150% indem man 100% (Y) 25% (Cr) und 25% (Cb) nimmt.

**Kann man durch die Bildumwandlung vom RGB- in den YCbCr-Farbraum Speicherplatz einsparen?**
Nein, denn es sind immer noch drei Kanäle mit z.B. 8 Bit Auflösung pro Kanal.

**Kann ein Beamer ein Bild im YCbCr-Farbbereich darstellen?**
Nein! Der Beamer verwendet drei Farbkanäle im additiven Farbsystem. Darum wird RGB benötigt.

**Warum hat bei der Umwandlung eines Farbbildes in ein Graustufenbild der Grünanteil am meisten Gewicht?**
Das menschliche Auge nimmt übermässig viel Grün auf. Das kann von den Jagden kommen, von damals als wir uns noch im Wald versteckt haben. Jedenfalls nehmen wir Grün am meisten auf, weswegen es so stark hier zur Geltung kommt.

**Warum verschlechtert sich die Bildschärfe von 4:1:1-Subsampling gegenüber 4:4:4-Subsampling nicht?**
Da Chroma-Subsampling tatsächlich absolut nichts mit der Bildschärfe zu tun hat. Farben werden einfach nur entzogen und wegen dem Schwarz und Weiss bleibt alles noch bestehen.

**Ein quadratisches 24 Bit RGB Bild mit einer Kantenlänge von 1000 Pixel soll mit 4:1:1 unterabgetastet werden. Wieviel Speicherplatz wird damit eingespart?**
Es verkleinert sich logischerweise um die Hälfte. - 100% 100% 100% zu 100% 25% 25%. Es nutzt nur die Hälfte des Speicherplatzes.

**Was ist der erste Schritt einer JPG Komprimierung?**
Der erste Schritt in der JPG Komprimierung ist Color Space Conversion. Dies Bedeutet, dass die Farben (RGB) in YCbCr umgewandelt werden. Danach kommt das Subsampling.

**Führt die DCT-Transformation zu einer Datenreduktion?**
Nein, DCT alleine führt nie zu Datenreduktion, da es hier in dem Fall immer noch 8x8 Werte beträgt. Erst die anschliessende Quantisierung und der dadurch effiziente RLC bringt eine Datenreduktion.

**Warum erhält man bei einer sehr starken Bildkomprimierung sogenannte Block-Artefakte?**
Wegen der Unterteilung in 8x8 Pixelblöcke, werden diese immer grösser und grösser, bis sich sogesehen die Farbe natürlich immer mehr angleicht und als Quadrate im Bild wahrgenommen werden.

**Was ist der Unterschied zwischen Intraframe- und Interframe-Komprimierung?**
Die Intraframe Komprimierung ist die Komprimierung eines Bildes, während die Interframe Komrpimierung sich mit der Komprimierung einer Bildserie beschäftigt.

*Bei welcher Filmsequenz bietet die Interframekomprimierung mehr Potential zur Datenreduktion?*
**30 Sekunden-Szene mit einem Faultier auf Nahrungssuche**
Hat viel Potential bei der Interframekomprimierung, weil die Bilder sich kaum unterscheiden.

**30 Sekunden-Szene mit der Zieleinfahrt beim Formel-1-Rennen**
Hat wenig Potential da sich die Bilder sehr unterscheiden.

**Sehen Sie Parallelen zwischen Datenbackupkonzepten und Interframe-Komprimierung?**
Ja, auch beim Datenbackup muss immer mal wieder ein Fullbackup (vgl. I-Frame) erstellt werden.