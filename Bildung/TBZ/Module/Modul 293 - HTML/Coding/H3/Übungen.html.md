#Code #HTML
<!DOCTYPE html>
<!-- Übung 1 -->
<h1>Übung 1</h1>
<form>
    Was ist ihr Lieblingsspiel?<br />
    <input type="radio" name="Gaming" value="AHiT">A Hat in Time<br />
    <input type="radio" name="Gaming" value="BatIM" selected>Bendy and the Ink Maschine<br />
    <input type="radio" name="Gaming" value="Civilization">Civilization<br />
    <input type="radio" name="Gaming" value="Danganronpa">Danganronpa<br />
    <input type="radio" name="Gaming" value="FFXV">Final Fantasy XV<br />
    <input type="radio" name="Gaming" value="GoW">God of War<br />
    <input type="radio" name="Gaming" value="Minecraft">Minecraft<br />
    <input type="radio" name="Gaming" value="LiS 1">Life is Strange 1<br />
    <input type="radio" name="Gaming" value="MHR">Monster Hunter Rise<br />
    <input type="radio" name="Gaming" value="Overcooked 2">Overcooked 2<br />
    <optgroup label="Andere"></optgroup>
    <input type="radio" name="Gaming" value="Ich spiele keine Spiele">Ich spiele keine Spiele<br />
    <input type="radio" name="Gaming" value="Andere">Andere: <input type="text" name="name" value="Shinobi Striker" /><br />
</form>
    <br />
    <br />
    <form>
    Welche der folgenden Spiele spielen sie regelmässig?<br />
    <input type="checkbox" name="Gaming" value="AHiT">A Hat in Time<br />
    <input type="checkbox" name="Gaming" value="BatIM" selected>Bendy and the Ink Maschine<br />
    <input type="checkbox" name="Gaming" value="Civilization">Civilization<br />
    <input type="checkbox" name="Gaming" value="Danganronpa">Danganronpa<br />
    <input type="checkbox" name="Gaming" value="FFXV">Final Fantasy XV<br />
    <input type="checkbox" name="Gaming" value="GoW">God of War<br />
    <input type="checkbox" name="Gaming" value="Minecraft">Minecraft<br />
    <input type="checkbox" name="Gaming" value="LiS 1">Life is Strange 1<br />
    <input type="checkbox" name="Gaming" value="MHR">Monster Hunter Rise<br />
    <input type="checkbox" name="Gaming" value="Overcooked 2">Overcooked 2<br />
    <optgroup label="Andere"></optgroup>
    <input type="checkbox" name="Gaming" value="Ich spiele keine Spiele">Ich spiele keine Spiele<br />
    <input type="checkbox" name="Gaming" value="Andere">Andere: <input type="text" name="name" value="Shinobi Striker" /><br />
</form>
<!-- optgroup? Es ist ein Subtitle welcher Fett angezeigt wird. Dieser kann in Auflistungen angewandt werden zwischen 2 Zeilen den Titel zu platzieren.  -->
<!-- Übung 2 -->
<br />
<br />
<br />
<h1>Übung 2</h1>
<form>
    <fieldset>
     <legend>Lieblingsspeise:</legend>
     Welches ist ihre Lieblingsspeise:<br />
     <select name="food2">
         <optgroup label="Speisen"></optgroup>
         <option value="Pasta">Pasta</option>
         <option value="Reis" selected>Reis</option>
         <option value="Kartoffeln">Kartoffeln</option>
     </select>
    </fieldset>
   </form>
   <!-- Übung 3 -->
<br />
<br />
<br />
<h1>Übung 3</h1>
<form>
    <fieldset>
     <legend>Lieblingsspeise:</legend>
     Welches ist ihre Lieblingsspeise:<br />
     <select name="food2">
         <optgroup label="Speisen"></optgroup>
         <option value="Pasta">Pasta</option>
         <option value="Reis" selected>Reis</option>
         <option value="Kartoffeln">Kartoffeln</option>
     </select>
    </fieldset>
   </form>
<input type="image" id="image" alt="Essen"
       src="https://www.ab-in-den-urlaub.de/magazin/wp-content/uploads/2021/07/1629885933_Amerikanisches-Essen.jpg">
