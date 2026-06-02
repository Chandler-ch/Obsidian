# Ziele von verteilten Systemen
![[Pasted image 20250909164603.png]]
# Typische Systemkomponenten in verteilten Systemen
![[Pasted image 20250909165306.png]]
# Lokale Entwicklungsumgebung (Vagrant und VM-Provider, Terraform, Docker Swarm, Kubernetes)

### Engines für den Betrieb virtueller Maschinen (VM)

Der folgende Abschnitt befasst sich nur mit verteilten Systemen, die mit einzelnen Servern (VMs) realisiert wurden. Container werden im nächsten Kapitel behandelt.
Die folgende Tabelle ist nicht abschliessend, gibt aber einen Überblick über mögliche Software-Lösungen, die es erlauben VMs auf dem lokalen Rechner zu betreiben:

| Software             | Beschreibung                                                                                                                                                                                                                                                                                                                            |
| -------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Oracle VM VirtualBox | VirtualBox ist eine weit verbreitete OpenSource-Lösung, die von Oracle gepflegt und weiterentwickelt wird.  <br>[https://www.virtualbox.org/](https://www.virtualbox.org/)                                                                                                                                                              |
| Hyper-V              | Ist von Microsoft und im Windows bereits mit integriert. Ab Windows 10 steht Hyper-V im System zur Verfügung.  <br>[https://learn.microsoft.com/de-de/virtualization/hyper-v-on-windows/about/](https://learn.microsoft.com/de-de/virtualization/hyper-v-on-windows/about/)                                                             |
| VMWare               | VMWare ist eine proprietäre Lösung, die aber weit verbreitet ist. VMWare war eines der ersten Unternehmungen überhaupt, die eine Engine für virtuellen Maschinen entwickelte und gilt auch heute noch als führend in dem Bereich (auch im Zusammenhang mit Clustering und VMs).  <br>[https://www.vmware.com/](https://www.vmware.com/) |
| KVM, QEMU            | KVM steht für Kernel-based Virtual Machine und QEMU für Quick Emulator. Beide werden häufig in Kombination und vor allem unter Linux eingesetzt. Die Unterschiede und das Zusammenspiel der beiden wird unter [https://cloudzy.com/blog/qemu-vs-kvm/](https://cloudzy.com/blog/qemu-vs-kvm/) erklärt.                                   |
Wird ein verteiltes System lokal für die Entwicklung aufgesetzt, dann bedeutet dies, dass alle VMs für alle vorhandenen und im Testing involvierten Systemkomponenten aufgebaut und richtig konfiguriert werden müssen. Dies kann unter Umständen ein relativ zeitintensives Unterfangen sein, sofern dies nicht automatisiert geschieht.

Für das automatisierte Setup der verschiedenen Systemkomponenten (VMs) in einem verteilten System kann beispielsweise **Vagrant** verwendet werden (**Terraform** wäre auch eine Möglichkeit, ist aber dann eher auf das Deployment eines verteilten Systems auf der Produktivumgebung gedacht, weshalb wir **Terraform** hier nicht weiter betrachten). Bei **Vagrant** wird beschreibend angegeben, welche VMs und welche Netzwerke angelegt werden sollen. 
Es wird zudem angegeben welcher "Provider" für das Anlegen der VMs verwendet werden soll. Unter Provider versteht man, auf welcher VM-Engine die VMs und das Netzwerk zwischen den VMs aufgebaut werden soll. Wird beispielsweise **VirtualBox** als Provider verwendet, dann werden die VMs innerhalb von **VirtualBox** erstellt (bei Hyper-V analog in Hyper-V, etc.) und können im Anschluss auch über die VirtualBox-Oberfläche überprüft und verwaltet werden.
### Containerumgebungen

Eine zweite Möglichkeit ist es nicht virtuelle Maschinen (VMs), sondern Container zu verwenden. Im [Modul 347](https://gitlab.com/ch-tbz-it/Stud/m347) haben Sie den Umgang mit Containern bereits ausführlich kennengelernt. Deshalb hier nur kurz zur Repetition eine Übersicht der relevanten Software / Technologien:

- Docker: Container-Engine (neben Docker gäbe es auch noch andere wie beispielsweise PodMan)
- Kubernetes: Orchestrierungslösung für Container. Diese gibt es in verschiedenen Varianten auch als "single-node"-Cluster für die lokale Entwicklung.

Docker Swarm ist hierbei die viel simplere und einfachere Version von Kubernetes

# Erkennen von systembestandteilen in einem Monolith (Migration hin zu verteiltem System)
Als Monolith ist Datenhaltung und Logik alles in einer Applikation enthalten. Wenn die Applikation nun auf eine verteilte Applikation umgebaut werden soll, müssen erst die logisch zusammengehörenden Einheiten erkannt werden. Im vorliegenden Beispiel wären dies:

- Lagerpositionen (inkl. Datenhaltung)
- Produktverwaltung (inkl. Produktdaten)
- Logging der Lagerbewegungen (inkl. Logdaten)
    - Einbuchen von angelieferten Produkten
    - Ausbuchen von ausgelieferten Produkten
    - Verändern der Lagerposition von bestehenden Produkten
- Suche nach Produkten

Wichtig bei verteilten Systemen ist, dass die Daten und die Logik die zusammengehört in der Regel gemeinsam losgelöst werden. Üblicherweise werden deshalb mehrere Datenbanken angelegt (Für Lagerpositionen, Produktdaten, Logdaten und gegebenenfalls Suchhistorie jeweils eine). Die Datenbanken und auch die Logik-Teile werden dadurch kleiner und überschaubarer.

# Anforderungen und Wahl der richtigen Speicherlösung
Wenn die Datenhaltung nicht hochverfügbar sein muss, dann bietet sich eine Netzwerkspeicherlösung für die Speicherung der Daten an. Im Prinzip handelt es sich bei einem Netzwerkspeicher um eine auf einem Dateiserver freigegebenes Netzlaufwerk, das in anderen Systemen (Windows / Linux) als Netzlaufwerk eingebunden werden kann.

Konkret bedeutet dies, dass die Systemkomponente ihre Daten im gemounteten Netzlaufwerk ablegt. Das verwendete Protokoll für das Mounten des Netzlaufwerks sorgt anschliessend dafür, dass die Daten auf den entfernten Dateiserver kopiert bzw. von dort heruntergeladen werden.

Die folgenden Protokolle / Technologien kommen im Bereich von Netzwerkspeicher häufig vor:

- **SMB (server message block):** Wurde durch Microsoft geprägt. Ist auch unter dem Begriff Samba bekannt und ist für Linux-Systeme vorhanden.
- **CIFS (common internet file system):** Ist eine veraltete Version bzw. Abspaltung von SMB und sollte heute nur noch in Ausnahmefällen eingesetzt werden. Anstatt CIFS sollte SMB (wenn möglich in der aktuellsten Version) zum Einsatz kommen.
- **NFS (network file system):** Ist eine Alternative zu SMB. Der Fokus liegt aber weniger auf der Freigabe von Ressourcen im Allgemeinen, sondern eher Freigaben vom Dateisystem. SMB im Vergleich zu NFS kann auch beispielsweise Drucker freigeben (nicht nur Files).
- **iSCSI (internet Small Computer System Interface):** Wird häufig im Zusammenhang mit NAS (Network Attached Storage) oder SAN (Storage Area Network) als Protokoll für die Freigabe des Netzwerkspeichers verwendet. iSCSI arbeitet auf Blocklevel. D. h. der Speicher wird als Blockdevice wie eine physische Festplatte freigegeben. Geräte die iSCSI nutzen müssen auf den Speicher - ähnlich wie bei einer Festplatte - erst ein Filesystem (Partition) darauf instanziieren, um konkrete Files lesen und speichern zu können. Üblicherweise wird iSCSI im zusammenhang mit dem Speichern von Festplattenabbildern von virtuellen Maschinen (VM's) verwendet.

Möchten Sie sich hier weiter zu den Unterschieden vertiefen, finden Sie unter Quellen weiterführende Links und Artikel, die weitere Details zu den unterschiedlichen Protokollen beschreiben.

# Cluster-Filesystem und Split-Brain-Problematik
Bei einem Cluster-Filesystem handelt es sich um ein Dateisystem welches gegen aussen als eine logische Einheit auftritt. Im Hintergrund werden die Daten aber auf mehreren physisch getrennten Servern abgelegt und unter diesen Synchron gehalten.

Ziel eines Cluster-Filesystems ist die Hochverfügbarkeit der Daten. Ein weiteres Ziel ist die Skalierbarkeit des Filesystems. Dadurch, dass die Daten auf mehrere Knoten im Cluster verteilt werden (mehrere Kopien der Daten), kann ein Node im Cluster ausfallen, ohne dass das Gesamtsystem dadurch ausfallen würde. Weil auf mehreren Knoten Kopien der Daten vorliegen, können viele gleichzeitige Zugriffe auf die verschiedenen Nodes im Cluster verteilt werden (Lastenverteilung). Somit lässt sich das System einfach skalieren.
### Split Brain Problematik
Im Falle eines Ausfalls eines Knotens (auf Englisch Node) oder auch der Verbindungen zwischen Knoten kann es zu einer sogenannten "split brain"-Situation kommen. Wenn beispielsweise ein Cluster mit zwei Knoten vorliegt und die Netzwerkverbindung zwischen den beiden Knoten ([Cluster Interconnect](https://de.wikipedia.org/wiki/Cluster_Interconnect)) ausfällt, aber nicht die Netzwerkverbindung zu den Benutzern, dann denkt jeder der beiden Knoten, der andere Knoten wäre ausgefallen. Wenn Benutzer nun weiter auf beide Knoten ihre Daten schreiben (hinzufügen, entfernen, verändern), dann laufen die Datenbestände auseinander, weil Schreibvorgänge auf den einen Knoten nicht mehr auf den anderen Knoten repliziert werden. Dadurch entsteht ein inkonsistenter Datenbestand (beide Knoten sehen nur die eigenen Änderungen an den Daten aber nicht die des anderen Knotens im Cluster). Nachdem die Verbindung zwischen den beiden Knoten wiederhergestellt wird, müssten die Daten wieder zu einem konsistenten Zustand zusammengeführt werden. Automatisiert ist dies jedoch nicht möglich. Es wäre eine manuelle Arbeit und deshalb mit unverhältnismässig hohem Aufwand verbunden.

Um die Problematik zu umgehen, gibt es die folgenden Lösungsansätze:

- **Mehr als 50% der Knoten sichtbar:** Wenn ein Ausfall passiert, dann darf der Cluster bzw. der Clusterteil nur dann seinen Dienst weiter anbieten, wenn er noch mehr wie 50% aller im Cluster befindlichen Knoten erreichen kann. Wenn beispielsweise 5 Knoten in einem Cluster existieren und der Cluster bricht in zwei Teile (einmal 2 Knoten und einmal 3 Knoten), dann steht nur noch der Teil des Clusters mit 3 Knoten (3/5 aller bestehenden Nodes im Cluster sichtbar) weiterhin zur Verfügung für die Nutzung. Die 2 anderen Knoten übernehmen dann den Datenbestand der Dreiergruppe, sobald die Verbindung wiederhergestellt werden konnte. Der Fachbegriff für diese Art der Problemlösung ist [Quorum](https://de.wikipedia.org/wiki/Quorum_\(Informatik\)).
- **Auslastung der Cluster-Teile**: Die Auslastung der noch verfügbaren Clusterteile (bzw. die Auslastung vor dem Ausfall - also dort hin wo die meisten Verbindungen hin offen waren), kann ebenfalls als Kriterium verwendet werden um zu entscheiden, welcher Teil des Clusters weiterlaufen darf.
- **Witness host:** Es kann ein zusätzlicher Host (der Zeuge) ausserhalb des Clusters platziert werden, der die Metadaten des Clusters enthält und diesen von aussen überwacht und bei einem Split-Brain-Szenario entscheidet, welcher Teil des Clusters weiterleben darf. VMWare verwendet diesen [Lösungsansatz](https://www.bdrsuite.com/blog/vsan-stretched-cluster-features-and-functionality/) bei deren System (vSAN).

# GraphQL SDL / OpenAPI case mit Fragen zu Schnittstellenbeschreibung
### GraphQL
~~~c
# Das Schema beschreibt eine einfache API für ein ToDo-List-System.
type Query {
    # Holt alle ToDos
    todos: [Todo!]!
    
    # Holt ein einzelnes ToDo nach ID
    todo(id: ID!): Todo
}
type Mutation {
    # Fügt ein neues ToDo hinzu
    addTodo(input: AddTodoInput!): Todo
    
    # Löscht ein ToDo nach ID
    deleteTodo(id: ID!): Boolean
}
type Todo {
    id: ID!
    title: String!
    completed: Boolean!
}
input AddTodoInput {
    title: String!
    completed: Boolean
}
~~~

um eine Schnittstelle zu verwenden:
~~~c
query {
  todo(id: "3") {
    title
    completed
  }
}
~~~
![[Pasted image 20250911153736.png]]

### OpenAPI
~~~yaml
openapi: 3.0.0
info:
  title: ToDo API
  version: 1.0.0
  description: Eine einfache API für eine ToDo-Liste.
paths:
  /todos:
    get:
      summary: Holt alle ToDos
      responses:
        '200':
          description: Eine Liste von ToDos
          content:
            application/json:
              schema:
                type: array
                items:
                  $ref: '#/components/schemas/Todo'
    post:
      summary: Fügt ein neues ToDo hinzu
      requestBody:
        description: Die Details des neuen ToDos
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/AddTodoInput'
      responses:
        '200':
          description: Das neu hinzugefügte ToDo
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Todo'
  /todos/{id}:
    get:
      summary: Holt ein einzelnes ToDo nach ID
      parameters:
        - in: path
          name: id
          required: true
          schema:
            type: string
      responses:
        '200':
          description: Ein einzelnes ToDo
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Todo'
        '404':
          description: ToDo nicht gefunden
    delete:
      summary: Löscht ein ToDo nach ID
      parameters:
        - in: path
          name: id
          required: true
          schema:
            type: string
      responses:
        '200':
          description: Erfolgreich gelöscht
        '404':
          description: ToDo nicht gefunden
components:
  schemas:
    Todo:
      type: object
      properties:
        id:
          type: string
        title:
          type: string
        completed:
          type: boolean
    AddTodoInput:
      type: object
      properties:
        title:
          type: string
        completed:
          type: boolean
          ~~~~
    
Abfrage:
~~~yaml
{
  "data": {
    "todo": {
      "id": 3,
      "title": "Einkaufen",
      "completed": false
    }
  }
}
~~~

# JSON, XML und Base64
~~~json
{
  "produkt": {
    "id": 101,
    "name": "Kabellose Maus",
    "beschreibung": "Eine schlanke und moderne kabellose Maus mit ergonomischem Design.",
    "preis": 29.95,
    "währung": "CHF",
    "auf_lager": true,
    "kategorien": ["Elektronik", "Zubehör", "Computer"],
    "eigenschaften": {
      "batterielaufzeit": "12 Monate",
      "verbindung": "Bluetooth",
      "farbe": "Schwarz"
    }
  }
}
~~~

~~~xml
<produkt>
  <id>101</id>
  <name>Kabellose Maus</name>
  <beschreibung>Eine schlanke und moderne kabellose Maus mit ergonomischem Design.</beschreibung>
  <preis>29.95</preis>
  <währung>CHF</währung>
  <auf_lager>true</auf_lager>
  <kategorien>
    <kategorie>Elektronik</kategorie>
    <kategorie>Zubehör</kategorie>
    <kategorie>Computer</kategorie>
  </kategorien>
  <eigenschaften>
    <batterielaufzeit>12 Monate</batterielaufzeit>
    <verbindung>Bluetooth</verbindung>
    <farbe>Schwarz</farbe>
  </eigenschaften>
</produkt>
~~~

![[Base64Zeichensatz.png]]

# Publisher/Subscriber-Pattern und Message-Broker
Beim Publisher/Subscriber-Pattern (auch Pub/Sub-Pattern genannt) geht es darum, dass ein Publisher Nachrichten oder Ereignisse sendet, ohne dabei die Subscriber direkt anzusprechen oder zu kennen. Subscriber können bestimmte Arten von Nachrichten oder Ereignissen abonnieren und erhalten die Nachrichten, sobald neue Nachrichten zur Verfügung stehen, die zu ihren Abos passen.

Das Publisher/Subscriber-Pattern wird oft durch ein **Message Broker** oder **Event Bus** implementiert. Dabei ist ein Event Bus etwas einfacher gestrickt und leitet die Nachrichten in der Regel direkt weiter. Ein Message Broker bietet zusätzliche Funktionalitäten wie beispielsweise das Zwischenspeichern von Nachrichten bis diese durch die Subscriber empfangen werden können. Dadurch werden Publisher und Subscriber auch zeitlich voneinander unabhängig. Ein Vergleich zwischen Message Broker, Event Bus und Message Queue (alle tun sehr ähnliche Dinge) der etwas mehr in die Tiefe geht, ist in diesem [Artikel](https://pandaquests.medium.com/difference-between-event-bus-message-queue-and-message-broker-a8630a8823f7) zu finden.

### [](#message-broker)Message Broker

Ein Message Broker ist eine Middleware bzw. ein Vermittler, der zwischen zwei Systemkomponenten vermittelt und diese voneinander unabhängiger macht (entkoppelt). Ein Message Broker ist in der Lage die Dienste zeitlich voneinander zu entkoppeln (dank Zwischenspeicherung der Nachrichten). Je nach Features, die der Message Broker bietet, kann er aber auch die Nachrichten vom Format her konvertieren. Beispielsweise erwartet der eine Service XML der andere JSON. So kann der Message Broker die Konvertierung übernehmen. In folgendem [Wikipedia-Artikel](https://en.wikipedia.org/wiki/Message_broker) ist ein Diagramm zu finden, wie die Kommunikation zwischen dem Message Broker und den einzelnen Systemkomponenten funktioniert. Ebenso enthält der Artikel eine Liste von konkreten Implementierungen der "Message Broker Idee".

Je nach angebotenen Features eines konkreten Message Brokers kann dieser auch eine Lastenverteilung anbieten. Wenn beispielsweise mehrere Subscriber von einer Message-Queue Nachrichten beziehen und der Message Broker in der Lage ist sicherzustellen, dass jede Nachricht nur genau von einem Subscriber empfangen werden kann, dann könnten Arbeitsanweisungen in Message Queues erfasst und dann durch mehrere Subscriber parallel abgearbeitet werden. Dabei kann der Message Broker auch bei den Nachrichten priorisieren und filtern und so noch besser die Abarbeitung der Nachrichten steuern.

# Kerberos, SAML, OpenID Connect und oAuth
Für das Identity and Access Management gibt es einige unterschiedliche Protokolle die eingesetzt werden. Hier eine Auswahl der bekanntesten:

- Kerberos
- SAML (Security Assertion Markup Language): Alternative zu OpenID Connect, XML wird für Protokolldaten eingesetzt
- OpenID Connect (OIDC) und oAuth (oAuth 2.0): OpenID Connect verwendet bzw. erweitert das oAuth-Protokoll
### Kerberos
Integrated Windows Authentication / Kerberos gives the end-user access to Atlassian products without entering a username or password. It is typically used in an enterprise Local Area Network (LAN) and is the preferred choice for Windows domains and Microsoft Desktop environments.

IWA / Kerberos requires that client machines have access to a Key Distribution Center (KDC), which in the Windows environment generally means Active Directory. For security reasons, AD is generally inaccessible outside the local network/corporate intranet, making Kerberos mainly applicable within a company network.

### SAML and OIDC
Security Assertion Markup Language (SAML) and OpenID Connect (OIDC) are the most widely used federation protocols for web-based single sign-on, and Kantega SSO Enterprise supports both. These protocols are secure and work across remote networks and federate user identities across domains. They allow you to log in to your Atlassian Application through an identity provider service, such as AD FS, Azure AD, Google, Okta, AWS, Keycloak, and many more.

Diese Protokolle arbeiten teilweise mit sogenannten Tokens. Ein Token ist ein kryptografischer Schlüssel, der mit zusätzlichen Informationen verbunden werden kann.

### To begin, what’s the difference Between OAuth, OpenID Connect, and SAML?

It is important to note that OAuth 2.0 is an authorization framework, not an authentication protocol. OAuth 2.0 uses scopes for granular access and allows usage of back-channel communication from server-to-server in its authorization code flow, for exchanging information, which mitigates risk of sensitive data exposure on the user's browser.

OpenID Connect (OIDC) is an authentication protocol and an identity layer built on top of OAuth 2.0. It does everything OAuth does but adds identity verification and profile information on top of the authorization code flow. It uses JSON Web Tokens (JWT), and an authentication event will contain an ID token, to provide identity information of the user that logged in.

SAML is independent of OAuth, relying on an exchange of messages to authenticate in XML SAML format, as opposed to JWT. Even though OpenID is a modern alternative to SAML, SAML is still the most common choice for SSO for most enterprise applications.

The table below summarizes the differences between SAML and OIDC:

SAML relies on browser redirects, which does not work well in native mobile apps. However, note that many mobile apps, including the Jira Server Mobile and Confluence Server Mobile apps, are built using embedded web views. In this scenario, SAML will work perfectly fine.

Because OIDC is a layer placed upon the OAuth framework, OpenID Connect can provide a built-in layer of authorization, which prompts a user to first consent to what the service provider can access.

![table_saml_oidc.png](https://www.kantega-sso.com/cms/uploads/table_saml_oidc_f224b7cfd5.png)

The login screenshots below show how such user consent is requested. First, the user must authenticate, and if it is their first login, a consent screen is displayed, requesting permission to retrieve personal user data.

![login-auth.png](https://www.kantega-sso.com/cms/uploads/medium_login_auth_c8f9e76025.png)

### Combine Kerberos with other SSO mechanisms

It is perfectly fine to combine IWA with other SSO mechanisms such as SAML or OpenID Connect (OIDC). In such a combination, IWA provides hassle-free login experiences when the user is present at his desktop machine in the office, while SAML / OIDC enables the user to log in when they are on the go outside the office or when accessing from cellphones or other non-Kerberos compatible devices.

### Multi-factor Authentication (MFA)

Both SAML and OIDC providers can be configured to make use of Multi-factor Authentication (MFA).
### Combining multiple authentication mechanisms

Tailored for use with Atlassian Jira, Confluence, Bitbucket and Bamboo, Kantega SSO Enterprise allows you to set up multiple identity providers concurrently and use SAML and OIDC in combination with other authentication mechanisms such as Kerberos and traditional username/password logins.
# Tokenbasierte Authentifizierung / Autorisierung (JWT)
Diese Protokolle arbeiten teilweise mit sogenannten Tokens. Ein Token ist ein kryptografischer Schlüssel, der mit zusätzlichen Informationen verbunden werden kann. Beispielsweise werden beim JWT (JSON Web Token) - einer konkreten Implementierung eines Tokens - Informationen über die Autorisierung (also die Information auf was zugegriffen werden darf, welche Aktionen ausgeführt werden dürfen und für wie lange) im Token verschlüsselt abgelegt.

Wird JWT eingesetzt, dann wird das Token durch den Autorisierungsserver (AS) ausgestellt, nachdem der Benutzer und dessen Berechtigungen geprüft wurden und dem Benutzer die gewünschten Rechte gewährt werden. Damit der Autorisierungsserver sicherstellen kann, dass niemand seine Tokens fälschen kann, wird das Token mit dem Private-Key des Autorisierungsservers verschlüsselt. Der Ressourcenserver kann dann das Token prüfen, indem er den öffentlichen Schlüssel des Autorisierungsservers verwendet, um die im Token enthaltenen Daten zu prüfen und den Zugriff zu gewähren. Für den Austausch von Schlüsselinformationen wird ein zusätzliches Format "JSON Web Key" (JWK) verwendet. Weiterführende Links zur genauen funktionsweise von JWT sind unter Quellen aufgeführt.

# WAF und Einsatz von KI für mehr Sicherheit (Vor/Nachteile)
### WAF - Web Application Firewall

Gerade bei veralteten Applikationen ist es nicht immer möglich, die bekannten Schwachstellen auch tatsächlich zu schliessen. In diesen Fällen kann es sinnvoll sein, dass Sie eine WAF (Web Application Firewall) einsetzen, die die Ausnutzung von Schachstellen verhindert. Die Schwachstellen bleiben dabei in der veralteten Systemkomponente bestehen. Die zusätzliche Systemkomponente (die WAF), die Sie in Ihr verteiltes System einfügen verhindert jedoch, das Angriffe Schaden anrichten können.

**Wichtig:** Auch wenn Sie eine WAF einsetzen, darf das kein Anlass für Sie sein, neue Applikationen ohne Blick auf die Sicherheit umzusetzen. Es darf nicht dazu führen, dass Sie selbst durch unachtsamkeit Schwachstellen schaffen und der Meinung sind, die WAF wird das Problem schon regeln. Die WAF ist als Ergänzung gedacht und soll nicht die generell saubere und sichere Programmierung bei neuen Applikationen oder neuen Applikationsteilen ersetzen.

Damit eine Application Firewall das Gesamtsystem aber wirklich sicherer macht, muss diese richtig konfiguriert werden. Eine Application Firewall muss immer an die Gegebenheiten der konkreten Applikation angepasst werden. Applikationsentwickler kennen ihre Applikationen, die Sie betreuen und müssen entsprechend den Plattformentwicklern beim Einrichten der WAF helfen, dass diese die Ausnutzung der in der Legacy-Applikation vorhandenen Schwachstellen auch tatsächlich stoppt.

Bei WAFs kann auch künstliche Intelligenz (KI) zum Einsatz kommen, um beispielsweise manipulierte Benutzeranfragen zu erkennen und zu blockieren, die beispielsweise XSS oder SQL-Injection zum Ziel haben.

### [](#einsatz-von-ki---segen-oder-fluch)Einsatz von KI - Segen oder Fluch?

Künstliche Intelligenz (KI) ist gut in der Mustererkennung. Angriffe auf ein verteiltes System (bzw. Angriffe ganz generell) hinterlassen Spuren in den Logfiles und auf den Systemen. Diese Muster sind für Menschen teils sehr schwer zu erkennen. Dabei kann die KI optimal unterstützen.

Die KI kann aber nicht nur beobachtend und berichtend eingesetzt werden. Sie kann auch automatisiert, beim Erkennen von verdächtigem Verhalten, Systeme abschotten bzw. neue Zugriffsregeln definieren, um Bedrohungen einzudämmen oder allenfalls nachdem das verdächtige Verhalten endet die Massnahmen wieder rückgängig zu machen.

Sobald die KI jedoch selbstständig die Sicherheit optimieren kann, öffnet dies neue Türen für Angriffe. Die KI lernt Gut und Böse aufgrund von Trainingsdaten zu unterscheiden. Manchmal lernen die Systeme auch von den Produktivdaten. Gelingt es einem Angreifer die Trainingsdaten so zu manipulieren, dass die KI nicht lernt Angriffe zu verhindern, sondern diese als gutartige Tat anzusehen - als Normalbetrieb - dann kann durch Einsatz von KI mehr Schaden wie Nutzen entstehen.

Ein weiterer Aspekt bei KI ist, dass die KI immer einen "Black-Box"-Charakter hat. Niemand kann mit Bestimmtheit sagen, warum eine KI entscheidet wie sie entschieden hat und ob Sie bei ähnlicher leicht veränderter Datenlage nicht komplett anders entscheidet, weil sie in den Unterschieden ein neues Muster erkennt.

Aus diesen Gründen ist es nie sinnvoll KI in sicherheitsrelevanten Bereichen ohne die ständige Überwachung durch den Menschen in Einsatz zu bringen. Der Mensch muss beurteilen, ob die KI die Daten in den verschiedenen Fällen richtig interpretiert und auch richtig auf mögliche Bedrohungen reagiert. Die KI sollte deshalb als Unterstützung des Menschen und nicht als seinen Ersatz gesehen werden. Dafür stecken die Systeme noch zu sehr in den Kinderschuhen.