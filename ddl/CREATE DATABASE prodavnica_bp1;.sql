CREATE DATABASE prodavnica_bp1;
GO

USE prodavnica_bp1;
GO

CREATE TABLE kategorija (
    id_kategorija INT IDENTITY PRIMARY KEY,
    naziv VARCHAR(50)
);

CREATE TABLE proizvod (
    id_proizvod INT IDENTITY PRIMARY KEY,
    naziv VARCHAR(100),
    cijena DECIMAL(10,2),
    stanje INT,
    id_kategorija INT FOREIGN KEY REFERENCES kategorija(id_kategorija)
);

CREATE TABLE kupac (
    id_kupac INT IDENTITY PRIMARY KEY,
    ime VARCHAR(50),
    prezime VARCHAR(50),
    grad VARCHAR(50)
);

CREATE TABLE narudzba (
    id_narudzba INT IDENTITY PRIMARY KEY,
    id_kupac INT FOREIGN KEY REFERENCES kupac(id_kupac),
    datum DATE,
    status VARCHAR(30)
);

CREATE TABLE stavka_narudzbe (
    id_narudzba INT,
    id_proizvod INT,
    kolicina INT,
    cijena DECIMAL(10,2),
    PRIMARY KEY (id_narudzba, id_proizvod),
    FOREIGN KEY (id_narudzba) REFERENCES narudzba(id_narudzba),
    FOREIGN KEY (id_proizvod) REFERENCES proizvod(id_proizvod)
);

INSERT INTO kategorija (naziv)
VALUES
('Tehnika'),
('Knjige'),
('Odjeca'),
('Kucni aparati');

INSERT INTO proizvod (naziv, cijena, stanje, id_kategorija)
VALUES
('Laptop', 900, 10, 1),
('Mis', 20, 50, 1),
('Tastatura', 35, 30, 1),
('SQL knjiga', 25, 20, 2),
('Roman', 15, 40, 2),
('Duks', 40, 15, 3),
('Patike', 70, 12, 3),
('Blender', 55, 8, 4);

INSERT INTO kupac (ime, prezime, grad)
VALUES
('Ana', 'Markovic', 'Podgorica'),
('Marko', 'Jovanovic', 'Niksic'),
('Jovana', 'Petrovic', 'Bar'),
('Petar', 'Nikolic', 'Podgorica'),
('Milica', 'Ilic', 'Cetinje');

INSERT INTO narudzba (id_kupac, datum, status)
VALUES
(1, '2026-11-01', 'Isporucena'),
(2, '2026-11-03', 'Isporucena'),
(3, '2026-11-05', 'Obrada'),
(1, '2026-11-10', 'Isporucena'),
(4, '2026-11-12', 'Otkazana'),
(5, '2026-11-14', 'Isporucena'),
(2, '2026-11-20', 'Obrada');

INSERT INTO stavka_narudzbe
(id_narudzba, id_proizvod, kolicina, cijena)
VALUES
(1, 1, 1, 900),
(1, 2, 1, 20),
(2, 4, 2, 25),
(2, 5, 1, 15),
(3, 6, 1, 40),
(3, 7, 1, 70),
(4, 2, 2, 20),
(4, 3, 1, 35),
(5, 8, 1, 55),
(5, 5, 2, 15),
(6, 1, 1, 880),
(6, 3, 1, 35),
(7, 7, 1, 70),
(7, 4, 1, 25);