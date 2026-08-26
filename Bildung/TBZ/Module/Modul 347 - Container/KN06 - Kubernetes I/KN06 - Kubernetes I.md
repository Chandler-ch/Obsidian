#Docker #Kubernetes #Container
## A
Wir erstellen zuerst in AWS unter dem VPC ein neues Subnetz mit der IP-Range von 172.31.64.0/20 und danach im Anschluss direkt eine neue Sicherheitsgruppe, sodass ich nur innerhalb des Subnetzes Datenverkehr erlaube. Der SSH Port sollte natürlich auch erreichbar sein.
Dann erstellt man 3 IPs mithilfe von Netzwerkinterfaces vor. Dort können wir dann alles was wir zuvor definiert haben, reintun.
Ah ich muss Elastic IP Adressen erstellen und das sind dann meine Öffentlichen IP-Adressen.
Wir erstellen die 3 Instanzen und packen alles hinein was wir haben, anstatt eine Sicherheitsgruppe nehmen wir die erstellte Netzwerkschnittstelle.
Dann adden wir die Notes mit *microk8s add-node* und bekommen dann einen Command, den wir in den anderen Instanzen in den Konsolen ausführen müssen, um die anderen Nodes auf den Masternode zu connecten.
Dann können wir mit microk8s kubectl get nodes unsere Nodes anzeigen lassen:
![a](a.png)
## B
Wir werden nun den gleichen Command von A auf einer der beiden Nodes ausführen und das selbe Resultat der ganzen bekommen.
![b1](b1.png)
Als nächstes werden wir den Status von Microk8s herausfinden mit diesem Command:
![b2](b2-status.png)
Zuallererst heisst es hier dass microk8s generell läuft, dann wird die High-Availability bejaht, was soviel bedeutet, dass bei einem Ausfall instant eine weitere Master Node an den alten Platz switcht und die Verbindung gewährleistet.
Unten werden dann unsere Masternodes aufgeführt. Zurzeit sind alle Nodes von mir Masternodes, da ihnen sonst keine bestimmte Rolle zugewiesen wurde. 
Ich kann ein Node löschen indem ich *microk8s leave* laufen lasse:
![3](b.png)
Soweit ich das verstanden habe, gehen wir aus dem Cluster heraus und erstellen wieder unseren eigenen kleinen Space, wo wir herumirren.
Danach fügen wir unseren Node als Arbeiter hinzu, indem wir den Hinzufügcommand mit --worker hintendran ausführen und sehen nun das, wenn wir *microk8s status* eingeben:
![bend](Bend.png)
Nun sehen wir, dass die High Availability verschwunden ist. Demnach sind auch nur noch 2 Master Nodes im Einsatz. Unsere Worker Node ist "verschwunden" und arbeitet jetzt im Hintergrund für uns.
High Availability braucht unbedingt **mehr als 2** Nodes um Aktiv zu werden.
Jetzt werden wir den *get nodes* Command einerseits auf der Master Node und auf der Worker Node testen und einmal schauen was da herauskommt.
![Master](BendyMaster.png)
Im Master Node ist alles wie gehabt. Es zeigt sogar nichts daraufhin, dass eine Worker Node existiert.
![Worker](BendyWorker.png)
Im Worker Node hingegen wurde die Kontrolle sehr abgegeben. Hier wird einem gesagt, dass man die Commands auf dem Master Node ausführen soll, da das Worker Node nur eine Hilfe des Master Nodes darstellt.
## Questions
**Was ist der Unterschied zwischen microk8s und microk8s kubectl?**
Der Kubectl Anhängsel ist quasi einfach der Zusatz der Kubernetes beinhaltet, ein Containerverwaltungssystem, was für Software Deployment, management und scaling gebraucht wird. Es ist ein Addon von Kubenetes, was einfacher einzusetzen ist und die Standardfunktionen beinhaltet. Auch kann man dies in Linux/Ubuntu ausführen.
Ohne den Zusatz wird das Kubernetes Addon nicht angesprochn und die Nodecommands könenn nicht ausgeführt werden.
Microk8s erstellt nur das Node und die Virtualbox, während du mit kubectl erst Pods und Services hinzufügen kannst.