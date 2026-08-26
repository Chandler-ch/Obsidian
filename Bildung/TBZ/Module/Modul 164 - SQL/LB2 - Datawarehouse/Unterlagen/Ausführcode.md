```sql
SELECT f.filialen, q.quartal, a.artikelname, anzahl umsatz, gewinn FROM facts
JOIN artikel a ON fk_artikel = a.id
JOIN quartale q ON fk_quartale = q.id
JOIN filiale f ON fk_filiale = f.id
ORDER BY facts.id;

-- Load Data from CSV-File:
LOAD DATA INFILE "C:\RohdatenDataWareHouse - LB2_2.csv"
INTO TABLE Importe
CHARACTER SET 'latin1'
FIELDS 
TERMINATED BY ';' 
ENCLOSED BY '"' LINES 
TERMINATED BY '\r\n'
IGNORE 1 LINES;

INSERT INTO filiale (filialen)
SELECT DISTINCT importe.filialen
FROM importe
WHERE importe.filialen NOT IN (SELECT filiale.filialen FROM filiale);

INSERT INTO quartale (Quartal)
SELECT DISTINCT importe.quartal
FROM importe
WHERE importe.quartal NOT IN (SELECT quartale.quartal FROM quartale);

INSERT INTO artikel (artikelname)
SELECT DISTINCT importe.artikel
FROM importe
WHERE importe.artikel NOT IN (SELECT artikel.artikelname FROM artikel);

DELETE FROM facts;
INSERT INTO facts (Umsatz, Gewinn, Anzahl, fk_Quartale, fk_filiale, fk_artikel)
SELECT importe.umsatz, importe.gewinn, importe.anzahl, q.ID AS fk_quartale, f.ID AS fk_filiale, a.ID AS fk_artikel FROM importe
JOIN quartale q ON q.quartal = importe.Quartal
JOIN filiale f ON f.filialen = importe.filialen
JOIN artikel a ON a.artikelname = importe.artikel;

DELETE FROM importe;

```