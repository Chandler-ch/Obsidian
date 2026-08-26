#HTML #Code #CSS
![[tesla.png]]

```html
<!DOCTYPE html>
<header>
    <img src="C:\Schule\Module\Modul 293 HTML\Tesla_Logo-removebg-preview.png" alt="Tesla" class="TeslaLogo">
    <div class="grid-container">
    <p>Model S</p>
    <p>Model 3</p>
    <p>Model X</p>
    <p>Model Y</p>
    <p>Powerwall</p>
    <p>Aufladen</p>
    <p>Support</p>
    <p>Shop</p>
    <p>Konto</p>
    <p>Menü</p>
    </div>
</header>
<body>
    <div class="Probefahrt">Probefahrt vereinbaren</div>
    <div class="ModelY">Model Y</div>
    <div class="Sicherheitsbewertung">Euro NCAP 5-Sterne Sicherheitsbewertung</div>
    <div class="Konfiguration">Konfiguration</div>
    <div class="Bestand">Bestand erkunden</div>
</body>
</div>
<style>
    body{
    background-image: url("https://www.24auto.de/bilder/2022/07/05/91649627/30016197-tesla-model-2tzjs9Q3E0ea.jpg");
    background-size: cover;
    position: absolute;
}
    .TeslaLogo {
    position: absolute;
    top: 12px;
    left: 45px;
    width: 130px;
    length: auto;
    }
    .grid-container{
    display: grid;
    margin-left: 350px;
    grid-template-columns: 90px 90px 90px 90px 90px 90px 90px 90px 90px 90px; 
    }
    .ModelY{
    position: absolute;
    top: 60px;
    left: 550px;
    font-size: 300%;
    font-weight: 550;
    }
    .Probefahrt{
    position: absolute;
    top: 115px;
    left: 533px;
    font-size: 150%;
    font-weight: 200;
    text-decoration: underline;
    }
    .Sicherheitsbewertung{
        position: absolute;
    top: 635px;
    left: 500px;
    font-size: 100%;
    }
    .Konfiguration{
    position: absolute;
    top: 575px;
    left: 1050px;
    font-size: 100%;
    border: 25px solid lightgray;
    background-color: lightgray;
    }
    .Bestand {
    position: absolute;
    top: 575px;
    left: 870px;
    font-size: 100%;
    border: 25px solid dimgray;
    background-color: dimgray;
    color: white;
    }
</style>
```