#Docker #Container
Heute wollen wir ein Bashscript innerhalb eines Containers laufen lassen. Dazu mounten wir dieses Lokale BashScript was ich auf meinem Rechner gelagert habe. Der Command ist abgeleitet vom Docker Run:
```sh
docker run --mount type=bind, source="$(pwd)"/bash.sh, target=/var/bash.sh nginx:latest
docker run -d --mount type=bind,source="$(pwd)"/Bash.sh,target=/home/bash.sh nginx:latest
```

Mount zeigt, dass wir den Container Bindmounten wollen, source ist der Pfad in unserem Rechner wo wir die Bash Datei abgelegt haben. PWD ist dabei "print working directory" plus du schreibst danach halt den Pfad von dem aktuellen Workingdirectory zur Bashdatei. Target ist der Zielordner wo wir unsere Bash Datei im Container liegen wird. Beim Target muss die Endung die gleiche sein wie die vom normalen Rechner. Heisst wenn ich eine .sh Datei schreibt, muss im Container auch ein .sh hin.
## KN05B
Bei B werden wir zwei neue Instanzen erstellen mit einem Volumen dran. Das Volumen hat der gleiche Name, die gleichen Inhalte und alles ist perfekt. In dieses Volumen haben wir dann eine Datei gepackt und auf diese Datei konnten wir mit beiden Instanzen zugreifen.
Unser Command um das Volume zu erstellen ist dieser hier:
```sh
docker volume create voluminoes
```

Dann müssen wir die Source ändern und anstatt ein Pfad in unserem Rechner, den Volume Name angeben. Am Ende vom Target müssen wir dieses mal aber einen / behalten, da ein neuer Ordner erstellt wird und somit die Reise weitergeht.
```sh
docker run -d --mount source=voluminoes,target=/app/ nginx:latest
```

Jetzt muss ich als nächstes ein File in das Volumen hereintun. Mithilfe von Touch ist dieses möglich, oder auch durch ein Echo, was ich so wie unten schreibe:
```sh
echo "julie" >> /app/theodor.txt
```

## KN05C
Hier wollen wir ganz viel Stuff hinzufügen.
Im ersten Container haben wir ein Volumen, ein Bind-Mount und ein TMPFS.
Im zweiten Container haben wir ein Volumen.
Dann benutzen wir in den Containern den Befehl "mount" und sehen dann unsere ganzen Volumes.
Dies haben wir im Yaml-File definiert und das hier sind die Abgaben:
Als erstes haben wir hier unsere beiden Bash-Skripte plus Volumen im /app Ordner vom Container 1:
![Bash](Container1-bash.png)
Und im Container 2 haben wir nur ein Speichertyp und zwar unser /app Volumen mal wieder.
![App](Container2-app.png)
Beide Logs haben wir bekommen, indem wir einfach nur *mount* im executable Container eingeben.