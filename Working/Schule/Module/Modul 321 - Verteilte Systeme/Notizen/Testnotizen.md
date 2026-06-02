==Skalierbarkeit bedeutet, es müssen von jeder Systemkomponente mehrere redundant (not used anymore) vorhanden sein, damit ein Failover gemacht werden kann, wenn eine der Systemkomponenten ausfallen sollte.==
-NEIN
###### *ChatGPT:*
*Deine Definition vermischt zwei verschiedene Konzepte: **Skalierbarkeit** und **Redundanz/Fehlertoleranz**.*

*👉 **Skalierbarkeit** bedeutet, dass ein System so ausgelegt ist, dass seine Leistungsfähigkeit durch das Hinzufügen weiterer Ressourcen (z. B. Server, Instanzen, Speicher, Rechenleistung) erhöht werden kann. Es geht also darum, **mit steigender Last mitzuwachsen** – entweder vertikal (mehr Leistung pro Komponente) oder horizontal (mehrere Instanzen derselben Komponente).*

*👉 **Redundanz** bzw. **Hochverfügbarkeit (High Availability, HA)** meint, dass von einer Komponente mehrere Exemplare vorhanden sind, sodass bei einem Ausfall automatisch ein Failover(automatische oder manuelle Wechsel von einer ausgefallenen Systemkomponente auf eine andere) stattfinden kann. Das dient der **Zuverlässigkeit**, nicht der Skalierbarkeit.*


==Wenn zwei physische Rechner eines verteilten Systems in zwei unterschiedlichen Räumen aber im selben Rechenzentrum stehen, spricht man bereits von einer geografischen Verteilung.==
-NEIN
*🔹 **Geografische Verteilung** bedeutet:*
- *Systeme befinden sich an **unterschiedlichen Standorten**, oft in **verschiedenen Städten oder Regionen**.*
- *Ziel: Schutz vor **Standortausfällen** wie Stromausfall, Brand, Überschwemmung, großflächige Netzstörung etc.*

==Für jede verteilte Applikation (egal was der Zweck der Applikation ist) wird immer eine gemeinsame zentrale Datenbasis benötigt.==
-NEIN
 *🔹 Fall 1: Gemeinsame zentrale Datenbasis*
- *Typisch bei **klassischen Client-Server-Architekturen** oder **Monolithen**, die auf mehrere Server verteilt werden.*
- *Beispiel: Ein Online-Shop mit mehreren Webservern, die alle auf dieselbe zentrale Datenbank zugreifen.*   
- *Vorteil: **Konsistenz** ist einfach sicherzustellen.*
- *Nachteil: Die zentrale Datenbank kann zum **Single Point of Failure** und zum **Flaschenhals** werden.*

*🔹 Fall 2: Verteilte Datenhaltung (keine zentrale Datenbasis)*
- *Viele moderne verteilte Systeme nutzen **verteilte Datenbanken** oder **lokale Datenhaltung**.*
- *Beispiel:*
    - ***Microservices**: Jeder Service hat seine eigene Datenbank („Database per Service“).*
    - ***Content Delivery Networks (CDN)**: Kopien von Daten werden weltweit verteilt, um schnelle Zugriffe zu ermöglichen.*
    - ***Blockchain / Peer-to-Peer-Systeme**: Jeder Knoten hält seine eigene Kopie der Daten, es gibt keine zentrale Datenbank.*

==Mithilfe eines Message Brokers kann eine einfache Lastenverteilung umgesetzt werden.==
-JA
*Ein **Message Broker** (z. B. RabbitMQ, Kafka, ActiveMQ, NATS) nimmt Nachrichten von **Produzenten** (Sendern) entgegen und verteilt sie an **Konsumenten** (Empfänger).*
- *Mehrere **Konsumenten** können auf dieselbe **Queue** zugreifen.*
- *Der Broker sorgt dafür, dass die Nachrichten **gleichmäßig auf die Konsumenten verteilt** werden („Work Queue Pattern“).*
- *Dadurch wird die **Last automatisch verteilt**, ohne dass der Produzent wissen muss, wie viele Konsumenten es gibt.*

