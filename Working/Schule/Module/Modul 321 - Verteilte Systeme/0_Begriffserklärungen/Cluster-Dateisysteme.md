#Cloud 
Mehrere physische Server werden zu einem Cluster vereint und diese greifen alle auf ein spezifisches Filesystem zu, welches alle Server gleichzeitig mounten.
## Vorteile
- easy to use & reliability/availability
- Alle Nodes sehen die gleichen Daten & man kann viel einfacher bestimmen, welches Node welche Arbeit macht.
- Viel einfachere Scalability & Data Management & Einfügung von Loadbalancern etc.
-> Basically alle Nodes haben ein Filesystem und sind dadurch viel freier, statt mit 1 Node 1 Filesystem.