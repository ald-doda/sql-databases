USE akademija_bp1
GO


SELECT * FROM dbo.smjer;
SELECT * FROM dbo.godina;
SELECT * FROM dbo.profesor;
SELECT * FROM dbo.predmet;
SELECT * FROM dbo.predmet_smjer_godina;
SELECT * FROM dbo.student;
SELECT * FROM dbo.polaganje;

SELECT s.ime, s.prezime, sm.naziv AS naziv_studijskog_programa, gd.naziv AS godina_studija
FROM dbo.student s  
     INNER JOIN dbo.smjer sm ON s.id_smjer = sm.id_smjer
     INNER JOIN dbo.godina gd ON s.id_godina = gd.id_godina
GROUP BY s.id_student, s.ime, s.prezime, sm.naziv, gd.naziv


SELECT st.ime, st.prezime, sm.naziv AS naziv_smjera
FROM dbo.student st 
     INNER JOIN dbo.smjer sm ON st.id_smjer = sm.id_smjer
WHERE sm.naziv = 'Racunarstvo'
GROUP BY st.id_student, st.ime, st.prezime, sm.naziv

SELECT sm.naziv, COUNT(st.id_student) AS broj_upisanih
FROM dbo.smjer sm 
    INNER JOIN dbo.student st ON st.id_smjer = sm.id_smjer
GROUP BY sm.id_smjer, sm.naziv


SELECT p.naziv, AVG(pol.ocjena)
FROM dbo.predmet p 
     INNER JOIN dbo.polaganje pol ON p.id_predmet = pol.id_predmet
GROUP BY p.id_predmet, p.naziv
HAVING AVG(pol.ocjena) > 7

SELECT p.ime, p.prezime, AVG(pol.ocjena) AS prosjecna_ocjena
FROM profesor p
     INNER JOIN polaganje pol ON p.id_profesor = pol.id_profesor
GROUP BY p.id_profesor, p.ime, p.prezime
HAVING AVG(pol.ocjena) > 7.5

SELECT p.naziv, COUNT(DISTINCT pol.id_student) AS broj_polozenih
FROM predmet p 
     INNER JOIN polaganje pol ON pol.id_predmet = p.id_predmet
WHERE pol.ocjena >= 6
GROUP BY p.id_predmet, p.naziv

SELECT s.ime, s.prezime
FROM student s
WHERE NOT EXISTS(
    SELECT *
    FROM polaganje pol 
         INNER JOIN predmet pre ON pre.id_predmet = pol.id_predmet
    WHERE pol.id_student = s.id_student AND pre.naziv = 'Matematika 1'
)
GROUP BY s.id_student, s.ime, s.prezime


SELECT p.naziv
FROM predmet p  
     INNER JOIN polaganje pol ON pol.id_predmet = p.id_predmet
GROUP BY p.id_predmet, p.naziv
HAVING AVG(pol.ocjena) > ALL (SELECT AVG(pol2.ocjena)
              FROM polaganje pol2 
)

SELECT YEAR(pol.datum_polaganja) AS godina, COUNT(pol.id_polaganje) AS broj_polaganja
FROM dbo.polaganje pol
GROUP BY YEAR(pol.datum_polaganja)
ORDER BY godina;

SELECT p.ime, p.prezime,
       DATEDIFF(YEAR, p.datum_zaposlenja, GETDATE()) AS godine_staza
FROM dbo.profesor p;

SELECT s.ime, s.prezime
FROM student s
     INNER JOIN smjer sm ON s.id_smjer = sm.id_smjer
WHERE sm.naziv = 'Matematika'
GROUP BY s.id_student, s.ime, s.prezime
UNION
SELECT s2.ime, s2.prezime
FROM student s2
     INNER JOIN smjer sm2 ON s2.id_smjer = sm2.id_smjer
WHERE sm2.naziv = 'Racunarstvo'
GROUP BY s2.id_student, s2.ime, s2.prezime

SELECT s.ime, s.prezime
FROM student s  
     INNER JOIN polaganje pol ON pol.id_student = s.id_student
     INNER JOIN predmet pred ON pred.id_predmet = pol.id_predmet
WHERE pred.naziv = 'Matematika 1' AND pol.ocjena >= 6
GROUP BY s.id_student, s.ime, s.prezime
INTERSECT
SELECT s.ime, s.prezime
FROM student s  
     INNER JOIN polaganje pol ON pol.id_student = s.id_student
     INNER JOIN predmet pred ON pred.id_predmet = pol.id_predmet 
