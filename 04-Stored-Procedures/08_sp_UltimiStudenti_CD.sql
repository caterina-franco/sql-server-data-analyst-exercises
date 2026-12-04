/*
=============================================================================
Author:      Caterina Franco
Create date: 2026-11-25
Description: Restituisce gli ultimi 5 o 10 studenti validando il parametro
             in ingresso con gestione esplicita dell'errore (RAISERROR).
=============================================================================
*/

USE ScuolaDb;
GO

CREATE OR ALTER PROCEDURE sp_UltimiStudenti_CD
    @NumeroRecord INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @NumeroRecord NOT IN (5, 10)
    BEGIN
        RAISERROR('Parametro non valido: puoi selezionare solo 5 oppure 10 record.', 16, 1);
        RETURN;
    END;

    SELECT TOP (@NumeroRecord)
        ISNULL(CONVERT(NVARCHAR(20), ClasseId), 'N/D') AS ClasseId,
        CONCAT(Nome, ' ', Cognome) AS [Nome Completo],
        ISNULL(CONVERT(NVARCHAR(10), DataNascita, 103), 'N/D') AS [Data Nascita],
        ISNULL(CodiceFiscale, 'N/D') AS CF,
        ISNULL(FORMAT(DataRegistrazione, 'MM/yyyy'), 'N/D') AS [Data Registrazione]
    FROM Studenti
    ORDER BY [Nome Completo] DESC;
END;
GO