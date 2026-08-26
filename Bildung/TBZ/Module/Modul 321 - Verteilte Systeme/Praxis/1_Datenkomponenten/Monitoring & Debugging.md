Monitoring & Debugging verteilter Systeme

1) Einordnung & Begriffe
Monitoring bedeutet, dass man Metriken, Protokolle (Logs) und Ablaufverfolgung (Tracing) sammelt, um ein System im Blick zu behalten. Zusammen nennt man das Observability. OpenTelemetry (OTel) ist heute der Standard, um diese Daten zu erfassen. Mit dem Collector können die Daten flexibel gesammelt, verarbeitet und an verschiedene Analyse-Werkzeuge weitergegeben werden.

2) Auswahlkriterien
**Wichtige Kriterien:** unterstützte Signale (Metrics, Logs, Traces), OTel-Support, Betriebsmodell (Self-hosted/SaaS/Cloud), Integrationen, Kostenmodell und Compliance.

![[Pasted image 20250825193826.png]]

4) Vor- und Nachteile
**Self-hosted (Grafana, Elastic, Jaeger):** volle Kontrolle, aber komplexer Betrieb. 
**SaaS (Datadog, Dynatrace, New Relic):** schnell einsatzbereit, aber teurer und Lock-in. 
**Cloud-native (AWS, Azure):** tiefe Integration, aber eingeschränkt für Multi-Cloud.

5) Empfehlungen
- **Kubernetes/Cloud-native, OSS-fokussiert:** Prometheus + Grafana + Loki + Tempo. 
- **Enterprise All-in-One:** Dynatrace oder Datadog. 
- **Entwickler-fokussiert:** Honeycomb oder Sentry. 
- **Logging-zentriert:** Elastic Observability. 
- **Single-Cloud:** AWS X-Ray oder Azure App Insights.