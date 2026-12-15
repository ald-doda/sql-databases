IF DB_ID('biblioteka_bp1') IS NULL
    CREATE DATABASE biblioteka_bp1;
GO
USE biblioteka_bp1;
GO

CREATE TABLE zanr (
    id_zanr INT IDENTITY(1,1) PRIMARY KEY,
    naziv VARCHAR(100) NOT NULL,
    opis TEXT
);
GO
CREATE TABLE autor (
    id_autor INT IDENTITY(1,1) PRIMARY KEY,
    ime VARCHAR(100) NOT NULL,
    prezime VARCHAR(100) NOT NULL,
    drzava VARCHAR(100)
);
GO
CREATE TABLE knjiga (
    id_knjiga INT IDENTITY(1,1) PRIMARY KEY,
    naslov VARCHAR(150) NOT NULL,
    godina_izdanja INT,
    isbn VARCHAR(20) UNIQUE,
    broj_primjeraka INT NOT NULL,
    id_zanr INT NOT NULL,
    FOREIGN KEY (id_zanr) REFERENCES zanr(id_zanr)
);
GO
CREATE TABLE knjiga_autor (
    id_knjiga INT,
    id_autor INT,
    PRIMARY KEY (id_knjiga, id_autor),
    FOREIGN KEY (id_knjiga) REFERENCES knjiga(id_knjiga),
    FOREIGN KEY (id_autor) REFERENCES autor(id_autor)
);
GO
CREATE TABLE clan (
    id_clan INT IDENTITY(1,1) PRIMARY KEY,
    ime VARCHAR(100) NOT NULL,
    prezime VARCHAR(100) NOT NULL,
    datum_uclanjenja DATE,
    email VARCHAR(150) UNIQUE
);
GO
CREATE TABLE bibliotekar (
    id_bibliotekar INT IDENTITY(1,1) PRIMARY KEY,
    ime VARCHAR(100) NOT NULL,
    prezime VARCHAR(100) NOT NULL,
    smjena VARCHAR(50)
);
GO
CREATE TABLE status_pozajmice (
    oznaka CHAR(1) PRIMARY KEY,
    opis TEXT
);
GO
CREATE TABLE pozajmica (
    id_pozajmica INT IDENTITY(1,1) PRIMARY KEY,
    id_knjiga INT NOT NULL,
    id_clan INT NOT NULL,
    id_bibliotekar INT NOT NULL,
    datum_pozajmice DATE NOT NULL,
    datum_vracanja DATE NULL,
    status_oznaka CHAR(1) NOT NULL,
    napomena VARCHAR(255) NULL,
    FOREIGN KEY (id_knjiga) REFERENCES knjiga(id_knjiga),
    FOREIGN KEY (id_clan) REFERENCES clan(id_clan),
    FOREIGN KEY (id_bibliotekar) REFERENCES bibliotekar(id_bibliotekar),
    FOREIGN KEY (status_oznaka) REFERENCES status_pozajmice(oznaka)
);
GO

