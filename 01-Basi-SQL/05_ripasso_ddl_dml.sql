/*
=============================================================================
ESERCITAZIONE RIEPILOGATIVA: DDL, DML, VINCOLI E DISTINCT
Obiettivo: Creazione da zero di un database aziendale (Azienda_Db), definizione
           di chiavi primarie/esterne, vincoli di integrità (CHECK, UNIQUE),
           alterazione dello schema e gestione dei duplicati.
=============================================================================
*/

USE master;
GO

-- Creazione del database (con controllo di esistenza per riesecuzione sicura)
IF DB_ID('Azienda_Db') IS NOT NULL
    DROP DATABASE Azienda_Db;
GO

CREATE DATABASE Azienda_Db;
GO

USE Azienda_Db;
GO

-- =============================================
-- 1. DDL: CREAZIONE TABELLE E RELAZIONI
-- =============================================

CREATE TABLE Dipendenti (
    DipendenteId INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Nome NVARCHAR(100) NOT NULL,
    Cognome NVARCHAR(100) NOT NULL,
    CodiceFiscale CHAR(16) NOT NULL UNIQUE,
    Telefono NVARCHAR(25) NULL,
    Email NVARCHAR(50) NULL
);

CREATE TABLE Stipendi (
    StipendioId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    DipendenteId INT NOT NULL,
    Importo DECIMAL(10, 2) NOT NULL,
    DataPagamento DATE DEFAULT GETDATE(),
    OreLavorate DECIMAL(5,2) NOT NULL,
    TasseRitenute DECIMAL(10,2),
    Straordinari DECIMAL(5,2),

    CONSTRAINT FK_Stipendi_Dipendenti FOREIGN KEY (DipendenteId) 
        REFERENCES Dipendenti(DipendenteId)
);
GO

-- =============================================
-- 2. DDL: MODIFICA STRUTTURA E VINCOLI (ALTER / CHECK)
-- =============================================

-- Esempi di rinomina oggetti tramite stored procedure di sistema:
-- EXEC sp_rename 'Dipendente', 'Dipendenti';
-- EXEC sp_rename 'Dipendenti.Codice_Fiscale', 'CodiceFiscale';

-- Modifica tipo e nullabilità di una colonna
ALTER TABLE Stipendi 
ALTER COLUMN TasseRitenute DECIMAL(10,2) NOT NULL;

-- Aggiunta di una nuova colonna
ALTER TABLE Dipendenti
ADD Ruolo NVARCHAR(50) NULL;

-- Aggiunta di vincoli CHECK per garantire la qualità dei dati
ALTER TABLE Stipendi
ADD CONSTRAINT CK_Stipendi_Importo CHECK (Importo >= 0);

ALTER TABLE Stipendi
ADD CONSTRAINT CK_Stipendi_Ore CHECK (OreLavorate >= 0 AND Straordinari >= 0);

ALTER TABLE Stipendi
ADD CONSTRAINT CK_Stipendi_Tasse CHECK (TasseRitenute >= 0);

-- Verifica dei vincoli attivi tramite viste di catalogo di sistema
SELECT 
    name AS NomeVincolo,
    type_desc AS TipoVincolo
FROM sys.check_constraints
WHERE parent_object_id = OBJECT_ID('Stipendi');
GO

-- =============================================
-- 3. DML: POPOLAMENTO E VERIFICA DATI
-- =============================================

INSERT INTO Dipendenti (Nome, Cognome, CodiceFiscale, Telefono, Email)
VALUES
    ('Beniamino', 'Floris', 'CPMRA85M01H500RE', '+393562148900', 'ben.flo@example.com'),
    ('Mario', 'Rossi', 'RSMRA85M01H500RE', '+393562147000', 'm.rossi@example.com'),
    ('Christian', 'Pegoraro', 'PGRCRS1234567890', '+392345678901', 'c.pegoraro@example.it'),
    ('Francesca', 'Pitzanti', 'FGHYWBSSSHAUAJGS', '+393567896478', 'f.pitzanti@example.it'),
    ('Simone', 'Ale', 'SIMO243567YTR67O', '+390003336767', 'simo.ale@example.it'),
    ('Jeanyfer', 'Andrades', 'ARCD234056YK258P', '+393586541324', 'j.andrades@example.it'),
    ('Raquel', 'Santana', 'DFSGSD8266225N12', '+393214569000', 'raquelsantana@example.it'),
    ('Chiara', 'Bono', 'BCAS562147XS456O', '+394512365478', 'c.bono@example.it'),
    ('Davide', 'De Rossi', 'DDR216354TA258D1', '+393885265630', 'd.rossi@example.com'),
    ('Elena', 'Bianchi', 'BNCELN95M41F205X', '+393218942100', 'e.bianchi@example.it'),
    ('Paolo', 'Rossi', 'PUEKOI157893DOIE', '+393587468700', 'paolorossi@example.it'),
    ('Italo', 'Massacesi', 'MSSTLI45P56E567I', '+393238123456', 'italo.m@example.com');

INSERT INTO Stipendi (DipendenteId, Importo, DataPagamento, OreLavorate, TasseRitenute, Straordinari)
VALUES
    (1, 2300.00, '2026-11-10', 175.00, 350.00, 15.00),
    (2, 2200.00, '2025-12-08', 160.00, 310.50, 9.00),
    (3, 2900.00, '2026-11-30', 168.00, 450.00, 12.00),
    (4, 3200.00, '2026-04-30', 176.00, 600.00, 18.00),
    (5, 5000.00, '2026-03-30', 100.00, 875.00, 15.00),
    (6, 3500.00, '2026-02-18', 150.00, 250.00, 12.00),
    (7, 1850.00, '2026-06-28', 145.00, 250.00, 8.00),
    (8, 2600.00, '2026-05-30', 200.00, 350.00, 80.00),
    (9, 3100.00, '2026-11-15', 150.00, 300.00, 10.00),
    (10, 3500.00, '2026-01-30', 160.00, 500.00, 20.00),
    (11, 3000.00, '2026-12-18', 165.00, 500.00, 10.00),
    (12, 1500.00, '2026-09-30', 120.00, 180.00, 2.00);

SELECT * FROM Dipendenti;
SELECT * FROM Stipendi;
GO

-- =============================================
-- 4. GESTIONE DEI DUPLICATI (DISTINCT)
-- =============================================

USE ScuolaDb;
GO

-- Inserimento record di test per verificare la deduplicazione
INSERT INTO Studenti (Nome, Cognome, DataNascita, CodiceFiscale, Sesso, Email, Telefono, Indirizzo, Citta, Attivo)
VALUES ('Luca', 'Rossi', '2009-01-01', 'RSSLCU09A01D548K', 'M', 'l.rossi@studenti.it', '+393200258945', 'Via Roma 10', 'Ferrara', 0);

-- Estrazione combinazioni univoche di Nome e Cognome
SELECT DISTINCT
    Nome, 
    Cognome
FROM Studenti 
WHERE Nome = 'Luca'
ORDER BY Nome ASC;