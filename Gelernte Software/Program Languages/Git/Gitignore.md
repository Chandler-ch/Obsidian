#Git 
Man kann ziemlich einfach Files von Git ausklammern. Dabei sucht man oder erstellt ein .gitignore File und schreibt dort plain rein, was man ausklammern möchte.
Zb so:
~~~
## Kommentar der sagt warum dies ausgeklammert ist
node-modules/
~~~
Jetzt wird jeder Ordner ausgeklammert, welcher node-modules heisst und der gesamte Inhalt von diesem. Alle node-modules Ordner aus dem ganzen Projekt.

Dabei ist wichtig zu erwähnen, dass es sehr gut sein kann, dass die Changes nicht direkt applied werden (Rip Theodor) und deswegen gibt es einen kleinen Git-Command, welcher uns da hilft.
```shell
git rm --cached filename.txt
```
Das macht, was der Name vermuten lässt.