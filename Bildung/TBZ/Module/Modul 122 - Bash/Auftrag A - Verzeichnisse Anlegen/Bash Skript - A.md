#Bash #Code
# erzeugeDaten.sh
Ich erstelle eine Datei auf der Variable *c*, auf welcher ich dann verschiedene Namen hereinprinte.
Um sicherzustellen, dass wir mit einem frischen leeren File zu tun haben, lösche ich jedes mal den Filepath unter $c.

So werden verschiedene Klassenlisten erstellt und ebenso Ordner und Files.
```bash
#!/bin/bash
c="./_klassen/ap22c.txt"
rm -rdf $c
echo "Weinrich" >> $c
echo "Mohler" >> $c
echo "Anna" >> $c
echo "Suhler" >> $c
echo "Martin" >> $c
echo "Sarah" >> $c
echo "Stefan" >> $c
d="./_klassen/ap22d.txt"
rm -rdf $d
echo "Richwein" >> $d
echo "Lermoh" >> $d
echo "Anon" >> $d
echo "Lersuh" >> $d
echo "Tinmar" >> $d
echo "Rahsa" >> $d
echo "Fanste" >> $d
t="_templates"
n="Datei"
rm -rdf $t
mkdir $t
cd $t
touch ${n}1.txt
touch ${n}2.pdf
touch ${n}3.docx
```

# verteileDaten.sh
Hier werden die Files mithilfe eines Templates befüllt. Soweit ich weiss wird hier die Klassenliste genommen und aufgrund dieser Klassenliste, werden dann die Files bennant und innerhalb der Ordner erstellt.
```bash
#!/bin/bash
temp=$(ls _templates)
class=$(ls _klassen)
classArray=($class)
tempArray=($temp)
rm -rdf $class
i=$(ls _klassen | wc -l)
echo $i
while [ 0 -lt $i ];
do
	((i--))
	echo ${classArray[$i]}
	mkdir ${classArray[$i]}
	touch ${classArray[$i]}/$temp
	for (( a=1; a<=3; a++));
	do
		touch ${classArray[$i]}/${tempArray[$a]};
	done
done
rm Dat*
```