---

==Komponenten wie Identity Provider, MFA oder oAuth gehören zu IAM (Identity Access Management).==
-JA
*Typische IAM-Komponenten:*
- ***Identity Provider (IdP)***
    - *Verantwortlich für die zentrale Verwaltung und Authentifizierung von Identitäten (z. B. Active Directory, Azure AD, Keycloak).*
    - *Bietet oft Single Sign-On (SSO).*
- ***MFA (Multi-Faktor-Authentifizierung)***
    - *Ergänzt die Authentifizierung um zusätzliche Faktoren (z. B. Passwort + Token oder Passwort + Fingerabdruck).*
    - *Erhöht die Sicherheit enorm.*
- ***OAuth / OpenID Connect (OIDC)***
    - ***OAuth 2.0**: Standard für Autorisierung – regelt, welche Anwendungen im Namen eines Nutzers auf Ressourcen zugreifen dürfen.*
    - ***OIDC (OpenID Connect)**: Erweiterung von OAuth 2.0 für Authentifizierung – Nutzer kann sich mit einer externen Identität (z. B. Google, Microsoft) anmelden.*
- ***Access Management***
    - *Policies und Rollen, die regeln, welche Benutzer welche Rechte haben (z. B. Role-Based Access Control – RBAC, Attribute-Based Access Control – ABAC).*

|     |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| --- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
|     | ==Vagrant und Terraform sind für Benutzerverwaltung und Berechtigungen (IAM) innerhalb eines verteilten Systems zuständig.==                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
|     | -NEIN                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
|     | *### 🔹 **Vagrant***<br>*- Ein Tool zur **Entwicklung und Provisionierung von Entwicklungsumgebungen**.*<br>*- Hauptsächlich genutzt, um **virtuelle Maschinen lokal** aufzusetzen (z. B. mit VirtualBox, VMware).*    <br>*- Typischer Einsatz: Entwickler können schnell identische Testumgebungen aufsetzen.*<br>*- **Kein Fokus auf IAM** – es geht nicht um Benutzer- oder Rechteverwaltung, sondern um Infrastruktur für Entwickler.*<br>*---*<br>*### 🔹 **Terraform***<br>*- Ein **Infrastructure-as-Code (IaC)**-Tool von HashiCorp.*<br>*- Nutzt deklarative Konfigurationen, um **Cloud- oder On-Prem-Infrastruktur** zu erstellen (z. B. Server, Netzwerke, Datenbanken, Load Balancer).*<br>*- Terraform kann **IAM-Ressourcen in Clouds** (z. B. AWS IAM-Policies, Azure Roles) konfigurieren, aber:*<br>    *- Das ist nur **ein Anwendungsfall**.*<br>    *- Terraform selbst ist **kein IAM-System**, sondern ein Tool, um Infrastruktur (inkl. IAM-Komponenten) bereitzustellen.* |
==Mit einem Ceph-Cluster kann ein über mehrere Nodes verteiltes Filesystem erstellt werden und bietet dadurch HA (high availability).==
-JA
 *🔹 Wie Ceph funktioniert*
- ***CephFS**: das eigentliche verteilte Dateisystem.*
- ***RADOS** (Reliable Autonomic Distributed Object Store): das zugrunde liegende verteilte Objektspeichersystem.*
- *Daten werden **auf viele Nodes verteilt und repliziert**.*
- *Fällt ein Node aus, bleiben die Daten über andere Kopien verfügbar.*

 *🔹 Eigenschaften von Ceph*
- ***Skalierbar**: man kann einfach weitere Nodes hinzufügen → mehr Speicher + mehr Durchsatz.*
- ***Selbstheilend**: erkennt fehlerhafte oder fehlende Daten und repliziert sie automatisch neu.*
- ***Hochverfügbar**: keine „Single Point of Failure“ durch verteilte Architektur.*
- ***Flexibel**: Ceph bietet drei Hauptschnittstellen:*
    - ***CephFS** → verteiltes POSIX-Dateisystem*
    - ***RBD (RADOS Block Device)** → virtuelle Blockgeräte für VMs*
    - ***RGW (RADOS Gateway)** → S3- und Swift-kompatibler Objektspeicher*


