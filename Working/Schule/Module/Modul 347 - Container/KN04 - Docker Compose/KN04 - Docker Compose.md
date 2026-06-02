#Docker #YAML #Container
## KN04a
Heute werden wir unsere Container die wir erstellt haben mithilfe eines Compose.yaml.
Unser Yaml-File ist gebaut, drüben einsehbar und wir suchen jetzt nach diesem Befehl und dokumentieren was dieser tut:
```sh
docker compose up
```

Falls wir unser Yaml-File exakt nach diesem Namen benannt haben: *compose.yaml* dann können wir diesen Befehl nutzen. Er führt unser yaml-File aus, startet Container, stoppt Container, skaliert Container etc. Alles aufgrund des Yaml-Files.
Mit dem Docker Compose können wir unsere Container starten und kommen auf die alte info.php Webseite.
![php](infophp.png)
Bei der DB bekomme ich eine Fehlermeldung, da beide zwar im gleichen Netzwerk sind, jedoch kann ich die Anmeldedaten nicht ändern.
![db](Working/Schule/Module/Modul%20347%20-%20Container/KN04%20-%20Docker%20Compose/Pictures/db.png)
## KN04b
Da unsere Containerebene nun funktioniert werden wir einen anderen Ansatz ausprobieren. Dieses mal werden wir nicht lokal auf das Dockerfile und die beiden PHP Seiten verweisen, sondern wir laden diese Images alle auf meinem Repository hoch. 
Im Yaml File deklarieren wir eine andere IP-Range, wir müssen den Build Absatz wegmachen und schreiben stattdessen unser Image auf die Zeile.
Hier sind die Abgaben.
![infophp](infophp2.png)
![dbd2](db2.png)
Hier bekommen wir die Fehlermeldung, dass sich nicht auf die Datenbank connecten lässt da wir im Image falsche Connections in unserem db.php File eingetragen haben. Falscher Servername und falscher Datenbankname.
## KN04b
Unser plan ist es jetzt den Key hinzuzufügen in unser cloud-init File und dann starten wir eine Instanz mit Ubuntu und den Typischen Https freigaben sodass man auch auf die Dateien zugreifen kann.
Dafür müssen wir noch die cloud-init Files verändern und dann fügen wir noch die Dateien hinzu, die wir bisher in A verwendet haben. Stand AA.
Wir erstellen als allererstes eine neue Ubuntu Instanz, welcher wir unser docker-cloud-init File mitgeben. Dort drin steht ein Ubuntu User drin, mit welchem wir uns in der Kommandoline verbinden können. Somit haben wir Zugriff auf die Instanz.
```sh
ssh -i C:\Users\balin\.ssh\M347-PEM.pem ubuntu@3.86.211.43
```

Jetzt können wir uns umsehen und die Logfiles suchen, die unter diesem Pfad versteckt sind: <br>
*/var/log/cloud-init-output.log*
Wir erstellen eine Security Group, die SSH und HTTP Connection zulässt.
Unter der write_files Option, können wir übrigens unser compose.yaml File schreiben. Ich glaube ich schreibe als nächstes noch ein Dockerfile und lege das in einen /php Ordner, sodass dann die Files wie in A ausgeführt werden. Dazu werden auch noch die info.php und db.php Files gelegt. <br>
Für jedes File schreiben wir nicht einfach ein neues write_files, sondern wir schreiben einfach den Pfad wieder hin und machen weiter.
Somit sieht unsere Info.php Webseite so aus:
![LETS GOOOOOO](infophp3.png)
Die Datenbank werde ich jetzt als nächstes machen, da ich nicht beides aufs mal machen wollte sondern Schritt für Schritt Progress schaffen wollte.
![DB3](db3.png)