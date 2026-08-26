#Java #Codierung 
- Welche Unterschiede gibt es zwischen komplexen und primitiven Datentypen? (Klassen)
Jede Klasse die über ein Attribut definiert ist eine komplexe Klasse
Verwenden Sie komplexe Datentypen, um mehrere Datenwerte in einer einzelnen Zeilen- oder Spaltenposition in einer Umwandlung darzustellen.
Primitiver Datentyp = 1-7 und komplex = Objekte
Objekte sind im Grunde zusammengesetzte Datentypen?
Objekte = Instanzen

- Welchen Unterschied besteht zwischen Objekt und Klassen?
Eine Klasse beschreibt die Variablen, Eigenschaften, Prozeduren und Ereignisse eines Objekts. Objekte sind Instanzen von Klassen. Sie können beliebig viele Objekte erstellen, die Sie benötigen, sobald Sie eine Klasse definiert haben
Ein Objekt (als Exemplar einer Klasse) ist eine Einheit, die nach dem Bauplan der zugeordneten Klasse erzeugt wurde. Ein Objekt verfügt somit über die Attribute, die in der Klasse festgelegt sind. Diesen Attributen können - im Unterschied zur Klasse - Attributwerte zugewiesen werden.

- Wie werden Daten in Objekten abgelegt?
-
### Typenkonversion:
Daher werden in Java implizite Typkonvertierungen nur dann durchgeführt, wenn diese ohne Informationsverlust erfolgen. Dabei muss der Ziel-Datentyp immer einen gleichen oder größeren Wertebereich als der Ausgangs-Datentyp besitzen.
Bei einer erweiternden Konvertierung wird ein Datentyp in einen weiter rechts stehenden Ziel-Datentyp umgewandelt, z.B. short-Datentyp in long-Datentyp. Wird gegen die Pfeilrichtung umgewandelt, also von rechts nach links, dann handelt es sich um eine einschränkende Konvertierung, z.B. von long-Datentyp nach float-Datentyp.
Hinweis: Eine Typumwandlung von dem boolean-Datentyp in einen anderen primitiven Datentyp ist nicht zulässig, ebenso ist eine Konvertierung von primitiven Datentypen und Referenz-Datentypen nicht möglich.
Möchte man jedoch einer int-Variable einen double-Datentyp zuweisen, dann wird die Typumwandlung, aufgrund von Informationsverlust, nicht automatisch durchgeführt. In diesem Fall müsste mit Hilfe des type-cast-Operators die einschränkende Typumwandlung explizit angewiesen werden.
Hinweis: Als Datentyp wird vom Compiler für den Array-Index ein int-Datentyp erwartet, daher können byte-, short– und char-Datentypen als Array-Index verwendet werden. Diese werden dann vom Compiler automatisch in den int-Datentyp konvertiert. Es ist jedoch nicht möglich den long-Datentyp als Array-Index zu verwenden, das hier eine einschränkende Konvertierung durchgeführt werden müsste.
![[Datentyp Konvertionen.jpg]]
![[Type Convention vereinfacht.png]]