==Im Zusammenhang mit Service-Management existieren die Fachbegriffe **service discovery** und **service registry**, die beide Synonyme für dasselbe sind.==
-NEIN
*🔹 **Service Registry***
- *Eine **Datenbank/Verzeichnis**, in dem Informationen über verfügbare Services gespeichert sind:*
    - *Service-Name*
    - *Netzwerkadresse (IP/Port, DNS)*
    - *Version, Metadaten*
- *Beispiel: **Consul, Eureka, etcd, Zookeeper***
- *Ohne Registry wüssten Clients nicht, **wo** sie die Services finden.*

*🔹 **Service Discovery***
- *Der **Prozess**, wie ein Client oder ein anderer Service die benötigten Informationen über Services **findet**.*
- *Es gibt zwei Ansätze:*
    1. ***Client-side discovery**: Der Client fragt die Registry direkt ab und entscheidet, welchen Service-Endpoint er nutzt.*
    2. ***Server-side discovery**: Der Client fragt einen **Load Balancer oder API-Gateway**, der selbst die Registry kennt und die Weiterleitung übernimmt.*

 *🔹 Zusammenspiel*
- ***Service Registry** = die Datenbank*
- ***Service Discovery** = der Vorgang, diese Datenbank zu nutzen, um Services zu finden*

---

==Vagrant ist eher für Applikationsentwickler (Virtualisierung lokaler verteilter Systeme) und Terraform für Plattformentwickler (deployment von verteilten Systemen auf Cluster) vorgesehen.==
-JA
 *🔹 **Vagrant***
- *Zielgruppe: **Applikationsentwickler***
- *Zweck: Bereitstellung **lokaler Entwicklungsumgebungen***
- *Basis: arbeitet mit Virtualisierungs-Engines wie **VirtualBox, VMware, Hyper-V** oder Containern (Docker).*
- *Typisch:*
    - *„Ich brauche schnell eine VM, die genauso aussieht wie auf dem Server.“*
    - *Fokus auf **lokale Virtualisierung** und **einfaches Provisioning**.*
- *Kein Fokus auf produktive Cluster oder Cloud-Infrastruktur.*

*🔹 **Terraform***
- *Zielgruppe: **Plattformentwickler, DevOps, Cloud- und Infrastruktur-Teams***
- *Zweck: **Infrastructure as Code (IaC)** → definiert, provisioniert und verwaltet Infrastruktur.*
- *Nutzt Provider für **Clouds (AWS, Azure, GCP)**, **Container-Orchestrierung (Kubernetes)**, **Netzwerkgeräte**, u. v. m.*
- *Typisch:*
    - *„Ich deploye ein komplettes Cluster mit Netzwerk, Load Balancer, VMs und Datenbanken.“*
    - *Fokus auf **verteilte produktive Systeme**.*


==Terraform wird hauptsächlich für die ist die Orchestrierung von Containern verwendet.==
-NEIN

---

![[Working/Schule/Module/Modul 321 - Verteilte Systeme/Notizen/Bilder/grafik.png]]

==Unter Zeile 9 und 21 wird definiert, dass die VMs je einen Privaten Netwerkadapter haben sollen. Privat bedeutet in diesem Zusammenhang, dass vom Hostrechner aus nicht auf die IPs der VM zugegriffen werden kann sondern nur von einer VM auf die andere über die definierten IPs kommuniziert werden kann.==
-JA

