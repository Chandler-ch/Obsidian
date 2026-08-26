## Was bedeutet Service-Management?
Service-Management beschreibt die Verwaltung und Koordination von Diensten in verteilten Systemen.  
Es stellt sicher, dass Services registriert, gefunden, überwacht und gesteuert werden können.
Ein zentraler Bestandteil ist die Service Discovery:  
Da sich Service-Endpunkte in dynamischen Umgebungen (z. B. Microservices, Cloud) ständig ändern, braucht es eine Service Registry, die die aktuell gültigen Endpunkte speichert und für Clients verfügbar macht.

## Bekannte Open-Source-Tools & ihre Verwendung
### 1. Eureka (Netflix OSS)
1. **Funktionen:** Service Registry, Self-Registration, einfache Health Checks
2. **Vorteile:** leicht integrierbar in Spring Boot (Java/Spring-Welt)
3. **Nachteile:** wird von Netflix nicht mehr aktiv gepflegt
4. **Verwendung:** kleine bis mittlere Microservice-Systeme in Java-Umgebungen
### 2. Consul (HashiCorp)
1. **Funktionen:** Service Discovery, Key-Value Store, Health Checks, Multi-Datacenter
2. **Vorteile:** flexibel, integrierte Sicherheitsfeatures (TLS, ACL)
3. **Nachteile:** etwas komplexer einzurichten als Eureka
4. **Verwendung:** polyglotte (sprachübergreifende) Microservices, sichere Cloud-Setups

### 3. Zookeeper (Apache)
1. **Funktionen:** Konfigurationsverwaltung, Service Discovery, Leader Election
2. **Vorteile:** sehr stabil & zuverlässig, genutzt von Kafka & Hadoop
3. **Nachteile:** schwergewichtig, komplexe Konfiguration
4. **Verwendung:** Big-Data-Systeme, Cluster-Management

### 4. etcd (CNCF)
1. **Funktionen:** schneller Key-Value Store, Service Registry, stark konsistent
2. **Vorteile:** robust, Grundlage von Kubernetes (Cluster-State)
3. **Nachteile:** wenig komfortable Bedienung (CLI/REST)
4. **Verwendung:** Container- & Cloud-native Umgebungen

### 5. Kubernetes (eingebaut)
1. **Funktionen:** DNS-Service Discovery, Load Balancing, Autoscaling
2. **Vorteile:** in Kubernetes-Clustern bereits integriert
3. **Nachteile:** nur in Kubernetes-Umgebungen nutzbar
4. **Verwendung:** moderne Cloud-native Architekturen

## Fazit
- **Eureka** → Einfach, für Java/Spring
- **Consul** → Flexibel & sicher, für heterogene Umgebungen
- **Zookeeper** → Stabil, für Big-Data & Cluster-Systeme
- **etcd** → Cloud-native Backend, v. a. in Kubernetes
- **Kubernetes** → Standard in modernen Cloud-Deployments