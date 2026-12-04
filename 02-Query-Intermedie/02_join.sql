/*
=============================================================================
        RELAZIONI TRA TABELLE (INNER JOIN)
Database di riferimento: ScuolaDb
Obiettivo: Combinare dati provenienti da più tabelle normalizzate tramite
           chiavi primarie ed esterne (PK/FK).
=============================================================================
*/

USE ScuolaDb;
GO

-- 1. INNER JOIN tra Studenti e Iscrizioni
-- Restituisce l'elenco degli studenti che hanno almeno un'iscrizione registrata
SELECT 
    CONCAT(s.Nome, ' ', s.Cognome) AS Studente,
    s.CodiceFiscale AS CF,
    s.Email,
    i.DataIscrizione AS [Data Iscrizione],
    i.Stato
FROM Studenti AS s
INNER JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId;


-- 2. INNER JOIN multiplo (Studenti -> Iscrizioni -> Corsi)
-- Estrae gli studenti con iscrizione attiva o sospesa includendo i dettagli del corso
SELECT 
    CONCAT(s.Nome, ' ', s.Cognome) AS Studente,
    s.CodiceFiscale AS CF,
    s.Email,
    i.DataIscrizione AS [Data Iscrizione],
    i.Stato,
    c.NomeCorso AS [Nome del Corso],
    c.Descrizione
FROM Studenti AS s
INNER JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
INNER JOIN Corsi AS c
    ON c.CorsoId = i.CorsoId
WHERE i.Stato IN ('Attiva', 'Sospesa')
ORDER BY i.Stato ASC, Studente ASC;