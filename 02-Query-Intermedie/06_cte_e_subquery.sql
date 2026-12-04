/*
=============================================================================
        COMMON TABLE EXPRESSIONS (CTE) E SUBQUERY
Database di riferimento: ScuolaDb
Obiettivo: Strutturare query complesse in blocchi modulari e leggibili tramite
           CTE (WITH) e sottoquery scalari per analisi comparative.
=============================================================================
*/

USE ScuolaDb;
GO

-- =============================================
-- 1. COMMON TABLE EXPRESSION (CTE)
-- =============================================
-- Calcolo del numero di iscritti per ogni corso (inclusi i corsi a 0 iscritti)

;WITH IscrittiPerCorso AS (
    SELECT
        CorsoId,
        COUNT(*) AS NumeroIscritti
    FROM Iscrizioni
    GROUP BY CorsoId
)
SELECT 
    c.NomeCorso, 
    COALESCE(x.NumeroIscritti, 0) AS NumeroIscritti
FROM Corsi AS c
LEFT JOIN IscrittiPerCorso AS x 
    ON x.CorsoId = c.CorsoId
ORDER BY NumeroIscritti DESC, c.NomeCorso ASC;


-- =============================================
-- 2. SUBQUERY SCALARE NEL WHERE
-- =============================================
-- Estrazione degli studenti che hanno ottenuto un voto superiore alla media generale

SELECT 
    CONCAT(s.Nome, ' ', s.Cognome) AS Studente,
    c.NomeCorso AS Corso,
    v.Voto
FROM Voti AS v
INNER JOIN Iscrizioni AS i 
    ON v.IscrizioneId = i.IscrizioneId
INNER JOIN Studenti AS s 
    ON i.StudenteId = s.StudenteId
INNER JOIN Corsi AS c 
    ON i.CorsoId = c.CorsoId
WHERE v.Voto > (
    SELECT AVG(Voto) 
    FROM Voti
)
ORDER BY v.Voto DESC;