/*
=============================================================================
        OPERAZIONI CRUD (CREATE, READ, UPDATE, DELETE)
Database di riferimento: ScuolaDb
Obiettivo: Gestire il ciclo di vita dei record (inserimento, lettura, 
aggiornamento condizionale ed eliminazione sicura).
=============================================================================
*/

USE ScuolaDb;
GO

-- =============================================
-- 1. CREATE (INSERT INTO)
-- =============================================

-- Inserimento massivo di nuove iscrizioni con data corrente (GETDATE)
INSERT INTO Iscrizioni (StudenteId, CorsoId, DataIscrizione, AnnoScolasticoId)
VALUES
    (13, 2, GETDATE(), 30),
    (20, 5, GETDATE(), 30),
    (8,  3, GETDATE(), 30),
    (24, 4, GETDATE(), 30),
    (7,  1, GETDATE(), 30),
    (15, 2, GETDATE(), 30);

-- Inserimento di un nuovo studente e verifica
INSERT INTO dbo.Studenti (
    ClasseId, Nome, Cognome, DataNascita, Sesso, CodiceFiscale, 
    Email, Telefono, Indirizzo, Citta, DataRegistrazione, Attivo
)
VALUES (
    31, 'Marco', 'Valeri', '1995-04-12', 'M', 'VLRMRC95D12L407K', 
    'm.valeri@example.com', '+393698521470', 'Via Codigoro 85', 'Treviso', GETDATE(), 1
);

SELECT * 
FROM Studenti 
WHERE CodiceFiscale = 'VLRMRC95D12L407K';

-- Associazione dello studente ai corsi
INSERT INTO Iscrizioni (StudenteId, CorsoId, DataIscrizione, AnnoScolasticoId)
VALUES
    (31, 4, GETDATE(), 30),
    (31, 3, GETDATE(), 30);
GO

-- =============================================
-- 2. UPDATE (Aggiornamento condizionale)
-- =============================================
-- Nota: Specificare sempre la clausola WHERE per evitare di sovrascrivere
-- l'intera tabella.

-- Aggiornamento dello stato di un'iscrizione specifica
UPDATE Iscrizioni
SET Stato = 'Completata'
WHERE IscrizioneId = 22;

SELECT * 
FROM Iscrizioni 
WHERE IscrizioneId = 22;

-- Migrazione delle iscrizioni dal corso 2 al corso 30
UPDATE Iscrizioni
SET CorsoId = 30
WHERE CorsoId = 2;
GO

-- =============================================
-- 3. DELETE (Eliminazione record)
-- =============================================
-- Sintassi standard per la rimozione mirata di record:
/*
DELETE FROM Iscrizioni
WHERE Stato = 'Annullata' AND DataIscrizione < '2025-01-01';
*/

-- Verifica finale dello stato delle tabelle
SELECT * FROM Studenti;
SELECT * FROM Corsi;
SELECT * FROM Iscrizioni;