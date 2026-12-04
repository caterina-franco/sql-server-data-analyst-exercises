/*
=============================================================================
VISTA: vw_ListaStudentiIscrittiCorsi
Obiettivo: Fornire un dataset denormalizzato pronto per reportistica su
           studenti iscritti, classi di appartenenza e dettagli dei corsi.
=============================================================================
*/

USE ScuolaDb;
GO

CREATE OR ALTER VIEW vw_ListaStudentiIscrittiCorsi
AS
    SELECT 
        cl.NomeClasse AS Classe,
        a.NomeAnno AS [Anno Scolastico],
        CONCAT(s.Nome, ' ', s.Cognome) AS Studente,
        LEFT(s.CodiceFiscale, 6) + '**********' AS CodiceFiscale,
        s.Email,
        c.NomeCorso AS [Nome del Corso],
        ISNULL(c.Descrizione, 'Non definita') AS [Descrizione Corso],
        CONVERT(NVARCHAR(10), i.DataIscrizione, 104) AS [Data Iscrizione],
        i.Stato AS [Stato Iscrizione]
    FROM Studenti AS s
    INNER JOIN Iscrizioni AS i
        ON s.StudenteId = i.StudenteId
    INNER JOIN Corsi AS c
        ON c.CorsoId = i.CorsoId
    INNER JOIN AnniScolastici AS a
        ON a.AnnoScolasticoId = i.AnnoScolasticoId
    INNER JOIN Classi AS cl
        ON cl.ClasseId = s.ClasseId;
GO