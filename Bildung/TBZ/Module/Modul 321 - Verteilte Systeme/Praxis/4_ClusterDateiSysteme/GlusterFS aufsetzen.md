Als erstes habe ich mich aufgemacht und nach Anleitungen gesucht für die Vagrant Installation. Im eigenen Repository bin ich dann fündig geworden und habe nach dem durchlesen erst Vagrant lokal installiert mit einer weiteren .msi Software.
Dann habe ich das Vagrant File heruntergeladen und auf meinem lokalen Rechner mit vagrant up VirtualBox gestartet und meine drei VM initialisiert.

Jetzt habe ich 3 VMs die laufen, das aufstarten dauert leider eine ganze Weile, jedoch fügt sich alles langsam aber sicher alles zusammen.
### Verbindung untereinander vertrauen
Wir geben einen Command ein, damit die Server sich einander sehen können:
`vagrant ssh gluster-server-1 -c 'sudo gluster peer probe 172.21.12.12 ; sudo gluster peer probe 172.21.12.13'`
Wir gehen in den gluster-server-1, nutzen -c um zu verhindern, dass ein zweites Terminal aufgemacht wird und connecten die IP-Adressen der anderen beiden Nodes mit der, des gluster-server-1.

Quasi wie beim ssh wenn man ein Repository klont und man dann gefragt wird ob man dem unbekannten Fingerprint aufnehmen soll. So stelle ich es mir etwa vor. Die beiden anderen Server werden in den Pool von trusted IP-Adressen mit aufgenommen.

### Volumen erstellen
Jetzt erstellen wir ein Volumen auf dem gluster-server-1 und erstellen von den anderen beiden Server Dateien auf diesem Volume.
Davor müssen wir aber in die VM reinkommen! Wie genau? Das ist ziemlich einfach, wir cden einfach in den Ordner innerhalb des users/user/VirtualBox VMS hinein.
Zumindest dachte ich das, aber tatsächlich müssen wir mit ssh in den Server reinkommen.
Ohne User oder Password müssen wir einfach nur `vagrant ssh gluster-server-1` schreiben um in den Server reinzukommen.
Dann müssen wir in jedem Server den Folder "data" erstellen, damit dann später dieser Folder existiert und im Command unten nicht versucht wird ein nicht existierendes File als unser Sharepoint zu verwenden.

Dann runnen wir diese Commands um unser Volume zu erstellen plus von den anderen Server dieses Volume als Brick zu kopieren -> sharen quasi ist das Volume OneDrive und die bricks sind die Kopien vom Volume.
`sudo gluster volume create glustertest replica 3 \
`172.21.12.11:/home/vagrant/data/brick1 \` 
`172.21.12.12:/home/vagrant/data/brick1 \ `
`172.21.12.13:/home/vagrant/data/brick1 force`

Force muss ich hinschreiben weil ich es im normalen Dateisystem machen möchte (home). Im Endeffekt habe ich dann den Cluster aufgestellt mit dem Volume und dann muss ich noch mit einem vierten Server, dem Client das Volume mounten um dann dort Files reinzutun zu können. Dann wird es vernünftig unter den Servern verteilt werden. Wenn ich im Server selbst Files reinstellen würde ins Volume oder in den Brick Ordner besser gesagt, würde das nicht verteilt und geordnet werden zwischen den anderen Servern. Man kann auch den Server missbrauchen und das Volume an nem anderen Ort im Server mounten, ein Client ist aber schöner.

Mit 
~~~sh
sudo gluster volume start glustertest
~~~
starten wir unser Volume im Replica Server.

Im Client werden wir dieses Volume jetzt mit diesem Command Mounten:
~~~bash
sudo mkdir -p /mnt/glusterfs/glustertest sudo mount -t glusterfs 172.21.12.11:/glustertest /mnt/glusterfs/glustertest
~~~
Wir erstellen quasi einen neuen Ordner in unserem Client.  Danach mounten wir unser Volume. Geben speziell unseren Pfad an des ersten Glusterservers, hierbei weiss ich nicht ob es relevant ist, auf welchem Glusterserver man hier Stellung bezieht, ist aber auch nicht so wichtig denke ich. Als letztes sagen wir dass unser Mount im neu erstellten Fileordner drin sein soll.
```sh
-p, --parents
    no error if existing, make parent directories as needed
```
~~~sh
 -t, --types <list>      limit the set of filesystem types
     --source <src>      explicitly specifies source (path, label, uuid)
     --target <target>   explicitly specifies mountpoint
~~~

Dann erstellen wir in diesem Verzeichnis was wir gemounted haben eine kleine Datei.
Am Ende können wir wieder in jeglichen Gluster-Server-x hereingehen, uns ins Filesystem wo das Volume sich drin befindet reinfuchsen und wir sehen die Datei, die wir im Client drin erstellt haben im Volume Filesystem!
