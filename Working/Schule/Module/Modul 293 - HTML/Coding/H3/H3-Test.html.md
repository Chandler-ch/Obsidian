#HTML #Code 
<!DOCTYPE html>
<html>
    <head></head>
    <body>
        <h1>Formular mit GET</h1>
        <form method="get">
            Name: <input type="text" name="name" value="Hans Muster" />
            <br />
            Alter: <input type="number" name="alter" value="31" />
            <br />
            <input type="submit" name="abschicken" />
        </form>
        <br/>
        <br/>
        <h1>Formular mit POST</h1>
        <form method="post">
            Name: <input type="text" name="name" value="Hans Muster" />
            <br />
            Alter: <input type="number" name="alter" value="31" />
            <br />
            <input type="submit" name="abschicken" />
        </form>
        <form>
            Welche Speisen mögen sie:<br />
            <input type="checkbox" name="food" value="Pasta" checked /><br />
            <input type="checkbox" name="food" value="Reis" checked /><br />
            <input type="checkbox" name="food" value="Kartoffeln" /><br />
            <br />
            Sind sie sicher?<br />
            <input type="checkbox" name="sicher" value="1" />
        </form>
        <form>
            Welches ist ihre Lieblingsspeise:<br />
            <input type="radio" name="food" value="Pasta" /><br />
            <input type="radio" name="food" value="Reis" checked /><br />
            <input type="radio" name="food" value="Kartoffeln" />
        </form>
        <form>
            Welche Speisen mögen sie:<br />
            <select name="food1" multiple>
                <option value="Pasta" selected>Pasta</option>
                <option value="Reis" selected>Reis</option>
                <option value="Kartoffeln">Kartoffeln</option>
            </select>
            <br />
            <br />
            Welches ist ihre Lieblingsspeise:<br />
            <select name="food2">
                <option value="Pasta">Pasta</option>
                <option value="Reis" selected>Reis</option>
                <option value="Kartoffeln">Kartoffeln</option>
            </select>
        </form>
        <form>
            <label for="name">Name: </label><input id="name" type="text" name="name" />
        </form>
                                
    </body>
</html>

```html
<!DOCTYPE html>
<html>
    <head></head>
    <body>
        <h1>Formular mit GET</h1>
        <form method="get">
            Name: <input type="text" name="name" value="Hans Muster" />
            <br />
            Alter: <input type="number" name="alter" value="31" />
            <br />
            <input type="submit" name="abschicken" />
        </form>
        <br/>
        <br/>
        <h1>Formular mit POST</h1>
        <form method="post">
            Name: <input type="text" name="name" value="Hans Muster" />
            <br />
            Alter: <input type="number" name="alter" value="31" />
            <br />
            <input type="submit" name="abschicken" />
        </form>
        <form>
            Welche Speisen mögen sie:<br />
            <input type="checkbox" name="food" value="Pasta" checked /><br />
            <input type="checkbox" name="food" value="Reis" checked /><br />
            <input type="checkbox" name="food" value="Kartoffeln" /><br />
            <br />
            Sind sie sicher?<br />
            <input type="checkbox" name="sicher" value="1" />
        </form>
        <form>
            Welches ist ihre Lieblingsspeise:<br />
            <input type="radio" name="food" value="Pasta" /><br />
            <input type="radio" name="food" value="Reis" checked /><br />
            <input type="radio" name="food" value="Kartoffeln" />
        </form>
        <form>
            Welche Speisen mögen sie:<br />
            <select name="food1" multiple>
                <option value="Pasta" selected>Pasta</option>
                <option value="Reis" selected>Reis</option>
                <option value="Kartoffeln">Kartoffeln</option>
            </select>
            <br />
            <br />
            Welches ist ihre Lieblingsspeise:<br />
            <select name="food2">
                <option value="Pasta">Pasta</option>
                <option value="Reis" selected>Reis</option>
                <option value="Kartoffeln">Kartoffeln</option>
            </select>
        </form>
        <form>
            <label for="name">Name: </label><input id="name" type="text" name="name" />
        </form>
                                
    </body>
</html>
```