```html
<!DOCTYPE html>
<!-- Übung 1 -->
<h1>Übung 1</h1>
<form>
    Was ist ihr Lieblingsspiel?<br />
    <input type="radio" name="Gaming" value="AHiT">A Hat in Time<br />
    <input type="radio" name="Gaming" value="BatIM" selected>Bendy and the Ink Maschine<br />
    <input type="radio" name="Gaming" value="Civilization">Civilization<br />
    <input type="radio" name="Gaming" value="Danganronpa">Danganronpa<br />
    <input type="radio" name="Gaming" value="FFXV">Final Fantasy XV<br />
    <input type="radio" name="Gaming" value="GoW">God of War<br />
    <input type="radio" name="Gaming" value="Minecraft">Minecraft<br />
    <input type="radio" name="Gaming" value="LiS 1">Life is Strange 1<br />
    <input type="radio" name="Gaming" value="MHR">Monster Hunter Rise<br />
    <input type="radio" name="Gaming" value="Overcooked 2">Overcooked 2<br />
    <optgroup label="Andere"></optgroup>
    <input type="radio" name="Gaming" value="Ich spiele keine Spiele">Ich spiele keine Spiele<br />
    <input type="radio" name="Gaming" value="Andere">Andere: <input type="text" name="name" value="Shinobi Striker" /><br />
</form>
    <br />
    <br />
    <form>
    Welche der folgenden Spiele spielen sie regelmässig?<br />
    <input type="checkbox" name="Gaming" value="AHiT">A Hat in Time<br />
    <input type="checkbox" name="Gaming" value="BatIM" selected>Bendy and the Ink Maschine<br />
    <input type="checkbox" name="Gaming" value="Civilization">Civilization<br />
    <input type="checkbox" name="Gaming" value="Danganronpa">Danganronpa<br />
    <input type="checkbox" name="Gaming" value="FFXV">Final Fantasy XV<br />
    <input type="checkbox" name="Gaming" value="GoW">God of War<br />
    <input type="checkbox" name="Gaming" value="Minecraft">Minecraft<br />
    <input type="checkbox" name="Gaming" value="LiS 1">Life is Strange 1<br />
    <input type="checkbox" name="Gaming" value="MHR">Monster Hunter Rise<br />
    <input type="checkbox" name="Gaming" value="Overcooked 2">Overcooked 2<br />
    <optgroup label="Andere"></optgroup>
    <input type="checkbox" name="Gaming" value="Ich spiele keine Spiele">Ich spiele keine Spiele<br />
    <input type="checkbox" name="Gaming" value="Andere">Andere: <input type="text" name="name" value="Shinobi Striker" /><br />
</form>
<!-- optgroup? Es ist ein Subtitle welcher Fett angezeigt wird. Dieser kann in Auflistungen angewandt werden zwischen 2 Zeilen den Titel zu platzieren.  -->
<!-- Übung 2 -->
<br />
<br />
<br />
<h1>Übung 2</h1>
<form>
    <fieldset>
     <legend>Lieblingsspeise:</legend>
     Welches ist ihre Lieblingsspeise:<br />
     <select name="food2">
         <optgroup label="Speisen"></optgroup>
         <option value="Pasta">Pasta</option>
         <option value="Reis" selected>Reis</option>
         <option value="Kartoffeln">Kartoffeln</option>
     </select>
    </fieldset>
   </form>
   <!-- Übung 3 -->
<br />
<br />
<br />
<h1>Übung 3</h1>
<form>
    <fieldset>
     <legend>Lieblingsspeise:</legend>
     Welches ist ihre Lieblingsspeise:<br />
     <select name="food2">
         <optgroup label="Speisen"></optgroup>
         <option value="Pasta">Pasta</option>
         <option value="Reis" selected>Reis</option>
         <option value="Kartoffeln">Kartoffeln</option>
     </select>
    </fieldset>
   </form>
<input type="image" id="image" alt="Essen"
       src="https://www.ab-in-den-urlaub.de/magazin/wp-content/uploads/2021/07/1629885933_Amerikanisches-Essen.jpg">
```