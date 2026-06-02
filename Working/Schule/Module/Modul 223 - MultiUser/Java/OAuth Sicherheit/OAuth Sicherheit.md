#Security #JWT #HTTP 
#### Tokens
- Access Tokens
Erlaubt den Zugriff auf eine Ressource. 
Das Access Token hat jeweils eine **relativ kurze** Gültigkeitsdauer. Während dieser Gültigkeit hat die API keine Möglichkeit zu erkennen, wenn ein Benutzer die Rechte nicht mehr benutzt.
- Refresh Token
Erlaubt es, neue Tokens beim Identify Server zu beziehen.
Beim Beziehen der neuen Tokens prüft der Identity Server, ob der Benutzer nach die entsprechenden Berechtigungen hat. Daher ist hier eine **längere** Gültigkeitsdauer akzeptabel.
Es wird jeweils das Access- und das Refresh-Token aktualisiert. So kann erreicht werden, dass ein Benutzer bei regelmässiger Nutzung sich nie neu einloggen muss.

----

HTTP ist **stateless**. Das bedeutet, dass der Server mehrere Requests vom selben Client nicht erkennt.
Es gibt unterschiedliche Möglichkeiten wie sich ein Client (zb JavaScript Frontend) beim Backend zu erkennen geben kann:
- Basic Auth
Benutzername und Password wird bei jedem API-Request mitgeschickt. Dies ist nicht geeignet für den Schutz einer API.
- Session-Cookie
Beim Login schreibt der Server ein Cookie. Dieses wird bei jedem Request mitgegeben.
- OAuth (Open Authorization)
Dies ist ein Standard zur Autorisierung. Nutzt ein **JSON Web Token**, welches im Authorization Header von HTTP mitgegeben werden kann.
- Integrated Windows Authentification
Anmeldung gegenüber dem Windows Active Directory über Kerberos.

#### Sicherheit
Das Token erhält die nötigen Informationen (Claims), damit Applikationen die Berechtigungen des Nutzers korrekt ermitteln können.
Der Inhalt des Tokens kann von jedem gelesen werden (da es in der Regel nicht verschlüsselt ist). Daher dürfen sensible Daten wie Passwörter niemals im Token gespeichert werden.
Nur **nicht-sensible** Daten, wie Benutzerrollen, Gültigkeitsdauer und Benutzer-ID, sollten im Token gespeichert werden.