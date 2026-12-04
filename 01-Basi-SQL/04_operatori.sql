/*
=============================================================================
        OPERATORI SQL E FILTRAGGIO AVANZATO
Database di riferimento: ScuolaDb
Obiettivo: Applicare operatori di confronto, logici, di assegnazione e speciali
           (BETWEEN, IN, LIKE, EXISTS) per interrogazioni complesse.
=============================================================================
*/

USE ScuolaDb;
GO

-- 1. OPERATORI DI CONFRONTO E ORDINAMENTO (=, <>, >, <, >=, <= | ORDER BY)
-- Estrazione dei voti sufficienti ordinati in senso crescente
SELECT * 
FROM Voti 
WHERE Voto >= 6.00
ORDER BY Voto ASC;


-- 2. OPERATORI LOGICI (AND, OR, NOT)
SELECT * 
FROM Pagamenti 
WHERE Importo >= 200 AND Importo <= 300;

SELECT * 
FROM Classi 
WHERE Descrizione IS NULL 
   OR Descrizione <> 'Classe formativa numero 22';


-- 3. VARIABILI E OPERATORI DI ASSEGNAZIONE (=, +=, -=, *=, /=, %=)
DECLARE @Importo DECIMAL(10,2) = 100.00;
SET @Importo += 50.00;
SELECT @Importo AS ImportoAggiornato;


-- 4. OPERATORI SPECIALI (BETWEEN, IN, LIKE, EXISTS)

-- BETWEEN: filtraggio su intervalli numerici o temporali
SELECT * 
FROM Pagamenti
WHERE Importo BETWEEN 200 AND 300;

SELECT * 
FROM Pagamenti
WHERE DataPagamento BETWEEN '2026-01-01 00:00:00' AND '2026-12-31 23:59:59' 
  AND MetodoPagamento = 'Carta' 
  AND Stato = 'In attesa';

-- IN / NOT IN: verifica di appartenenza a un elenco di valori
SELECT * 
FROM Docenti
WHERE DocenteId IN (1, 5, 15, 17); 

SELECT * 
FROM Voti
WHERE VotoId NOT IN (14, 5, 16, 30);

-- LIKE: ricerca tramite pattern matching (% = zero o più caratteri, _ = singolo carattere)
SELECT * 
FROM Studenti
WHERE Nome LIKE 'M%' AND Cognome LIKE '%i';

SELECT * 
FROM Studenti
WHERE Nome LIKE 'M_r%';

-- Filtraggio su componente specifica di una data (best practice rispetto a LIKE su DATE)
SELECT * 
FROM Iscrizioni
WHERE DAY(DataIscrizione) = 3 OR DAY(DataIscrizione) IN (13, 23);

-- EXISTS: verifica l'esistenza di almeno un record correlato nella subquery
SELECT 
    CONCAT(s.Nome, ' ', s.Cognome) AS Studente,
    s.CodiceFiscale AS CF
FROM Studenti AS s
WHERE EXISTS (
    SELECT 1 
    FROM Iscrizioni AS i
    WHERE s.StudenteId = i.StudenteId
);

SELECT 
    c.CorsoId,
    c.NomeCorso
FROM Corsi AS c
WHERE EXISTS (
    SELECT 1 
    FROM Iscrizioni AS i
    WHERE c.CorsoId = i.CorsoId
);