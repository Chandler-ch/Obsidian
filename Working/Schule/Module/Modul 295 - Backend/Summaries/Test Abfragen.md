#JavaScript #HTTP #JSON
Betrachten Sie die folgende JavaScript-Promise-Implementierung:

```javascript
const getData = new Promise((resolve, reject) => {
  setTimeout(() => resolve('Daten erhalten'), 2000);
});

getData.then((data) => console.log(data));
```

Was passiert nach der Ausführung dieses Codes?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/2.png]]

----
Welche der folgenden Optionen sind gültige HTTP-Verben für RESTful APIs?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/3.png]]

----
Betrachten Sie die folgende Implementierung von Endpunkten mit Express:

```javascript
const express = require('express');
const app = express();

app.get('/users/:id', (req, res) => {
  res.send(`User ID: ${req.params.id}`);
});

app.listen(3000, () => console.log('Server läuft auf Port 3000'));
```

Was passiert, wenn der Endpunkt `/users/42` aufgerufen wird?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/4.png]]

----
Gegeben ist folgender JavaScript-Code:

```javascript
const items = [
  { id: 1, name: 'Item 1', price: 100 },
  { id: 2, name: 'Item 2', price: 200 },
  { id: 3, name: 'Item 3', price: 300 },
];

const total = items.reduce((acc, item) => acc + item.price, 0);
```

Was ist der Wert von `total` nach der Ausführung des Codes?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/5.png]]

---
Betrachten Sie die folgende Express-Anwendung:

```javascript
const express = require('express');
const app = express();

app.use(express.json());

app.post('/api/data', (req, res) => {
  if (!req.body.key) {
    return res.status(400).send('Bad Request: Key fehlt');
  }

  console.log(`Received data: ${req.body.key}`);
  res.status(200).send('Daten erfolgreich empfangen');
});

app.listen(3000, () => console.log('Server läuft auf Port 3000'));
```

Welche der folgenden CURL-Anfragen sendet erfolgreich Daten an den `/api/data`-Endpunkt?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/6.png]]

---
Betrachten Sie die folgende Express-Anwendung:

```javascript
const express = require('express');
const app = express();

function isMagic(num) {
  if (num <= 1) return false;
  for (let i = 2; i <= Math.sqrt(num); i++) {
    if (num % i === 0) return false;
  }
  return true;
}

app.get('/api/check/:number', (req, res) => {
  const number = parseInt(req.params.number, 10);
  if (isNaN(number)) {
    res.status(400).send('Bad Request: Ungültige Eingabe');
  } else {
    res.status(200).send(isMagic(number) ? 'true' : 'false');
  }
});

app.listen(3000, () => console.log('Server läuft auf Port 3000'));
```

Angenommen, die Anwendung ist auf "[http://localhost:3000](http://localhost:3000/)" gehostet. Welches Ergebnis erhalten Sie, wenn Sie den folgenden Endpunkt mehrfach aufrufen `/api/check/:number` und dabei :number jeweils mit 2,7,11,20,21 ersetzen?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/7.png]]

---
Mit welchem Statuscode sollte eine Anfrage beantwortet werden, wenn die Identität des Clients dem Backend unbekannt und somit kein Zugriff erlaubt ist.
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/8.png]]

---
Mit welchem Statuscode sollte eine Anfrage beantwortet werden, wenn die Identität des Clients dem Backend bekannt und damit kein Zugriff erlaubt ist.
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/9.png]]

---
Von einem HTTP-Backend wird ein vorhandener und gültiger Endpunkt aufgerufen:  
  

```
GET http://localhost:4021/users/22?sortBy=username&search=gmail.com&active=true
```

Welche Query Parameter werden übergeben?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/10.png]]

---
Welche Aussagen zu HTTP treffen zu?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/11.png]]![[11 2.png]]

---
Welche Aussagen zu HTTP Headers treffen zu?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/12.png]]![[12 2.png]]

---
Welche HTTP Methode sollte benutzt werden, um eine Ressource zu löschen?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/13.png]]

---
In der Adressleiste des Browser steht https://moodle.zli.ch. Welche Port wird für den Aufruf verwendet?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/14.png]]

---
Welche Aussagen zu Node.js treffen zu?
![[Working/Schule/Module/Modul 295 - Backend/Summaries/Bilder/15.png]]
![[15 2.png]]