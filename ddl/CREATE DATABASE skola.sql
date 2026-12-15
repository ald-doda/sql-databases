CREATE DATABASE skola
GO

USE skola
GO

CREATE TABLE nastavnik(
    jmbg VARCHAR(13) PRIMARY KEY,
    ime VARCHAR(100),
    prezime VARCHAR(100),
)
GO
CREATE TABLE predmet(
    naziv VARCHAR(100) PRIMARY KEY,
    opis TEXT
)
GO
CREATE TABLE predaje(
    jmbg_nastavnika VARCHAR(13),
    naziv_predmeta VARCHAR(100),
    PRIMARY KEY (jmbg_nastavnika, naziv_predmeta),
    FOREIGN KEY (jmbg_nastavnika) REFERENCES nastavnik(jmbg),
    FOREIGN KEY (naziv_predmeta) REFERENCES predmet(naziv)
)
GO
CREATE TABLE specijalni_predmet(
    naziv_predmeta VARCHAR(100) PRIMARY KEY,
    FOREIGN KEY (naziv_predmeta) REFERENCES predmet(naziv)
)
GO
CREATE TABLE najspecijalniji_predmet(
    najspecijalniji_naziv VARCHAR(100) PRIMARY KEY,
    FOREIGN KEY (najspecijalniji_naziv) REFERENCES specijalni_predmet(naziv_predmeta)
)
GO