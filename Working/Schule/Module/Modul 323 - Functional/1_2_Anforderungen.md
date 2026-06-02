![[Pasted image 20250522152330.png]]
# Probleme deklarativ umsetzen
<!-- TOC -->
- [Probleme deklarativ umsetzen](#probleme-deklarativ-umsetzen)
  - [Lernziele:](#lernziele)
  - [Anforderungen sollen das WAS beschreiben](#anforderungen-sollen-das-was-beschreiben)
  - [Anforderungen als Funktionen erkennen](#anforderungen-als-funktionen-erkennen)
 
<!-- TOC -->
## Lernziele:
* Ich kann den Unterschied zwischen Anforderungen der imperativen Programmierung und der deklarativen Programmierung erklären
* Ich kann Anforderungen aus der imperativen Programmierung in Anforderungen der deklarativen Programmierung transferieren
* Ich kann Anforderungen als Funktionen erkennen und umsetzen
* Ich kann aus Beschreibungen das WAS ableiten
## Anforderungen sollen das WAS beschreiben
Wir haben kennengelernt, dass in der funktionalen Programmierung nicht das WIE im Vordergrund steht, sondern das WAS.
Nochmals zur Wiederholung: beim WIE beschreiben wir, wie wir ein Problem in Code programmieren. Wir beschreiben die einzelnen Schritte, um das Problem zu lösen.
Wenn wir nur das WAS beschreiben, dann ist das deklarativ. Wir beschreiben das Endergebnis. Wir können dann daraus die entsprechenden Funktionen ableiten.
**Dazu ein einfaches Beispiel:**
*Ich möchte ein Programm, welches 5% Rabatt vom Totalbetrag berechnet.*
Dies ist eine Anforderung, die nicht beschreibt, WIE wir etwas umsetzen sollen, 
sondern nur WAS wir haben möchten.
Überlegen Sie auch, was genau Sie bekommen möchten. 
- Möchten Sie den Endpreis bekommen? 
- Möchten Sie 'nur' den Rabatt-Betragswert zurückerhalten?
Und überlegen Sie, was die dann am Schluss alleine arbeitende Funtion 
bekommen muss, damit sie die Aufgabe erfüllen kann.
Mit dem Verweis auf [Verben in Funktionsnamen](https://gitlab.com/ch-tbz-it/Stud/m323/m323/-/tree/main/01_Einf%C3%BChrung#verben-in-funktionsnamen)
können Sie sich nun eine Funktion ausdenken. 
Vorschläge waren z.B.
- getRabatt()
- calculateDiscount()
- evaluateSalesPrice()
Wir können aus dieser Beschreibung eine Funktion ableiten:
```
f(x) = x * 95 / 100
```
Für jeden Preis x wird uns diese Funktion den korrekten Preis abzgl. Rabatt berechnen.
Und dann überlegen Sie, was Sie der Funktion als Übergabeparameter mitgeben 
wollen oder müssen, damit die Funktion ohne Seiteneffekte (as pure function)
alleine arbeiten kann.
Diese Funktion könnte z.B. so heissen:
```
getDiscountPrice(originalPrice)                      //Funktions-Signatur
  discountPrice = originalPrice * 0.95               //Berechnung
```
 oder 
```
getDiscountPrice(originalPrice,discountRate)          //Funktions-Signatur
  discountPrice = originalPrice * (1 - discountRate)  //Berechnung
```
## Anforderungen als Funktionen erkennen
Wir wollen drei Beispiele von Anforderungen betrachten und daraus die 
möglichen Funktionen ableiten.
**Auftrag:** 
Identifizieren Sie die möglichen Funktionen aus dieser Beschreibung. Sie 
können diese auch schematisch zeichnen.
Beschreiben Sie hier nur die **"Funktions-Signaturen"** (d.h. wie heisst die Funktion? und welcher Input hat sie?). Listen Sie diese auf und vergleichen Sie Ihren Vorschlag mit Ihrem Nachbar. Die Berechnungen werden wir dann in den 
[Aufgaben](https://gitlab.com/ch-tbz-it/Stud/m323/m323/-/tree/main/02_Anforderungen/Aufgaben) umsetzen.
**Beispiel 1: Eine Reise planen**
Wir planen eine Reise durch Europa und möchten, dass der Benutzer 
jeweils die Destinationen für die Reise eingibt.
Zudem soll es möglich sein, eine bereits festgelegte 
Route zu ändern (z.Bsp. wenn Ihr Freund noch einen anderen 
Zwischenaufenthalt möchte).
**Beispiel 2: Wörter mit Punkten bewerten**
Wir wollen eine App, die dem User erlaubt, Wörter einzugeben. 
Jedes Wort erhält für jeden Buchstaben einen Punkt, solange der 
Buchstabe nicht "a" ist. Zudem wollen wir eine Liste ausgeben, 
sortiert nach den Wörtern mit der höchsten Punktzahl.
**Beispiel 3: Autorennen**
Wir möchten eine App, welche für ein Auto-Rennen die gesamte 
Zeit für alle Runden berechnet. Die App soll auch die Durchschnittszeit 
pro Auto berechnen. Die erste Runde wird nicht mitgezählt, da es sich 
hier um eine "Warm-up" Runde handelt.
Implementieren Sie dann diese Beispiele in einer Programmiersprache wie Scala:
[**Aufgaben**](https://gitlab.com/ch-tbz-it/Stud/m323/m323/-/tree/main/02_Anforderungen/Aufgaben).