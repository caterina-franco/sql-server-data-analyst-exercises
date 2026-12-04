/*
=============================================================================
            STORED PROCEDURES - CONCETTI BASE E TEMPLATE
Database di riferimento: ScuolaDb
Obiettivo: Incapsulare logica procedurale T-SQL riutilizzabile, parametrizzata
           e precompilata sul server.
=============================================================================
*/

USE ScuolaDb;
GO

SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

-- =============================================
-- Author:      Caterina Franco
-- Create date: 2026-11-25
-- Description: Stored procedure dimostrativa con parametri di input opzionali
-- =============================================
CREATE OR ALTER PROCEDURE sp_TemplateEsempio
    @Param1 INT = 0,
    @Param2 INT = 0
AS
BEGIN
    -- Evita l'invio dei messaggi "(X righe interessate)" migliorando le prestazioni
    SET NOCOUNT ON;

    SELECT 
        @Param1 AS PrimoParametro, 
        @Param2 AS SecondoParametro,
        (@Param1 + @Param2) AS Somma;
END;
GO