/*
=============================================================================
		FUNZIONI DI AGGREGAZIONE E REPORTISTICA (GROUP BY, HAVING)
Database di riferimento: ScuolaDb
Obiettivo: Calcolare KPI aggregati (COUNT, SUM, AVG, MIN, MAX), raggruppare
           i dati per dimensioni di analisi e filtrare i gruppi tramite HAVING.
=============================================================================
*/

USE ScuolaDb;
GO

-- =============================================
-- 1. KPI E METRICHE GLOBALI
-- =============================================

-- Conteggio totale degli studenti a sistema
SELECT COUNT(*) AS [Totale Studenti]
FROM Studenti;

-- Media generale dei voti arrotondata a due cifre decimali
SELECT CONVERT(DECIMAL(10,2), AVG(Voto)) AS [Media Voti]
FROM Voti;

-- Valore economico complessivo dei pagamenti registrati
SELECT SUM(Importo) AS [Totale Pagamenti]
FROM Pagamenti;

-- Voto minimo e massimo registrati
SELECT 
    MIN(Voto) AS [Voto Minimo],
    MAX(Voto) AS [Voto Massimo]
FROM Voti;


-- =============================================
-- 2. RAGGRUPPAMENTI E FILTRI SUI GRUPPI (GROUP BY / HAVING)
-- =============================================

-- Corsi con almeno 2 studenti iscritti
SELECT 
    c.NomeCorso AS [Nome del Corso],
    COUNT(i.StudenteId) AS [Totale Studenti]
FROM Corsi AS c
INNER JOIN Iscrizioni AS i 
    ON c.CorsoId = i.CorsoId
GROUP BY c.NomeCorso
HAVING COUNT(i.StudenteId) >= 2
ORDER BY [Totale Studenti] DESC;

-- Studenti che risultano iscritti a 2 o più corsi
SELECT 
    CONCAT(s.Nome, ' ', s.Cognome) AS [Nome Completo],
    COUNT(i.CorsoId) AS [Numero Corsi Iscritti]
FROM Studenti AS s
INNER JOIN Iscrizioni AS i 
    ON s.StudenteId = i.StudenteId
GROUP BY s.StudenteId, s.Nome, s.Cognome
HAVING COUNT(i.CorsoId) >= 2
ORDER BY [Numero Corsi Iscritti] DESC;


-- =============================================
-- 3. DEDUPLICAZIONE SU JOIN (DISTINCT)
-- =============================================

-- Elenco univoco dei corsi che hanno almeno un'iscrizione
SELECT DISTINCT 
    c.NomeCorso
FROM Corsi AS c
INNER JOIN Iscrizioni AS i
    ON i.CorsoId = c.CorsoId;

-- Elenco univoco degli studenti iscritti ad almeno un corso
SELECT DISTINCT
    CONCAT(s.Nome, ' ', s.Cognome) AS NomeCompleto
FROM Studenti AS s
INNER JOIN Iscrizioni AS i
    ON i.StudenteId = s.StudenteId;


-- =============================================
-- 4. QUERY ANALITICA COMPLETA MULTI-TABELLA
-- =============================================

-- Vista d'insieme che collega anagrafiche, iscrizioni, pagamenti, didattica e valutazioni
SELECT 
    CONCAT(s.Nome, ' ', s.Cognome) AS Studente,
    cl.NomeClasse AS Classe,
    a.NomeAnno AS [Anno Scolastico],
    c.NomeCorso AS Corso,
    i.Stato AS [Stato Iscrizione],
    paga.Importo AS [Importo Pagato],
    paga.Stato AS [Stato Pagamento],
    l.Titolo AS Lezione,
    al.NomeAula AS Aula,
    CONCAT(d.Nome, ' ', d.Cognome) AS Docente,
    v.Voto
FROM Studenti AS s
INNER JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
INNER JOIN Pagamenti AS paga 
    ON paga.IscrizioneId = i.IscrizioneId
INNER JOIN Corsi AS c
    ON c.CorsoId = i.CorsoId
INNER JOIN AnniScolastici AS a
    ON a.AnnoScolasticoId = i.AnnoScolasticoId
INNER JOIN Classi AS cl
    ON cl.ClasseId = s.ClasseId
INNER JOIN Lezioni AS l
    ON l.CorsoId = c.CorsoId
INNER JOIN Aule AS al
    ON al.AulaId = l.AulaId
INNER JOIN Docenti AS d
    ON d.DocenteId = l.DocenteId
INNER JOIN Voti AS v
    ON v.IscrizioneId = i.IscrizioneId;