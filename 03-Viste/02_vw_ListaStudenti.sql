/*
=============================================================================
VISTA: vw_ListaStudenti
Obiettivo: Esporre un'anagrafica studenti pulita e conforme alla privacy
           (data masking sul Codice Fiscale e decodifica dello stato attivo).
=============================================================================
*/

USE ScuolaDb;
GO

CREATE OR ALTER VIEW vw_ListaStudenti
AS
    SELECT
        ISNULL(CONVERT(VARCHAR(20), ClasseId), 'N/D') AS ClasseId,
        CONCAT(Nome, ' ', Cognome) AS [Nome Completo],
        ISNULL(LOWER(Email), 'Non presente') AS Email,
        CONVERT(NVARCHAR(10), DataNascita, 104) AS DataNascita,
        LEFT(CodiceFiscale, 6) + '**********' AS CodiceFiscale,
        CASE 
            WHEN Attivo = 1 THEN 'Attivo' 
            ELSE 'Non Attivo'
        END AS Stato
    FROM Studenti;
GO