==Terraform ist (im Gegensatz zu Vagrant) für IaC mit Fokus auf den Aufbau von Produktivumgebungen (beispielsweise in der Cloud) gedacht.==
-JA
- ***Vagrant** richtet sich eher an Entwickler:innen, die schnell reproduzierbare **lokale Entwicklungsumgebungen** brauchen (meist mit VMs oder Containern). Fokus: Dev/Test.*
- ***Terraform** dagegen ist ein **Infrastructure as Code (IaC) Tool**, das providerübergreifend (AWS, Azure, GCP, VMware, Kubernetes etc.) ganze **Produktivumgebungen** automatisiert bereitstellt und verwaltet. Fokus: Infrastruktur-Lifecycle in echten Umgebungen (Plan → Apply → Destroy).*

*Der Hauptunterschied:*
- *Vagrant = lokale, temporäre Entwicklungsumgebungen*
- *Terraform = skalierbare, versionierbare Infrastruktur in Cloud oder Rechenzentrum*


==Mit Vagrant.configure("2") wird festgelegt, dass die Syntax des folgenden Blocks (Zeile 2-29) der Version 2 entspricht.==
-JA
bedeutet:
- Mit `"2"` wird die **Konfigurationssyntax-Version** angegeben.
- Aktuell ist **Version 2** die übliche und empfohlene Variante. Sie unterscheidet sich von Version 1 in einigen Details (z. B. Syntax für Provider und Netzwerke).
- Der Block `do |config| ... end` enthält dann alle Anweisungen, die dieser Version entsprechen (z. B. Box-Definitionen, Provider-Einstellungen, Port-Forwardings, Provisioner usw.).

==Die Zeilen 2-5 legen die Leistungsmerkmale für die erste der beiden VMs (test1) fest.==
-NEIN

---

==Der zentrale Datenbankserver braucht nur dann ein Failover oder ein Clustering innerhalb eines verteilten Systems, wenn Hochverfügbarkeit (HA) des verteilten Systems eine Anforderung an das System ist.==
-JA

==Temporäre Daten, die nur durch eine Systemkomponente verwendet werden, müssen zentral gespeichert werden.==
-NEIN
- **Temporäre Daten**, die **nur von einer einzelnen Systemkomponente genutzt** werden, müssen **nicht zentral gespeichert** werden.
    - Sie können lokal in der Komponente (z. B. im RAM, auf lokaler Platte, in einem Cache) gehalten werden.
    - Zentrale Speicherung würde hier unnötige Komplexität und Abhängigkeiten schaffen.
- **Zentral gespeichert** sollten nur Daten werden, die
    - von **mehreren Komponenten** gemeinsam benötigt werden,
    - für **Persistenz** wichtig sind (z. B. Transaktionsdaten, Logs mit Nachweispflicht),
    - oder wo **Zugriffskontrolle/Verfügbarkeit** zentral sichergestellt werden muss.

|     |                                                                                                                                                                              |
| --- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
|     | ==Dank einem Cluster-Dateisystem lässt sich eine "georedundanz" erreichen - jedoch nur dann, wenn die Nodes im Cluster in unterschiedlichen geografischen Regionen liegen.== |
|     | -JA                                                                                                                                                                          |
**Georedundanz** (Schutz gegen den Ausfall eines ganzen Standorts) erreichst du nur dann, wenn die beteiligten Cluster-Nodes **in verschiedenen geografischen Regionen/Rechenzentren** betrieben werden.


==Fallen bei einem Cluster die **Cluster Interconnect** Verbindungen aus, so kann dies zu einem **Split-Brain** führen, wenn **keine** speziellen Schutzmassnahmen ergriffen wurden.==
-JA
- Die **Cluster Interconnects** (Netzwerkverbindungen zwischen den Cluster-Nodes) dienen zur **Koordination und Synchronisation**.
- Wenn diese Verbindungen ausfallen, sehen die Nodes die jeweils anderen nicht mehr → jeder Node könnte annehmen, er sei der „einzige überlebende“ und eigenständig weiterarbeiten.
- Das führt zum **Split-Brain-Szenario**: Mehrere Nodes arbeiten unabhängig weiter, wodurch es zu **Inkonsistenzen** in den Daten kommt.

