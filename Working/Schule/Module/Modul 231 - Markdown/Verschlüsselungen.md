#Security
## Public Key
Der Public Key ist einer der zwei Schlüssel die ein Internetbenutzer hat. Normalerweise nutzt man den Public Key als Verschlüsselungsmethode um einen Text "Kahoot über M231_Verschlüsselung" zu verschlüsseln: "bb53719f40b0b5f2e1c655bdb6f52fbcf863474de5623105a858121705f28be6d02829a0c33d627671a75ac60bbb6501be0df4e7ace60b23e08d21853ced4c54"
Der Public Key darf wie es der Name sagt, öffentlich sein. 
## Private Key
Der Private Key ist der zweite der beiden Schlüssel die ein Internetbenutzer hat. Normalerweise nutzt man den Private Key als Entschlüsselungsmethode um einen Hash "bb53719f40b0b5f2e1c655bdb6f52fbcf863474de5623105a858121705f28be6d02829a0c33d627671a75ac60bbb6501be0df4e7ace60b23e08d21853ced4c54" zu entschlüsseln: "Kahoot über M231_Verschlüsselung"
Der Private Key darf unter keinen Umständen rausgegeben werden.
## Hash
Der Hash ist die Zeichenfolge, oder der String, welcher den verschlüsselten Text darstellt, damit keiner ausser die Person mit dem Öffentlichen Schlüssel und dem zugehörigen Privaten Schlüssel, den Text lesen kann. Und ggf verändert.
## Symmetrische Verschlüsselung
Die symmetrische Verschlüsselung erfolgt so: Der Benutzer verschlüsselt den Text und schickt den Schlüssel mit. Das ist ein wenig kompliziert, weil niemand diese Beiden abfangen soll. Das wird verwendet weil es sehr schnell ist.
## Asymmetrische Verschlüsselung
Die asymmetrische Verschlüsselung hingegen funktioniert so, dass der Text wie immer verschlüsselt wird beim Absender. Der Empfänger überschreibt für kurze Zeit den Schlüssel des Empfängers und somit den Text natürlich entschlüsseln kann. Das wird verwendet weil es sehr sicher ist.