IF DB_ID(N'akademija_bp1') IS NULL
BEGIN
    CREATE DATABASE akademija_bp1;
END;
GO

USE akademija_bp1;
GO

IF OBJECT_ID(N'dbo.smjer', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.smjer (
        id_smjer INT PRIMARY KEY,
        naziv VARCHAR(80) NOT NULL UNIQUE
    );
END;
GO

IF OBJECT_ID(N'dbo.godina', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.godina (
        id_godina INT PRIMARY KEY,
        naziv VARCHAR(30) NOT NULL,
        redni_broj INT NOT NULL UNIQUE
    );
END;
GO

IF OBJECT_ID(N'dbo.profesor', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.profesor (
        id_profesor INT PRIMARY KEY,
        ime VARCHAR(50) NOT NULL,
        prezime VARCHAR(50) NOT NULL,
        datum_zaposlenja DATE NOT NULL
    );
END;
GO

IF OBJECT_ID(N'dbo.predmet', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.predmet (
        id_predmet INT PRIMARY KEY,
        naziv VARCHAR(100) NOT NULL UNIQUE,
        ects DECIMAL(4,1) NOT NULL,
        id_nosilac INT NOT NULL,
        CONSTRAINT FK_predmet_profesor FOREIGN KEY (id_nosilac)
            REFERENCES dbo.profesor(id_profesor)
    );
END;
GO

IF OBJECT_ID(N'dbo.predmet_smjer_godina', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.predmet_smjer_godina (
        id_predmet INT NOT NULL,
        id_smjer INT NOT NULL,
        id_godina INT NOT NULL,
        CONSTRAINT PK_predmet_smjer_godina PRIMARY KEY (id_predmet, id_smjer, id_godina),
        CONSTRAINT FK_psg_predmet FOREIGN KEY (id_predmet)
            REFERENCES dbo.predmet(id_predmet),
        CONSTRAINT FK_psg_smjer FOREIGN KEY (id_smjer)
            REFERENCES dbo.smjer(id_smjer),
        CONSTRAINT FK_psg_godina FOREIGN KEY (id_godina)
            REFERENCES dbo.godina(id_godina)
    );
END;
GO

IF OBJECT_ID(N'dbo.student', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.student (
        id_student INT PRIMARY KEY,
        ime VARCHAR(50) NOT NULL,
        prezime VARCHAR(50) NOT NULL,
        datum_upisa DATE NOT NULL,
        email VARCHAR(100) NOT NULL UNIQUE,
        id_smjer INT NOT NULL,
        id_godina INT NOT NULL,
        CONSTRAINT FK_student_smjer FOREIGN KEY (id_smjer)
            REFERENCES dbo.smjer(id_smjer),
        CONSTRAINT FK_student_godina FOREIGN KEY (id_godina)
            REFERENCES dbo.godina(id_godina)
    );
END;
GO

IF OBJECT_ID(N'dbo.polaganje', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.polaganje (
        id_polaganje INT PRIMARY KEY,
        id_student INT NOT NULL,
        id_predmet INT NOT NULL,
        id_profesor INT NOT NULL,
        datum_polaganja DATE NOT NULL,
        ocjena TINYINT NOT NULL,
        CONSTRAINT CK_polaganje_ocjena CHECK (ocjena >= 5 AND ocjena <= 10),
        CONSTRAINT FK_polaganje_student FOREIGN KEY (id_student)
            REFERENCES dbo.student(id_student),
        CONSTRAINT FK_polaganje_predmet FOREIGN KEY (id_predmet)
            REFERENCES dbo.predmet(id_predmet),
        CONSTRAINT FK_polaganje_profesor FOREIGN KEY (id_profesor)
            REFERENCES dbo.profesor(id_profesor)
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.smjer)
BEGIN
    INSERT INTO dbo.smjer (id_smjer, naziv) VALUES
    (1, 'Informatika'),
    (2, 'Racunarstvo'),
    (3, 'Matematika'),
    (4, 'Primijenjena matematika');
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.godina)
BEGIN
    INSERT INTO dbo.godina (id_godina, naziv, redni_broj) VALUES
    (1, 'Prva godina', 1),
    (2, 'Druga godina', 2),
    (3, 'Treca godina', 3);
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.profesor)
BEGIN
    INSERT INTO dbo.profesor (id_profesor, ime, prezime, datum_zaposlenja) VALUES
    (1, 'Jovan', 'Markovic', '2014-09-01'),
    (2, 'Milena', 'Petrovic', '2010-02-15'),
    (3, 'Dragan', 'Nikolic', '2018-10-01'),
    (4, 'Ana', 'Vukovic', '2012-03-12'),
    (5, 'Luka', 'Ilic', '2021-09-01');
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.predmet)
BEGIN
    INSERT INTO dbo.predmet (id_predmet, naziv, ects, id_nosilac) VALUES
    (1, 'Programiranje 1', 6.0, 1),
    (2, 'Matematika 1', 7.0, 2),
    (3, 'Diskretna matematika', 6.0, 3),
    (4, 'Baze podataka 1', 6.0, 4),
    (5, 'Objektno-orijentisano programiranje', 6.0, 1),
    (6, 'Distribuirani racunarski sistemi', 5.0, 5),
    (7, 'Algoritmi i strukture podataka', 6.0, 5),
    (8, 'Engleski jezik 1', 3.0, 2),
    (9, 'Statistika', 6.0, 3),
    (10, 'Racunarske mreze', 5.0, 4);
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.predmet_smjer_godina)
BEGIN
    INSERT INTO dbo.predmet_smjer_godina (id_predmet, id_smjer, id_godina) VALUES
    (1, 1, 1), (1, 2, 1),
    (2, 1, 1), (2, 2, 1), (2, 3, 1), (2, 4, 1),
    (3, 1, 1), (3, 2, 1), (3, 3, 1), (3, 4, 1),
    (4, 1, 2), (4, 2, 2),
    (5, 1, 2), (5, 2, 2),
    (6, 1, 3), (6, 2, 3),
    (7, 1, 2), (7, 2, 2), (7, 3, 3),
    (8, 1, 1), (8, 2, 1), (8, 3, 1), (8, 4, 1),
    (9, 3, 2), (9, 4, 2),
    (10, 1, 3), (10, 2, 3);
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.student)
BEGIN
    INSERT INTO dbo.student (id_student, ime, prezime, datum_upisa, email, id_smjer, id_godina) VALUES
    (1, 'Ana', 'Markovic', '2023-10-01', 'ana.markovic@example.com', 1, 3),
    (2, 'Marko', 'Jovanovic', '2022-10-03', 'marko.jovanovic@example.com', 1, 3),
    (3, 'Jovana', 'Petrovic', '2023-10-02', 'jovana.petrovic@example.com', 2, 3),
    (4, 'Petar', 'Nikolic', '2024-10-01', 'petar.nikolic@example.com', 2, 2),
    (5, 'Milica', 'Ilic', '2024-10-01', 'milica.ilic@example.com', 3, 2),
    (6, 'Nikola', 'Popovic', '2024-10-02', 'nikola.popovic@example.com', 1, 2),
    (7, 'Sara', 'Vukovic', '2024-10-03', 'sara.vukovic@example.com', 2, 2),
    (8, 'Luka', 'Radovic', '2022-10-01', 'luka.radovic@example.com', 1, 3),
    (9, 'Ivana', 'Kovacevic', '2025-10-01', 'ivana.kovacevic@example.com', 4, 1),
    (10, 'Stefan', 'Jankovic', '2023-10-04', 'stefan.jankovic@example.com', 3, 3);
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.polaganje)
BEGIN
    INSERT INTO dbo.polaganje (id_polaganje, id_student, id_predmet, id_profesor, datum_polaganja, ocjena) VALUES
    (1, 1, 1, 1, '2024-06-20', 8),
    (2, 1, 2, 2, '2024-06-25', 7),
    (3, 1, 3, 3, '2024-09-10', 9),
    (4, 1, 8, 2, '2024-09-15', 10),
    (5, 1, 4, 4, '2025-02-10', 9),
    (6, 1, 5, 1, '2025-06-18', 8),
    (7, 1, 6, 5, '2026-06-12', 7),
    (8, 2, 1, 1, '2023-06-20', 5),
    (9, 2, 1, 1, '2023-09-12', 7),
    (10, 2, 2, 2, '2023-09-20', 6),
    (11, 2, 3, 3, '2024-02-15', 5),
    (12, 2, 4, 4, '2025-02-12', 5),
    (13, 2, 5, 1, '2025-06-15', 6),
    (14, 2, 6, 5, '2026-06-10', 5),
    (15, 3, 1, 1, '2024-06-18', 9),
    (16, 3, 2, 2, '2024-06-25', 8),
    (17, 3, 3, 3, '2024-09-10', 9),
    (18, 3, 8, 2, '2024-09-15', 8),
    (19, 3, 4, 4, '2025-02-10', 10),
    (20, 3, 5, 1, '2025-06-18', 9),
    (21, 3, 6, 5, '2026-06-12', 8),
    (22, 4, 1, 1, '2025-06-20', 6),
    (23, 4, 2, 2, '2025-06-25', 5),
    (24, 4, 3, 3, '2025-09-10', 6),
    (25, 4, 4, 4, '2026-02-10', 7),
    (26, 4, 8, 2, '2026-02-15', 8),
    (27, 4, 7, 5, '2026-06-18', 7),
    (28, 5, 2, 2, '2025-06-25', 9),
    (29, 5, 3, 3, '2025-09-10', 8),
    (30, 5, 8, 2, '2025-09-15', 9),
    (31, 5, 9, 3, '2026-02-12', 10),
    (32, 6, 1, 1, '2025-06-20', 5),
    (33, 6, 2, 2, '2025-06-25', 5),
    (34, 6, 3, 3, '2025-09-10', 5),
    (35, 6, 4, 4, '2026-02-10', 5),
    (36, 6, 5, 1, '2026-06-18', 5),
    (37, 6, 6, 5, '2026-09-12', 5),
    (38, 7, 1, 1, '2025-06-20', 7),
    (39, 7, 2, 2, '2025-06-25', 6),
    (40, 7, 4, 4, '2026-02-10', 8),
    (41, 7, 5, 1, '2026-06-18', 8),
    (42, 7, 8, 2, '2025-09-15', 9),
    (43, 8, 1, 1, '2023-06-20', 10),
    (44, 8, 2, 2, '2023-06-25', 9),
    (45, 8, 3, 3, '2023-09-10', 10),
    (46, 8, 4, 4, '2024-02-10', 9),
    (47, 8, 5, 1, '2024-06-18', 10),
    (48, 8, 6, 5, '2025-06-12', 9),
    (49, 8, 10, 4, '2026-02-12', 8),
    (50, 10, 1, 1, '2024-06-20', 6),
    (51, 10, 2, 2, '2024-06-25', 7),
    (52, 10, 3, 3, '2024-09-10', 6),
    (53, 10, 4, 4, '2025-02-10', 6),
    (54, 10, 5, 1, '2025-06-18', 5),
    (55, 10, 9, 3, '2026-02-12', 8),
    (56, 1, 7, 5, '2026-06-20', 8),
    (57, 1, 10, 4, '2026-09-15', 7);
END;
GO

SELECT 'smjer' AS tabela, COUNT(*) AS broj_redova FROM dbo.smjer
UNION ALL SELECT 'godina', COUNT(*) FROM dbo.godina
UNION ALL SELECT 'profesor', COUNT(*) FROM dbo.profesor
UNION ALL SELECT 'predmet', COUNT(*) FROM dbo.predmet
UNION ALL SELECT 'predmet_smjer_godina', COUNT(*) FROM dbo.predmet_smjer_godina
UNION ALL SELECT 'student', COUNT(*) FROM dbo.student
UNION ALL SELECT 'polaganje', COUNT(*) FROM dbo.polaganje;
GO
