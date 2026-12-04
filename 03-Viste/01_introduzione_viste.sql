/*
=============================================================================
        LE VISTE (SQL VIEWS) - CONCETTI BASE
Database di riferimento: ScuolaDb
Obiettivo: Creare tabelle virtuali riutilizzabili per incapsulare query,
           semplificare l'accesso ai dati e proteggere le colonne sensibili.
=============================================================================
*/

USE ScuolaDb;
GO

-- Una VIEW è una tabella virtuale basata sul risultato di una query SELECT.
-- Non memorizza dati fisici (salvo viste indicizzate), ma legge dinamicamente
-- dalle tabelle sottostanti ad ogni interrogazione.

CREATE OR ALTER VIEW vw_BaseStudenti
AS
    SELECT 
        StudenteId,
        Nome,
        Cognome,
        Email,
        Attivo
    FROM Studenti;
GO