INSERT INTO zanr (naziv, opis) VALUES
('Roman', 'Književna proza'),
('Fantastika', 'Fantastični i izmišljeni svjetovi'),
('Istorijski', 'Djela sa istorijskom tematikom'),
('Naucna fantastika', 'Nauka i budućnost');
GO
INSERT INTO autor (ime, prezime, drzava) VALUES
('Ivo', 'Andric', 'Bosna i Hercegovina'),
('J. K.', 'Rowling', 'Ujedinjeno Kraljevstvo'),
('Isaac', 'Asimov', 'SAD'),
('Mesa', 'Selimovic', 'Bosna i Hercegovina'),
('Ursula', 'Le Guin', 'SAD'),
('Lav', 'Tolstoj', 'Rusija');
GO
INSERT INTO knjiga (naslov, godina_izdanja, isbn, broj_primjeraka, id_zanr) VALUES
('Na Drini cuprija', 1940, '9780000000001', 4, 1),
('Travnicka hronika', 1945, '9780000000002', 3, 1),
('Harry Potter 1', 1997, '9780000000003', 8, 2),
('Harry Potter 2', 1998, '9780000000004', 6, 2),
('Foundation', 1951, '9780000000005', 5, 4),
('Ja, robot', 1950, '9780000000006', 4, 4),
('Dervis i smrt', 1966, '9780000000007', 2, 1),
('Hobit', 1937, '9780000000008', 7, 2),
('Lijeva ruka tame', 1969, '9780000000009', 3, 2),
('Antologija SF', 2001, '9780000000010', 2, 4),
('Rat i mir', 1869, '9780000000011', 1, 3);
GO
INSERT INTO knjiga_autor (id_knjiga, id_autor) VALUES
(1, 1), (2, 1), (3, 2), (4, 2), (5, 3), (6, 3),
(10, 3), (7, 4), (8, 5), (9, 5), (10, 5), (11, 6);
GO
INSERT INTO clan (ime, prezime, datum_uclanjenja, email) VALUES
('Ana', 'Markovic', '2020-02-10', 'ana@example.com'),
('Marko', 'Jovanovic', '2021-05-14', 'marko@example.com'),
('Jovana', 'Petrovic', '2019-09-01', 'jovana@example.com'),
('Petar', 'Nikolic', '2022-01-20', 'petar@example.com');
GO
INSERT INTO bibliotekar (ime, prezime, smjena) VALUES
('Milica', 'Ilic', 'Prva'),
('Nikola', 'Popovic', 'Druga'),
('Sara', 'Vukovic', 'Prva');
GO
INSERT INTO status_pozajmice (oznaka, opis) VALUES
('A', 'Aktivna'), ('V', 'Vracena'), ('Z', 'Zakasnila');
GO
INSERT INTO pozajmica
(id_knjiga, id_clan, id_bibliotekar, datum_pozajmice, datum_vracanja, status_oznaka, napomena)
VALUES
(1,1,1,'2020-03-10','2020-03-20','V',NULL),
(1,1,1,'2021-04-10','2021-04-20','V',NULL),
(1,1,1,'2022-05-10','2022-05-20','V',NULL),
(1,1,1,'2023-06-10','2023-06-20','V',NULL),
(1,1,1,'2024-07-10','2024-07-20','V',NULL),
(2,1,1,'2022-08-10','2022-08-20','V',NULL),
(3,1,1,'2021-09-10','2021-09-20','V',NULL),
(4,1,2,'2022-10-10','2022-10-20','V',NULL),
(5,1,1,'2023-11-10','2023-11-20','V',NULL),
(6,1,3,'2024-12-10','2024-12-20','V',NULL),
(11,1,2,'2021-01-10','2021-01-20','V',NULL),
(3,2,1,'2020-02-10','2020-02-20','V',NULL),
(4,2,2,'2021-03-10','2021-03-20','V',NULL),
(5,2,1,'2022-04-10','2022-04-20','Z','Zakasnjelo vracanje'),
(6,2,3,'2023-05-10','2023-05-20','V',NULL),
(3,2,1,'2024-06-10','2024-06-20','V',NULL),
(2,3,1,'2020-01-10','2020-01-20','V',NULL),
(1,3,1,'2021-02-10','2021-02-20','V',NULL),
(8,3,1,'2022-03-10','2022-03-20','V',NULL),
(9,3,1,'2023-04-10','2023-04-20','V',NULL),
(1,3,1,'2024-05-10','2024-05-20','V',NULL),
(7,4,2,'2021-01-15','2021-01-25','V',NULL),
(9,4,2,'2022-02-15','2022-02-25','V',NULL),
(11,4,2,'2023-03-15','2023-03-25','V',NULL),
(2,4,2,'2024-04-15','2024-04-25','V',NULL),
(8,3,1,'2024-08-10','2024-08-20','V','Dodatna pozajmica za testiranje');
GO

SELECT 'zanr' AS tabela, COUNT(*) AS broj_redova FROM zanr
UNION ALL SELECT 'autor', COUNT(*) FROM autor
UNION ALL SELECT 'knjiga', COUNT(*) FROM knjiga
UNION ALL SELECT 'knjiga_autor', COUNT(*) FROM knjiga_autor
UNION ALL SELECT 'clan', COUNT(*) FROM clan
UNION ALL SELECT 'bibliotekar', COUNT(*) FROM bibliotekar
UNION ALL SELECT 'status_pozajmice', COUNT(*) FROM status_pozajmice
UNION ALL SELECT 'pozajmica', COUNT(*) FROM pozajmica;
GO
