#HTML #Code #CSS
```html
<!DOCTYPE html>
<header>
    <link rel="stylesheet" type="text/css" href="Titelseite.css">
    <h1 class="Title">Sherlock Holmes</h1>
    <h2>By John Watson</h2>
    <img class="LogoH" alt="Bakerstreet" src="Sherlock Bakerstreet 22b.jpg">
</header>
<body>
    <img class="Titelbild" alt="Sherlock" src="Sherlock Holmes - Titelseite2.jpg">
    <h1 class="Undertext">Detektivarbeit und Blogs aus dem Leben von Sherlock Holmes</h1>
    <hr class="Strich1" style="margin-top: 0%; border-top: 5px solid black;">
    <hr style="margin-top: 900px; border-top: 5px solid black;">
    <h1 class="Übermich">Wer bin ich?</h1>
    <p class="Besch1">Der Assistent Watson als John H. Watson, war ehemals Mitglied
        des Medizinischen Dienstes der Armee. Sein Vater und sein aelterer
        Bruder sind beide bereits verstorben. Im Jahre 1878 erwirbt er den Grad 
        eines Doktors an der Londoner Universitaet, laesst sich zum Militaerarzt
        ausbilden, wird nach Indien und beim Ausbruch des Zweiten Afghanistan
        -Krieges nach Kandahar versetzt. Bei der Schlacht von Maiwand
        (27. Juli 1880) erhaelt er eine schwere Verletzung (in Eine Studie in
        Scharlachrot spricht Watson von einer Schulterverletzung, spaeter ist es
        immer eine Beinverletzung). Waehrend des anschliessenden
        Krankenhausaufenthalts infiziert er sich absichtlich mit Typhus, sodass er schliesslich aus der Armee ausgemustert wird. Er kehrt nach London 
        zurueck und lebt dort von einer bescheidenen Versehrtenrente.</p>        
        <p class="Besch2">Im Fruehjahr 1881 trifft er einen alten Bekannten namens Stamford und berichtet diesem von seiner bisher erfolglosen
        Wohnungssuche. Stamfort wiederum kennt jemanden, der nach einem Mitbewohner fuer eine Wohnung in der Baker Street sucht.
        Sein Name: Sherlock Holmes.</p>
</body>
<img class="Rahmen" alt="Bildrahmen" src="John Watson Bild Rahmen.png">
<hr style="margin-top: 330px; border-top: 5px solid black;">
<h1 class="Blogseiten">Blog-Seiten</h1>
<h6>I've blacked out a few names and places because of legal matters but, other than that, this is what happened on the night I moved in with...</h6>
<p class="BlogSites">A Study in Pink  -  </p> <a class="Pink" href="http://chandlerm293.bplaced.net/BlogHeirat.html">Link</a>
<h6 class="Guardsman">Sherlock didn't want me to write up this case for reasons that will become obvious. But there's no way I was going to pass up the chance to..</h6>
<p class="BlogSites">The Bloody Guardsman  -  Link</p>
<h6>It all started when I received an email. There was no text just a picture of a pearl...</h6>
<p class="BlogSites">The Poison Giant  -  Link</p> <a class="rickroll" href="https://youtu.be/dQw4w9WgXcQ">Link</a>
<h6>Wow!!!!!!!!! What a day!!!!!! That was the best wedding ever!!!!!! Sherlock was amazing! Love is amazing! Fluffy clouds and little birds are amazing!!!..</h6>
<p class="BlogSites">The Sign of Three  -  </p> <a class="three" href="http://www.johnwatsonblog.co.uk/blog/07february">Link</a>
<h6></h6>
```

```css
header {
    background-color: #DFDBC3
}
h1 {
    font-family: "Times New Roman", Times, serif;
}
.Title {
    font-size: 124px;
    position: absolute;
    top: -8%;
}
.Undertext {
    position: absolute;
    top: 120%;
    left: 1.5%;
    font-size: 300%;
    font-style: italic;
}
h2{
    font-family: "Times New Roman", Times, serif;
    font-size: 55px;
    left: 39%;
    position: absolute;
    top: 200px;
}
.LogoH {
    position: absolute;
    top: 2%;
    left: 72%;
    width: 25%;
    length: auto;
}
body{
    background-color: #DFDBC3;
}
.Titelbild {
    position: absolute;
    width: 95%;
    length: auto;
    left: 2.5%;
    top: 310px;
}
.Besch1 {
    top: 150%;
    right: 35%;
    left: 2%;
    position: absolute;
}
.Besch2 {
    top: 170%;
    right: 35%;
    left: 1%;
    position: absolute;
}
p {
    font-family: "Times New Roman", Times, serif;
}
.Übermich {
    position: absolute;
    left: 3%;
    font-size: 300%;
}
.Rahmen {
    position: absolute;
    left: 900px;
    width: 25%;
    height: auto;
}
.BlogSeiten {
    font-size: 300%;
    font-style: italic;
}
.Pink {
    font-style: italic; 
    margin-left: 120px;
    margin-top: -34px;
    position: absolute;
}
.three {
    font-style: italic;
    margin-left: 125px;
    margin-top: -34px;
    position: absolute;
}
.rickroll {
    font-style: italic;
    margin-left: 125px;
    margin-top:-34px;
    position: absolute;
}
.BlogSites {
    font-style: italic;    
}
h6 {
    font-style: italic;
    font-family: "Times New Roman", Times, serif;
    position: absolute;
}
```