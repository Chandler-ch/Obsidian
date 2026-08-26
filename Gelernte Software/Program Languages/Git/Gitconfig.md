In einem Gitconfig kann man spezielle Dinge festlegen wie zb den user.name oder die email die für einen bestimmten Ordner benutzt werden.
Dafür wird ein .gitconfig im besagten Ordner erstellt: 
~~~json
[user]
    name = Chandler-ch
    email = rchandler@mail.ch
~~~
und im "Main" .gitconfig File muss dann dieses File verlinkt werden. Bei mir befindet sich das im cd: ~ Verzeichnis.
~~~json
[user]
    name = Amelia Chandler
    email = a.chandler@rafisa.ch

[filter "lfs"]
    clean = git-lfs clean -- %f
    smudge = git-lfs smudge -- %f
    process = git-lfs filter-process
    required = true

[includeIf "gitdir:~/OneDrive/github/"]
    path = ~/OneDrive/github/.gitconfig

[includeIf "gitdir:C:/github/"]
    path = C:/github/.gitconfig
~~~
Und nun sollte man einfach "git config user.name" im bestimmten Folder ausführen können und zack stimmen die Credentials überein~