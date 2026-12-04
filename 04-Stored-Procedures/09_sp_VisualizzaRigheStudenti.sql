/*
=============================================================================
Author:      Caterina Franco
Create date: 2026-11-25
Description: Restituisce le prime ('P') o le ultime ('U') N righe della tabella
             Studenti ordinate per chiave primaria, con validazione del tipo.
=============================================================================
*/

USE ScuolaDb;
GO

CREATE OR ALTER PROCEDURE sp_VisualizzaRigheStudenti
    @NumeroRecord INT,
    @Tipo CHAR(1) -- 'P' = Primi record, 'U' = Ultimi record
AS
BEGIN
    SET NOCOUNT ON;

    IF @Tipo = 'P'
    BEGIN
        SELECT TOP (@NumeroRecord) 
            ISNULL(CONVERT(NVARCHAR(20), ClasseId), 'N/D') AS ClasseId,
            CONCAT(Nome, ' ', Cognome) AS [Nome Completo],
            ISNULL(CONVERT(NVARCHAR(10), DataNascita, 103), 'N/D') AS [Data Nascita],
            ISNULL(CodiceFiscale, 'N/D') AS CF,
            ISNULL(FORMAT(DataRegistrazione, 'MM/yyyy'), 'N/D') AS [Data Registrazione]
        FROM Studenti
        ORDER BY StudenteId ASC;
    END
    ELSE IF @Tipo = 'U'
    BEGIN
        SELECT TOP (@NumeroRecord)
            ISNULL(CONVERT(NVARCHAR(20), ClasseId), 'N/D') AS ClasseId,
            CONCAT(Nome, ' ', Cognome) AS [Nome Completo],
            ISNULL(CONVERT(NVARCHAR(10), DataNascita, 103), 'N/D') AS [Data Nascita],
            ISNULL(CodiceFiscale, 'N/D') AS CF,
            ISNULL(FORMAT(DataRegistrazione, 'MM/yyyy'), 'N/D') AS [Data Registrazione]
        FROM Studenti
        ORDER BY StudenteId DESC;
    END
    ELSE
    BEGIN
        RAISERROR('Valore non valido per @Tipo. Utilizzare ''P'' (Primi) oppure ''U'' (Ultimi).', 16, 1);
    END;
END;
GO