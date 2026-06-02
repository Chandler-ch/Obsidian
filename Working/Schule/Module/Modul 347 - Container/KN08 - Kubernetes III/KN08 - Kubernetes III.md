#Docker #Container #Kubernetes #AWS
## Datenbank erstellen
Es fängt an mit KN08. Als erstes werden wir eine Datenbank in AWS erstellen. Dies machen wir mit dem Service "RDS". Hier gehen wir auf "Datenbanken" und erstellen eine *MariaDB* Datenbank.
Danach müssen wir ein Query in die erstellte Datenbank reinladen.
Dies machen wir indem wir SQLyog aufrufen und dann die Adresse *(kn08-db.cfmyuga4w9kq.us-east-1.rds.amazonaws.com)* und den Username *(admin)* und das Passwort *(Password1)* eingeben. Wichtig dabei ist es, kein Datenbanknamen einzugeben und dann sollte die Verbindung klappen.
Unsere neue Datenbank heisst jetzt **m347kn08**.
## Frontend initialisieren
Als erstes gehen wir mit der Commandline in das Verzeichnis des Repositories und führen den Command **npm start** aus. Damit starten wir unsere Frontend Applikation und bekommen gleich eine Fehlermeldung namens *ENOENT*.
Wir erstellen nun einen Build dazu und führen ihn daraufhin in einem neuen Container aus, mithilfe eines Dockerfiles, was wir haben. 
```sh
docker build -t kn08-webserver -f Dockerfile .
docker run -d -p 80:80 --name kn08-webserver kn08-webserver
```

Am Ende sollte die Webseite dann so aussehen:
![Webseite](webserver-2.png)
Als nächstes bearbeiten wir den Connectionsstring, damit wir mit der Datenbank gleichzeit noch connecten können.
Dann builden wir wieder einen Container um dies anzuwenden:
```sh
docker build -t kn08-account -f Dockerfile .
docker run -d -p 8080:8080 --name kn08-account kn08-account
```


Unsere Accountspage sieht dann so aus:
![account](account.png)
So als nächstes ändern wir die Ports in den .env Variablen, damit wir mit der Datenbank auf diese Connecten können.
Danach builden wir das ganze Frontend noch einmal mit dem **npm run build**, bis dann alles funktioniert.
Mein Endergebnis sieht am Ende so aus:
![ending](Working/Schule/Module/Modul%20347%20-%20Container/KN08%20-%20Kubernetes%20III/Pictures/endergebnis.png)