#SQL 
## Acid
- **Atomicity** (Atomarität oder Abgeschlossenheit)
Bei einer Transaktion, bei der zwei oder mehr diskrete Informationsteile beteiligt sind, müssen entweder alle Teile oder gar keines ausgeführt werden.

- **Consistency** (Konsistenz)
Eine Transaktion erzeugt entweder einen neuen und gültigen Zustand der Daten oder ändert den bestehenden Zustand nicht.

- **Isolation** (Isolation oder Abgrenzung)
Eine Transaktion im Prozess, die noch nicht ausgeliefert worden ist, muss von anderen Transaktionen isoliert bleiben. 
Die erste wird hierbei succeeden, alle weiteren die mit der ersten Transaktion kollidieren, failen.

- **Durability** (Dauerhaftigkeit)
Nach einer erfolgreichen Transaktion werden die Daten so gespeichert, dass diese selbst im Falle eines Fehlers oder Ausfalls, vollständig und gültig gespeichert sind.