|     |                                                                                                               |
| --- | ------------------------------------------------------------------------------------------------------------- |
|     | ==Wenn eine zentrale Datenbasis nötig ist, sollte auf jeden Fall ein Cluster-Dateisystem eingesetzt werden.== |
|     | -NEIN                                                                                                         |
|     |                                                                                                               |
- Eine **zentrale Datenbasis** bedeutet, dass mehrere Systeme auf dieselben Daten zugreifen müssen.
- Ein **Cluster-Dateisystem** (z. B. GFS2, OCFS2, CephFS) ist **eine** Möglichkeit, wenn mehrere Nodes gleichzeitig **gleichberechtigt** auf dieselben Dateien zugreifen müssen.
- Aber:
    - Oft reicht auch ein **klassischer zentraler Datenbankserver** oder ein **Storage-System** mit NFS/SMB/iSCSI.
    - Cluster-Dateisysteme sind komplex, bringen Performance-Overhead mit sich und sind nur sinnvoll, wenn wirklich **gleichzeitiger paralleler Zugriff** auf Dateiebene nötig ist.
    - Für viele Szenarien ist ein **Shared Storage** (SAN, NAS) oder eine **verteilte Datenbank** die bessere Wahl.

 
==In einem reinen Failover-System (ein aktiver und ein passiver Node, der im Fall eines Ausfalls übernimmt) ist die Wahrscheinlichkeit grösser eine Split-Brain-Situation zu erhalten wie bei einem Cluster.==
-NEIN
- In einem **klassischen Failover-Setup** (1 aktiver, 1 passiver Node):
    - Normalerweise gibt es **kein gleichzeitiges Arbeiten beider Nodes**.
    - Split-Brain kann zwar auftreten (z. B. wenn die Heartbeat-Verbindung unterbrochen wird und beide Nodes glauben, sie müssten aktiv werden), aber die Gefahr ist **geringer** als in großen Clustern mit vielen aktiven Nodes.
- In einem **Cluster mit mehreren aktiven Nodes** (Active/Active):
    - Split-Brain ist ein größeres Risiko, da mehrere Nodes gleichzeitig produktiv sind.
    - Wenn die Interconnects oder das Quorum versagen, könnten **mehrere Nodes gleichzeitig** weiterarbeiten und Daten inkonsistent schreiben.
👉 Daher:
- Ein **reines Failover-System** ist in der Regel **weniger anfällig für Split-Brain** als ein komplexes Cluster.
---

|     |                                                                                       |
| --- | ------------------------------------------------------------------------------------- |
|     | ==Mit GraphQL können REST-Schnittstellen besser beschrieben werden wie mit OpenAPI.== |
|     | -NEIN                                                                                 |
- **GraphQL** ist **eine Abfragesprache und ein Laufzeit-Framework** für APIs. Es ersetzt bzw. ergänzt REST, indem Clients genau die Daten abfragen können, die sie brauchen.
- **OpenAPI** (früher Swagger) ist ein **Spezifikationsformat** zur **Beschreibung von REST-Schnittstellen** (Methoden, Parameter, Responses etc.).
👉 Das heißt:
- Mit **GraphQL** _baut_ man eine API.
- Mit **OpenAPI** _beschreibt/dokumentiert_ man eine REST-API.


==Es ist zwingend nötig, neben der formalen Definition einer Schnittstelle, die Schnittstelle auch in "Prosatext" zu beschreiben.==
-NEIN
zwingend nicht

---

==Werden Objekte in Text umgewandelt nennt man diesen Vorgang **deserialisieren**.==
-NEIN
- **Serialisieren**: Ein Objekt (z. B. ein Python- oder Java-Objekt) wird in ein **Format für Speicherung oder Übertragung** umgewandelt, z. B. **Text (JSON, XML)** oder **Binärformat**.
- **Deserialisieren**: Der **umgekehrte Vorgang** – aus dem Text oder Binärformat wird wieder ein **Objekt im Speicher** erzeugt.

==Attribute bei XML lassen sich nicht automatisiert auf die JSON-Struktur abbilden (ein Mensch muss zuerst entscheiden wie abgebildet werden soll).==
-JA
![[Pasted image 20250918204224.png]]