WHERE pred.naziv = 'Programiranje 1' AND pol.ocjena >= 6
GROUP BY s.id_student, s.ime, s.prezime

SELECT s.ime, s.prezime
FROM student s  
     INNER JOIN polaganje pol ON pol.id_student = s.id_student
     INNER JOIN predmet pred ON pred.id_predmet = pol.id_predmet 
WHERE pred.naziv = 'Programiranje 1' AND pol.ocjena >= 6
GROUP BY s.id_student, s.ime, s.prezime
EXCEPT
SELECT s.ime, s.prezime
FROM student s  
     INNER JOIN polaganje pol ON pol.id_student = s.id_student  
     INNER JOIN predmet pred ON pred.id_predmet = pol.id_predmet
WHERE pred.naziv = 'Matematika 1' AND pol.ocjena >= 6
GROUP BY s.id_student, s.ime, s.prezime


SELECT p.ime, p.prezime, COUNT(pol.id_polaganje) AS broj_polaganja
FROM profesor p  
     INNER JOIN polaganje pol ON pol.id_profesor = p.id_profesor
GROUP BY p.id_profesor, p.ime, p.prezime
HAVING COUNT(pol.id_profesor) > 5

SELECT s.naziv, COUNT(pol.id_polaganje) AS br_polozenih
FROM smjer s  
     INNER JOIN student st ON st.id_smjer = s.id_smjer
     INNER JOIN polaganje pol ON pol.id_student = st.id_student
WHERE pol.ocjena >= 6
GROUP BY s.id_smjer, s.naziv

SELECT s.ime, s.prezime
FROM student s  
WHERE NOT EXISTS(
    SELECT *
    FROM polaganje pol 
    WHERE pol.id_student = s.id_student AND pol.ocjena >= 6
)
GROUP BY s.id_student, s.ime, s.prezime


SELECT s.ime, s.prezime, AVG(pol.ocjena)
FROM student s  
     INNER JOIN polaganje pol ON pol.id_student = s.id_student
GROUP BY s.id_student, s.ime, s.prezime
HAVING AVG(pol.ocjena) = (SELECT MAX(prosjeci.prosjek) FROM (SELECT AVG(pol2.ocjena) AS prosjek
FROM polaganje pol2
GROUP BY pol2.id_student) AS prosjeci)

SELECT s.ime, s.prezime
FROM student s
WHERE NOT EXISTS (
    SELECT *
    FROM predmet p
    WHERE NOT EXISTS (
        SELECT *
        FROM polaganje pol
        WHERE pol.id_student = s.id_student
          AND pol.id_predmet = p.id_predmet
          AND pol.ocjena >= 6
    )
);

SELECT p.ime, p.prezime, AVG(pol.ocjena) AS Prosjek_profesora
FROM profesor p  
     INNER JOIN polaganje pol ON pol.id_profesor = p.id_profesor
GROUP BY p.id_profesor, p.ime, p.prezime
HAVING AVG(pol.ocjena) > (SELECT AVG(p2.ocjena) FROM polaganje p2)

SELECT s.ime, s.prezime, COUNT(DISTINCT pol.id_predmet) AS br_polozenih
FROM student s
     INNER JOIN polaganje pol ON pol.id_student = s.id_student
WHERE pol.ocjena >= 6
GROUP BY s.id_student, s.ime, s.prezime
HAVING COUNT(DISTINCT pol.id_predmet) >= 3

SELECT YEAR(g.datum_polaganja), COUNT(g.id_polaganje)
FROM polaganje g
GROUP BY YEAR(g.datum_polaganja)
ORDER BY YEAR(g.datum_polaganja) ASC

SELECT p.ime, p.prezime
FROM profesor p
WHERE NOT EXISTS (
    SELECT *
    FROM polaganje pol
    WHERE pol.id_profesor = p.id_profesor
)
GROUP BY p.id_profesor, p.ime, p.prezime

SELECT p.naziv
FROM predmet p
WHERE NOT EXISTS(
    SELECT *
    FROM polaganje pol 
    WHERE pol.ocjena >= 6 AND pol.id_predmet = p.id_predmet
)
GROUP BY p.id_predmet, p.naziv
