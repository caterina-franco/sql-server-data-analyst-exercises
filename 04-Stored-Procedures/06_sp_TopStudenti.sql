/*
=============================================================================
Author:      Caterina Franco
Create date: 2026-11-25
Description: Restituisce i primi N studenti in ordine alfabetico crescente.
=============================================================================
*/

USE ScuolaDb;
GO

CREATE OR ALTER PROCEDURE sp_TopStudenti
    @NumeroRecord INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (@NumeroRecord)
        ISNULL(CONVERT(NVARCHAR(20), ClasseId), 'N/D') AS ClasseId,
        CONCAT(Nome, ' ', Cognome) AS [Nome Completo],
        ISNULL(CONVERT(NVARCHAR(10), DataNascita, 103), 'N/D') AS [Data Nascita],
        ISNULL(CodiceFiscale, 'N/D') AS CF,
        ISNULL(FORMAT(DataRegistrazione, 'MM/yyyy'), 'N/D') AS [Data Registrazione]
    FROM Studenti
    ORDER BY [Nome Completo] ASC;
END;
GO