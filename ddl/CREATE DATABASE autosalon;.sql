CREATE DATABASE autosalon;
GO

USE autosalon;
GO

CREATE TABLE zaposleni(
    id INT PRIMARY KEY IDENTITY(1, 1),
    ime VARCHAR(100),
    prezime VARCHAR(100)
)
GO
CREATE TABLE iznajmljivanje(
    id INT PRIMARY KEY IDENTITY(1, 1),
    datum DATE,
    cijena INT,
    id_zaposlenog INT,
    FOREIGN KEY (id_zaposlenog) REFERENCES zaposleni(id)
)
GO
CREATE TABLE tip_vozila(
    ime VARCHAR(100) PRIMARY KEY
)
GO
CREATE TABLE vozilo(
    reg_br VARCHAR(10) PRIMARY KEY,
    godiste INT,
    ime_tipa VARCHAR(100),
    FOREIGN KEY (ime_tipa) REFERENCES tip_vozila(ime)
)
GO
CREATE TABLE teretna_vozila(
    reg_br_vozila VARCHAR(10) PRIMARY KEY
    FOREIGN KEY (reg_br_vozila) REFERENCES vozilo(reg_br)
)
GO
CREATE TABLE se_iznajmljuje(
    id_iznajmljivanja INT,
    reg_br_vozila VARCHAR(10),
    PRIMARY KEY(id_iznajmljivanja, reg_br_vozila),
    FOREIGN KEY (id_iznajmljivanja) REFERENCES iznajmljivanje(id),
    FOREIGN KEY (reg_br_vozila) REFERENCES vozilo(reg_br)
)
GO