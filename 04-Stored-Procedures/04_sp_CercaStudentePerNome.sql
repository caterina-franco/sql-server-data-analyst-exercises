/*
=============================================================================
Author:      Caterina Franco
Create date: 2026-11-25
Description: Ricerca parametrica di studenti tramite corrispondenza parziale
             sul nome (operatore LIKE).
=============================================================================
*/

USE ScuolaDb;
GO

CREATE OR ALTER PROCEDURE sp_CercaStudentePerNome
    @Nome NVARCHAR(50)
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
    WHERE Nome LIKE '%' + @Nome + '%'
    ORDER BY [Nome Completo] ASC;
END;
GO