==Base64 wird verwendet um Binärdaten (beispielsweise Bilder) als ASCII-Text darstellen zu können.==
-JA
- **Base64** ist ein **Kodierungsverfahren**, das **Binärdaten in ASCII-Text** umwandelt.
- Typische Anwendungsfälle:
    - Einbetten von **Bildern oder Dateien** in XML, JSON oder E-Mails (MIME).
    - Übertragung von Daten über **Text-basierte Protokolle**, die keine rohen Binärdaten unterstützen.
- Funktionsweise:
    - Jedes 3-Byte-Binärsegment wird in **4 ASCII-Zeichen** kodiert.
    - Dadurch steigt die Datenmenge leicht (~33 % Overhead), aber die Daten bleiben **transportierbar**.


==Ein Base64-String wird immer entweder mit **=** oder **** beendet.==
-NEIN
- **Base64** arbeitet mit **6-Bit-Blöcken**, die zu ASCII-Zeichen codiert werden.
- Damit die Daten immer ein Vielfaches von 4 Zeichen ergeben, wird **Padding** mit `=` verwendet:
    - 0 oder 2 Bytes zu wenig → `==`
    - 1 Byte zu wenig → `=`
- **Wichtig:**
    - Nicht jeder Base64-String **muss** Padding haben.
    - Wenn die Länge der Daten bereits ein Vielfaches von 3 Bytes ist, endet der String **ohne `=`**.

==Das XML-Format ist in der Regel kürzer (benötigt weniger Bandbreite für die Übertragung) wie das JSON-Format.==
-NEIN
- **XML** benötigt im Vergleich zu JSON in der Regel **mehr Bandbreite**, weil:
    - Jedes Element **Start- und End-Tags** hat (`<tag>…</tag>`),
    - Attribute und verschachtelte Strukturen zusätzlichen Text erzeugen.
- **JSON** ist kompakter, da:
    - Nur **Schlüssel-Wert-Paare** verwendet werden,
    - Keine separaten End-Tags nötig sind,        
    - Meist weniger Zeichen für dieselben Daten ausreichen.
---

==Mit einem Message-Broker lässt sich Arbeit auf mehrere Worker aufteilen (ein Loadbalancing realisieren).==
-JA
- Ein **Message-Broker** (z. B. RabbitMQ, Kafka, ActiveMQ) vermittelt Nachrichten zwischen **Produzenten** (Sendern) und **Konsumenten** (Worker).
- Typische Vorteile:
    - **Entkopplung** von Komponenten (Producer und Consumer müssen sich nicht direkt kennen).
    - **Lastverteilung / Load Balancing**:
        - Wenn mehrere Worker auf dieselbe Queue hören, bekommt **jeder Worker eine Teilmenge der Nachrichten**.
        - So wird die Arbeit automatisch verteilt, ohne dass der Producer selbst etwas tun muss.
    - **Skalierbarkeit**: Neue Worker können einfach hinzugefügt werden, um mehr Last zu verarbeiten.

==Ein Event-Bus und ein Message-Broker sind dasselbe (Synonyme).==
-NEIN
![[Pasted image 20250918204543.png]]

---

==Das Format mit welchem bei JWT die Schlüsselinformationen ausgetauscht werden heisst JKT (JSON Key Token).==
-NEIN
![[Pasted image 20250918204623.png]]


==Eine Anmeldung ohne Passwörter (passwordless authentication) ist weniger sicher wie eine Anmeldung mit Benutzername und Passwort.==
-NEIN
- **Passwordless Authentication** bedeutet, dass Benutzer sich **ohne klassisches Passwort** anmelden, z. B. über:
    - Einmal-Links per E-Mail
    - Push-Benachrichtigungen auf das Smartphone
    - Hardware-Token oder WebAuthn/FIDO2
- Vorteile gegenüber klassischen Passwörtern:
    - Keine Passwörter, die **gestohlen, wiederverwendet oder erraten** werden können.
    - Weniger Risiko durch **Phishing oder Credential Stuffing**.
    - Kann **Multi-Faktor-Methoden** einbinden, die oft sicherer sind als ein schwaches Passwort.
