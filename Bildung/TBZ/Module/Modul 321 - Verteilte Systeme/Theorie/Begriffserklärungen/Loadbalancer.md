Der Load Balancer managed den ganzen Traffic der auf die Seite kommt. Wenn die Instanz A überlastet ist, wird automatisch auf die Instanz B gewechselt. Automatisch können keine Instanzen aufgemacht werden, deswegen ist der Load Balancer auf die Instanzen angewiesen die bereits existieren. Der Load Balancer ist ein extrem gutes Tool um die Availability zu verbessern, da sogesehen die doppelte Anzahl an Usern zugreifen kann, mit jeder neuen Instanz die in Betrieb genommen wird.
## Typen
Es gibt als erstes die **Elastic Load Balancer (ELB)**. Dieser Name beinhaltet 2 Load Balancer Typen. Einerseits den **Application Load Balancer (ALB)**. Dieser ist zuständig den Traffic vom HTTPS und HTTP zu managen. Dann der andere den **Network Load Balancer (NLB)**, welcher dazu da ist um den Traffic von TCP, TLS und UDP zu managen. Er ist gut skalierbar.
Dann gibt es die **Classic Load Balancer**. Diese älteren Versionen haben beide Versionen des oberen in einem. Empfohlen werden aber die oberen.
Der **Gateway Load Balancer** darf natürlich auch nicht fehlen. Designt um third party Tools zu managen wie Firewalls, prevention Systems und Deep Packet Inspectors.
Zu guter letzt ist noch der **Global Accelerator**. Dieser operiert mit der IP und sorgt dafür, dass der Route Traffic opitmal und flüssig funktioniert.
## Load Balancer + Autoscaler
Eine sehr gute Kombi die beiden. Der Autoscaler kann automatisch Instanzen erstellen und der Load Balancer kann dann auf diese Zugreifen um eben den Traffic umzuleiten. 
## DDos Angriffe
Um DDos Angriffen Standzuhalten, ist es das beste, eine Firewallähnliche Einstellung zu tätigen, um den Bots direkt den Weg zu versperren überhaupt auf die Seite drauf zu kommen.
## Leistung überwacht?
Das kann mit einem Cloud Watcher überprüft werden. Das ist so wie ein Bewacher im Gefängnis, welcher das Gelände und die Häftlinge im Blick hat und permanent Dokumentiert. Naja jedenfalls überprüft er wie die Instanzen laufen und welche gerade an sind.
![Cloud](Cloud.png)
