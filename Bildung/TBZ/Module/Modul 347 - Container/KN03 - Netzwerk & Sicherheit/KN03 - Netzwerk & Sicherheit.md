#Container #Docker #Netzwerktechnik 
# KN03
In diesem Kompetenznachweis werden wir 4 Container erstellen. 2 Davon sind im Default User Bridge Netzwerk, während 2 andere in einem user-erstellen Bridge Netzwerk drin sind.
Als erstes pullen wir erst einmal unser Image was wir heute brauchen werden:
```sh
docker pull busybox
```

Zweitens werden wir ein neues Netzwerk erstellen, mit diesem Befehl:
```sh
docker network create --subnet 172.19.0.0/16 --ip-range=172.19.0.0/16 -d bridge tbz
```

**D** bedeutet hierbei *driver* und bei uns kommt hier Bridge hin, da das das Overding ist.
**ip-range** setzt die IP-Range des Netzwerkes auf die nachfolgende Zahl.
Jetzt erstellen wir einen Container, welcher in unserem neuen Netzwerk aufstartet.
```sh
docker run -it --network tbz --name KN03a busybox
```

Und bei unsererm ersten Container, ist dieser in der neuen Netzwerk Range drin!
![iptest1](test1.png)
Mit --network kann man beim runnen das Netzwerk hinzufügen
Bei den Zweiten Containern muss man kein Netzwerk hinzufügen, da diese im normalen default Bridge laufen sollen.
Daher ist der Command:
```sh
docker run -it --name KN03c busybox
```

Am Ende sind die Informationen, die wir mit *ifconfig* bekommen, diese:
![test2](testDEFAULT.png)
doc
Second Network is Bridge
need to start -it
## Fragen
**Was ist der Default Gateway? Welcher Container hat den gleichen?**
Der Default Gateway ist 172.17.0.1 - Der TBZ Default Gateway ist 172.19.0.1 anscheinend.
Die Busybox1 kann die andere Busybox im Default Netzwerk finden [Busybox2], egal ob wir es mit IP-Adressen oder Namen suchen, während sie andere Container ausserhalb überhaupt nicht kennt. [Busybox3/4] Der einzige Unterschied hierbei ist, dass es abbricht wenn ich mit dem Namen suche, während es bei der IP-Adresse im falschen Netzwerk vergeblich versucht es für immer zu suchen.
![default](sameNetwork.png)
![bad](badnetwor.png)
Hier haben wir noch unser Gateway, mit ip route
![root](specialroot.png)

---------------------------------------------------------------------------------------------------
![default](defaultbums.png)
Das hier ist interessant. Per Name kann der Container nicht gefunden werden, während man mit der IP-Pingung den anderen im gleichen Netzwerk finden kann.
![defaultbumsfremd](defaultbumsfremd.png)
Hierbei finden wir auch noch unseren Gateway übrigens: 
![root](defaultroot.png)
## Abschlussstatement
Im eigenen Netzwerk kann man sich immer per IP-Adresse finden.
Basically es generell keinen Zugriff auf andere Netzwerke und bei Custom Bridges kann innerhalb des gleichen Netzwerkes per Namen gepingt werden. Bei Default Bridges geht das nicht. Bei denen muss man per --link die Container verbinden.
Genau so war es eben auch in KN02. Da waren beide in einem Default Gateway und konnten sich nur sehen, da sie mit nem --link Command am Anfang gerunnt wurden. c: