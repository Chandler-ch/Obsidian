#Docker #Container #Kubernetes #MongoDB
## Kubernetes Fragen - Aufgabe A
**Was ist der Unterschied zwischen Pods und Replicas?** <br>
Ein Pod ist eine laufende Umgebung, ein Layer über dem Container. Somit kann der Pod leichter verwaltet werden und man muss keine Docker Technologien anwenden um den Container zu managen. Ausserdem können die Pods leichter replaced werden.
Replicas sind festgelegte Kopien von Pods die am Anfang in einem Skript festgelegt werden. Dann wird bei Bedarf ein Replica erstellt, sobald ein Pod ausfällt.
**Was ist der Unterschied zwischen Service und Deployment?** <br>
Wenn ein Pod kreiert wird, bekommt er eine brandneue IP-Adresse. Wenn jetzt jedoch ein Container stirbt und recreated wird, bekommt er wieder eine neue. Dies ist nicht gut, da so die connections nicht mehr funktionieren werden. Deswegen werden Services benutzt. Die Services geben dem Pod eine statische IP-Adresse.
Währenddessen, ist ein Deployment ein aufstarten von Applikationen in Kubernetes, mithilfe eines Skriptes, in welchem viele Konfigurationen und Anpassungen stehen.
**Was für ein Problem löst *Ingres*?** <br>
Der Serverrequest geht zuerst zum Ingress und dann wird er weitergeschickt zum jeweilligen Service, des richtigen Pods. <br>
Der Ingress hilft beim auflösen der URL in eine IP-Adresse. Somit können aussenstehende User auf den Service zugreifen.
**Was ist ein Statefulset?** <br>
Ein Statefulset managed das Deployment und die Skalierung von unseren Pods. Der Unterschied zum Deployment ist, dass die Pods hier eine bleibende ID bekommen und ein persistent Volumen, was bedeutet, dass sie nicht so schnell ausgewechselt werden können. Wenn ich einen kleinen Webserver mit einem Statefulset aufstarte, kann ich meine HTML Seite in den Volumenstorage legen und selbst wenn der Pod herunterfährt, sollte sie immer noch beim nächsten mal da sein.
## Demo Projekt umsetzen
Als erstes schreiben wir unsere Files mithilfe des Gitlab Guides auf Gitlab. Dann haben wir am Ende einerseits eine Configmap, ein Secret, ein Webapp Deployment und ein MongoDB Deployment.
Als nächstes könenn wir in der Commandline weiterverfahren und unsere microk8s kubectl Commands benutzen um ein neues Cluster zu erstellen (lokal).
Dazu mussten wir Minikube herunterladen mit diesen Commands:
```sh
New-Item -Path 'c:\' -Name 'minikube' -ItemType Directory -Force
Invoke-WebRequest -OutFile 'c:\minikube\minikube.exe' -Uri 'https://github.com/kubernetes/minikube/releases/latest/download/minikube-windows-amd64.exe' -UseBasicParsing

$oldPath = [Environment]::GetEnvironmentVariable('Path', [EnvironmentVariableTarget]::Machine)
if ($oldPath.Split(';') -inotcontains 'C:\minikube'){
  [Environment]::SetEnvironmentVariable('Path', $('{0};C:\minikube' -f $oldPath), [EnvironmentVariableTarget]>::Machine)
}

minikube start
```

Ausserdem, ganz wichtig müssen wir Kubernetes in Docker Desktop per Haken aktivieren! <br>
Und dann können wir anfangen mit den normalen Commands. Als erstes fügen wir unsere Config Map zum Cluster hinzu mit: *kubectl apply -f mongo-config.yaml*. Gleich danach unser Secret File *kubectl apply -f mongo-secret.yaml* um die Umgebung vorzubereiten.
Danach installieren wir zuerst unsere MongoDB: *kubectl apply -f mongo.yaml* <br>
Dann unsere Webapp: *kubectl apply -f webapp.yaml*
Wenn wir alles richtig gemacht haben, sieht unsere Umgebung so aus:
![Demonium](Demonium.png)
Und wenn wir diesen Command hier eingeben: *minikube service webapp-service* <br>
Öffnet sich eine neue Browser Page mit der Webapp.
![web](Webapp.png)