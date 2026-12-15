CREATE DATABASE instagram
GO

USE instagram
GO

-- Slika
CREATE TABLE slika(
    id INT PRIMARY KEY IDENTITY(1, 1),
    putanja VARCHAR(100)
)
GO
-- Korisnik
CREATE TABLE korisnik(
    username VARCHAR(100) PRIMARY KEY,
    datum_rodjenja DATE
)
GO
-- Post
CREATE TABLE post(
    id_posta INT PRIMARY KEY IDENTITY(1, 1),
    naslov VARCHAR(100),
    tekst TEXT,
    username_korisnika VARCHAR(100),
    FOREIGN KEY (username_korisnika) REFERENCES korisnik(username)
)
GO
-- Admin
CREATE TABLE admin(
    username_korisnika VARCHAR(100) PRIMARY KEY,
    FOREIGN KEY (username_korisnika) REFERENCES korisnik(username)
)
GO
-- Objava
CREATE TABLE objava(
    id_posta INT,
    id_slike INT,
    username_admina VARCHAR(100) NOT NULL,

    PRIMARY KEY (id_posta, id_slike),

    FOREIGN KEY (id_posta) REFERENCES post(id_posta),
    FOREIGN KEY (id_slike) REFERENCES slika(id),
    FOREIGN KEY (username_admina) REFERENCES admin(username_korisnika)
)
GO