#HTTP
- GET
Wenn man quasi etwas bekommen möchte. Ein normaler Zugriff auf eine Webseite per URL ist eine GET Request.

- POST
Bei POST fügt man in der Regel Sachen ein. POST /users/{id} fügt einen neuen User hinzu.

- DELETE
Bei DELETE will man etwas löschen. DELETE /users/1 löscht den User mit der ID 1.

- UPDATE
Bei UPDATE wird etwas bestehendes mit etwas neuem erstetzt. UPDATE /users/1 updated die Werte mit den neuen, mitgeschickten Werten.

- PATCH
Bei PATCH wird etwas bestehendes nicht direkt in allen Werten überschrieben, jedoch es ändert sich dieser Wert, der im Body mitgeschickt wird.


Wie gesagt kann man die ganzen Methoden nicht von selbst ausführen. Man brauch dafür eine weitere Software um diese Aktionen zu performen. So etwas wie Postman.