#Testing
### Ich kenne die Elemente einer Teststrategie
-**Testobjekte** mit einer kurzen Auflistung aus welchen Teilen die Software besteht
-> Komponente oder Teil des Programmes, was getestet wird. Typische Testobjekte sind Programmmodule oder Klassen.
-> Es können aber auch DB-Skripte, Kommandozeilenskripte etc. sein.

-**Auflistung** was genau getestet wird (welche Funktionen zu testen sind, bzw. Und welche nicht getestet werden
-> Testfälle sind quasi das Herzstück des Testkonzepts
-> Dabei gibt es funktionale und nicht-funktionale Testfälle.
-> **Funktionale Testfälle** sind Funktionen, die vom Kunden davor selber als Anforderung definiert wurde.
-> **nicht-funktionale-Testfälle** sind Funktionen, die nicht unbedingt was mit der Applikation zu tun haben. Z.B. Performance-Tests
-> Es gibt **Abstrakte Testfälle**, bei denen wir keine eigenen Aus- oder Eingaben haben, sondern nur mit Operationen wie >< etc. arbeiten.
-> Es gibt **Konkrete Testfälle**, bei denen wir mit Wertangaben arbeiten.

-**Testmethode** auswählen
-> Es gibt vor allem **Whitebox** und **Blackbox** Testfälle.
-> **Whitebox** Testfälle sind üblicherweise auf der Unit Testing Ebene ausgeführt, was bedeutet, dass Code sichtbar ist.
-> **Blackbox** Testfälle hingegen werden so ausgeführt, dass der Benutzer den Code nicht kennt bzw. er wurde schon deployed und ist nicht sichtbar. Normalerweise werden diese Tests von einem Team (Benutzer) ausgeführt, welche das ganze dann noch Dokumentieren.

-Welche **Testinfrastruktur** verwendet wird
-> Eine Reihe an Tools können hier verwendet werden. Welche genau werden wir im späteren Verlauf noch kennenlernen.

- Ich kann den Unterschied zwischen abstrakten und konkreten Testfällen erklären
Konkrete Testfälle werden mit Eingaben gefüttert und man bekommt deswegen auch Ausgaben zurück. Bei abstrakten Testfällen wird dabei nur mit den Daten gespielt, welche schon in der Funktion drin sind. Grösser & Kleiner als oder === zum Beispiel.

- Ich kenne den Unterschied zwischen funktionalen und nicht-funktionalen Testfällen und kann Beispiele nennen
Funktionale Testfälle werden vom Kunden selbst als Anforderungen gestellt und deswegen ausführlich und im Programm getestet. Nicht-Funktionale Testfälle werden dagegen "ausserhalb" vom Programm getestet, wie zum Beispiel Last oder Performance Tests.

- Ich kann Testmethoden erklären
Es gibt 2 verbreitete Testmethoden die wir kennen. Einmal Whitebox Testing und einmal Blackbox Testing. Man kann sich das wirklich gut bildlich vorstellen, da bei Whitebox Testings z.B. UnitTests im Programm geschrieben werden und man den Code sieht und live anpasst. Beim Blackbox Testing hingegen ist der Code verdeckt und man testet den schon compilierten Code mit seinem UI. Meistens testet der Code auch nicht der Ersteller selber, sondern eine andere Gruppe an Personen, die danach auch einen umfassenden Bericht über die Schnittstellen schreibt.