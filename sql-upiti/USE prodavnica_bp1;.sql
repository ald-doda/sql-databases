USE prodavnica_bp1;

SELECT * FROM kategorija;
SELECT * FROM proizvod;
SELECT * FROM kupac;
SELECT * FROM narudzba;
SELECT * FROM stavka_narudzbe;

SELECT YEAR(n.datum) AS godina,
       COUNT(n.id_narudzba) AS broj_narudzbi
FROM narudzba n
GROUP BY YEAR(n.datum)
ORDER BY godina;

SELECT k.ime, k.prezime
FROM kupac k
WHERE NOT EXISTS (
    SELECT *
    FROM kategorija kat
    WHERE NOT EXISTS (
        SELECT *
        FROM narudzba n
        INNER JOIN stavka_narudzbe sn
            ON n.id_narudzba = sn.id_narudzba
        INNER JOIN proizvod p
            ON sn.id_proizvod = p.id_proizvod
        WHERE n.id_kupac = k.id_kupac
          AND p.id_kategorija = kat.id_kategorija
    )
)


SELECT k.ime, k.prezime 
FROM kupac k 
WHERE NOT EXISTS(
    SELECT *
    FROM narudzba n  
    INNER JOIN stavka_narudzbe sn ON n.id_narudzba = sn.id_narudzba
    INNER JOIN proizvod p ON sn.id_proizvod = p.id_proizvod
    INNER JOIN kategorija k2 ON p.id_kategorija = k2.id_kategorija
    WHERE k2.naziv = 'Hrana' AND n.id_kupac = k.id_kupac
)
GROUP BY k.id_kupac, k.ime, k.prezime

SELECT k.ime, k.prezime
FROM kupac k
WHERE EXISTS(
    SELECT n.id_kupac, SUM(sn.kolicina*sn.cijena)
    FROM stavka_narudzbe sn  
         INNER JOIN narudzba n ON sn.id_narudzba = n.id_narudzba
    WHERE n.id_kupac = k.id_kupac
    GROUP BY n.id_kupac
    HAVING SUM(sn.kolicina * sn.cijena) > 500
)
GROUP BY k.id_kupac, k.ime, k.prezime


SELECT k.ime, k.prezime, SUM(sn.kolicina) as Kolicina
FROM kupac k 
     INNER JOIN narudzba n ON k.id_kupac = n.id_kupac
     INNER JOIN stavka_narudzbe sn ON n.id_narudzba = sn.id_narudzba
GROUP BY k.id_kupac, k.ime, k.prezime

SELECT k.naziv, COUNT(p.id_proizvod)
FROM kategorija k 
     LEFT JOIN proizvod p ON k.id_kategorija = p.id_kategorija
GROUP BY k.id_kategorija, k.naziv
HAVING COUNT(p.id_proizvod) >= 2

SELECT k.naziv, COUNT(p.id_proizvod)
FROM kategorija k 
     LEFT JOIN proizvod p ON k.id_kategorija = p.id_kategorija 
GROUP BY k.id_kategorija, k.naziv

SELECT k.ime, k.prezime, COUNT(DISTINCT sn.id_proizvod) AS broj_proizvoda
FROM kupac k  
     INNER JOIN narudzba n ON k.id_kupac = n.id_kupac
     INNER JOIN stavka_narudzbe sn ON n.id_narudzba = sn.id_narudzba
     --INNER JOIN proizvod p ON sn.id_proizvod = p.id_proizvod
GROUP BY k.id_kupac, k.ime, k.prezime


SELECT p.naziv, p.cijena
FROM proizvod p
WHERE p.cijena > ANY(
    SELECT p2.cijena
    FROM proizvod p2 
    INNER JOIN kategorija k ON p2.id_kategorija = k.id_kategorija
    WHERE k.naziv = 'Tehnika'
)
GROUP BY p.id_proizvod, p.naziv, p.cijena


SELECT p.naziv, p.cijena
FROM proizvod p
WHERE p.cijena > ALL (
    SELECT p2.cijena
    FROM proizvod p2
         INNER JOIN kategorija k ON p2.id_kategorija = k.id_kategorija
    WHERE k.naziv = 'Tehnika'
)
GROUP BY p.id_proizvod, p.naziv, p.cijena


SELECT k.ime, k.prezime
FROM kupac k  
WHERE EXISTS(
    SELECT *
    FROM narudzba n  
    WHERE n.id_kupac = k.id_kupac
)
GROUP BY k.id_kupac, k.ime, k.prezime

SELECT DISTINCT k.ime, k.prezime
FROM kupac k 
     INNER JOIN narudzba n ON k.id_kupac = n.id_kupac
     INNER JOIN stavka_narudzbe sn ON n.id_narudzba = sn.id_narudzba
     INNER JOIN proizvod p ON sn.id_proizvod = p.id_proizvod
     INNER JOIN kategorija k2 ON p.id_kategorija = k2.id_kategorija
WHERE k2.naziv = 'Tehnika'


SELECT p.naziv
FROM proizvod p
WHERE NOT EXISTS (
    SELECT *
    FROM stavka_narudzbe sn
    WHERE sn.id_proizvod = p.id_proizvod
);


SELECT k.ime, k.prezime, COUNT(n.id_narudzba) AS broj_narudzbi
FROM kupac k 
     INNER JOIN narudzba n ON k.id_kupac = n.id_kupac
GROUP BY k.id_kupac, k.ime, k.prezime
HAVING COUNT(n.id_narudzba) > 2

SELECT p.naziv, p.cijena, k.naziv
FROM proizvod p
     INNER JOIN kategorija k ON p.id_kategorija = k.id_kategorija
GROUP BY p.id_proizvod,p.naziv, p.cijena, k.naziv

SELECT p.naziv, p.cijena, k.naziv
FROM proizvod p  
     INNER JOIN kategorija k ON p.id_kategorija = k.id_kategorija
WHERE p.cijena > 50
GROUP BY p.id_proizvod, p.naziv, p.cijena, k.naziv

SELECT k.naziv, COUNT(p.id_kategorija) AS br_proizvoda_kategorije
FROM kategorija k 
     INNER JOIN proizvod p ON k.id_kategorija = p.id_kategorija
GROUP BY k.id_kategorija, k.naziv

SELECT k.naziv, COUNT(p.id_kategorija) AS br_proizvoda_kategorije
FROM kategorija k  
     INNER JOIN proizvod p ON k.id_kategorija = p.id_kategorija
GROUP BY k.id_kategorija, k.naziv
HAVING COUNT(p.id_kategorija) > 2

SELECT k.naziv, SUM(p.cijena * p.stanje) AS sum_cijena
FROM kategorija k  
    INNER JOIN proizvod p ON k.id_kategorija = p.id_kategorija
GROUP BY k.id_kategorija, k.naziv

SELECT k.naziv, AVG(1.0 * p.cijena) AS prosjecna_cijena
FROM kategorija k  
     INNER JOIN proizvod p ON k.id_kategorija = p.id_kategorija
GROUP BY k.id_kategorija, k.naziv


SELECT p.naziv, p.cijena
FROM proizvod p  
WHERE p.cijena = (SELECT MAX(p2.cijena)
       FROM proizvod p2
)

SELECT p.naziv, p.cijena
FROM proizvod p  
WHERE p.cijena > (SELECT AVG(p2.cijena) FROM proizvod p2)