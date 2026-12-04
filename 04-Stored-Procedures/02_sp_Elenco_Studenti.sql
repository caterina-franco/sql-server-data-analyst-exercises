/*
=============================================================================
Author:      Caterina Franco
Create date: 2026-11-25
Description: Restituisce l'elenco completo degli studenti con data masking
             sul Codice Fiscale e decodifica dello stato di attività.
=============================================================================
*/

USE ScuolaDb;
GO

CREATE OR ALTER PROCEDURE sp_Elenco_Studenti
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        ISNULL(CONVERT(VARCHAR(20), ClasseId), 'N/D') AS ClasseId,
        CONCAT(Nome, ' ', Cognome) AS [Nome Completo],
        ISNULL(LOWER(Email), 'Non presente') AS Email,
        CONVERT(NVARCHAR(10), DataNascita, 103) AS DataNascita,
        LEFT(CodiceFiscale, 6) + '**********' AS CodiceFiscale,
        CASE 
            WHEN Attivo = 1 THEN 'Attivo' 
            ELSE 'Non Attivo'
        END AS Stato
    FROM Studenti
    ORDER BY [Nome Completo] ASC;
END;
GO