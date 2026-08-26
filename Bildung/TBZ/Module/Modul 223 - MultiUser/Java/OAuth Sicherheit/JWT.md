#Security #JWT #Diagramm #Quarkus
Der **Java Web Token** wird dafür genutzt, dass man sich Authentifizieren kann.
### 3 Auths
- Authentisierung
Man zeigt die ID, dass man sich ausweisen kann.

- Authentifizierung
Der Bodyguard schaut sich die ID an und checkt ob das mit mir Übereinstimmt.

- Autorisierung
Mir wird Zugriff zur VIP Lounge erteilt, da ich dafür eingeladen wurde.

#### Sequenzdiagramm
1. Der Benutzer greift auf eine Webseite zu. Die Webseite merkt dass der Benutzer nicht eingeloggt ist und leitet diesem zum Identity Server weiter.
2. Der Benutzer **authentifiziert** sich auf dem Identity Server
3. Der Identity Server gibt ein signiertes **Token** mit Claims (zb Benutzergruppe) zurück. Dieses Token nennt sich **JSON Web Token (JWT)**.
4. Das Token wird bei jedem API Request mitgegeben.

bild hier noch einfügen vom word


##### Wie kann die API sicherstellen, dass der Token vom Identity Server kommt?
Der Identity Server **signiert** das Token. Für das Signieren wird ein **privater Schlüssel** (private Key) benötigt. Der private Schlüssel darf nie geteilt werden.
Die API **validiert** das JWT mit der Signatur. Dafür wird der **öffentliche Schlüssel** (public Key) verwendet.
- Manipulation: Versucht ein Angreifer den Inhalt des Tokens zu ändern, stimmt die Signatur nicht mehr überein und die API lehnt das Token ab.


#### Implementation in Quarkus
1. Dependencies von Quarkus JWT hinzufügen
2. Private & Public RSA Schlüssel erstellen und im Projekt speichern
3. application.properties JWT spezifikationen
4. JWT-Token-Generierung HashSetFile copy pasten
5. JWT-Token-Generierung GET Endpunkt copy pasten
6. random swagger.io erstellen zum testen
