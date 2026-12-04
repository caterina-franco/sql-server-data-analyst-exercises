/*
=============================================================================
INTERROGAZIONE DI BASE (SELECT, WHERE, ALIAS, TOP)
Database di riferimento: ScuolaDb (fornito durante il corso Data Analyst)
Obiettivo: Estrarre, filtrare e formattare dataset per reportistica e analisi.
=============================================================================
*/

USE ScuolaDb;
GO

-- 1. Estrazione completa da una tabella di lookup
SELECT * 
FROM AnniScolastici;


-- 2. Selezione mirata delle colonne necessarie per l'analisi
SELECT 
    Nome,
    Cognome,
    Email,
    CodiceFiscale,
    Sesso
FROM Studenti;


-- 3. Filtraggio puntuale tramite clausola WHERE
SELECT *
FROM Aule
WHERE AulaId = 6;


-- 4. Concatenazione di stringhe e utilizzo di Alias (AS) per la leggibilità del report
SELECT 
    Nome + ' ' + Cognome AS [Nome Completo], 
    CodiceFiscale AS [Codice Fiscale]
FROM Studenti;


-- 5. Gestione dei valori mancanti (IS NULL / IS NOT NULL)
SELECT * 
FROM Aule
WHERE Piano IS NULL;

SELECT * 
FROM Classi
WHERE ClasseID = 8;


-- 6. Limitazione del numero di record estratti (TOP)
SELECT TOP 5 *
FROM Studenti;

SELECT TOP 5 *
FROM Studenti
WHERE Sesso = 'F';

SELECT TOP 3 *
FROM Studenti
WHERE Sesso = 'M';