- Risiken:
    - Sicherheit hängt von der **Implementierung** ab (z. B. sichere Zustellung des Links oder des Tokens).

|     |                                                                                                                             |
| --- | --------------------------------------------------------------------------------------------------------------------------- |
|     | ==Bei einem Tokenbasierten System sind zwei Server (Autorisierungsserver und Ressourcenserver) und ein Client involviert.== |
|     | -JA                                                                                                                         |
|     |                                                                                                                             |
- **Client**: Die Anwendung oder der Benutzeragent, der auf geschützte Ressourcen zugreifen möchte.
- **Autorisierungsserver (Authorization Server)**:
    - Prüft die Identität des Benutzers.
    - Stellt **Access Tokens** (und ggf. Refresh Tokens) aus.
- **Ressourcenserver (Resource Server)**:
    - Stellt die geschützten Ressourcen bereit.
    - Validiert das vom Client präsentierte Token, bevor Zugriff gewährt wird.
**Ablauf grob:**
1. Client fordert beim Autorisierungsserver ein Token an.
2. Autorisierungsserver prüft Berechtigungen und gibt Token aus.
3. Client benutzt Token, um beim Ressourcenserver auf Daten zuzugreifen.

==Der Einsatz einer WAF ist sinnvoll, um Legacy-Apps, die nicht weiter gehärtet werden können, vor Angriffen zu schützen.==
-JA
- **Legacy-Apps**:
    - Ältere Anwendungen, die z. B. nicht mehr regelmäßig gepatcht werden oder deren Code nicht mehr geändert werden kann.
    - Oft anfällig für bekannte Angriffe (SQL Injection, XSS, etc.).
- **WAF**:
    - Sitzt zwischen Client und Webanwendung.
    - Filtert und blockiert **bösartige Anfragen**, bevor sie die Anwendung erreichen.
    - Schützt die Anwendung auch, wenn sie selbst nicht gehärtet oder aktualisiert werden kann.
- Vorteil:
    - Reduziert Risiko, ohne dass der Code der Legacy-App angepasst werden muss.

==Eines der Probleme bei dem Einsatz von KI im Sicherheitsbereich ist, dass diese selbst durch den Angreifer zu seinen Gunsten manipuliert werden kann (beispielsweise durch die Manipulation von Trainingsdaten).==
-JA
- **Manipulation von Trainingsdaten (Data Poisoning):**
    - Angreifer füttern das KI-System gezielt mit falschen oder manipulierten Daten.
    - Das Modell lernt falsche Muster und trifft dann fehlerhafte Entscheidungen.
- **Beispiele:**
    - Ein Spam-Filter wird mit „guten“ Spam-Mails trainiert, sodass echte Spam-Nachrichten später nicht erkannt werden.
    - Bild- oder Texterkennungssysteme werden gezielt getäuscht (Adversarial Examples).
- **Folge:**
    - KI-gestützte Sicherheitssysteme können selbst zu einem **Angriffsvektor** werden.

==OpenID Connect erweitert oAuth um die Benutzerauthentifizierung.==
-JA
- **OAuth 2.0** ist primär ein **Autorisierungsframework**: Es regelt, **welche Anwendungen auf welche Ressourcen eines Benutzers zugreifen dürfen**, liefert aber keine Informationen über die Identität des Benutzers selbst.
- **OpenID Connect (OIDC)** erweitert OAuth 2.0 um die **Benutzerauthentifizierung**:
    - Es liefert ein **ID-Token** (meist JWT), das Informationen über den Benutzer enthält (z. B. Name, E-Mail, Benutzer-ID).
    - Damit kann ein Client sicher feststellen, **wer der Benutzer ist**, zusätzlich zur Berechtigungsprüfung.
- **Kurz gesagt:**    
    - OAuth = Autorisierung (Zugriffsrechte)
    - OpenID Connect = OAuth + Authentifizierung (wer ist der Benutzer)