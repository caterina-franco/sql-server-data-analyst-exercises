/*
=============================================================================
        ESERCITAZIONE AVANZATA SU JOIN E DATA CLEANING (LEFT JOIN, ISNULL)
Database di riferimento: ScuolaDb
Obiettivo: Costruire estrazioni pronte per la reportistica gestendo i valori
           NULL, la formattazione delle date e le relazioni 1-a-molti / molti-a-molti
           tramite LEFT JOIN.
=============================================================================
*/

USE ScuolaDb;
GO

-- =============================================
-- 1. PULIZIA E FORMATTAZIONE DATI (ISNULL, CONVERT, FORMAT)
-- =============================================

SELECT 
    ISNULL(CONVERT(NVARCHAR, ClasseId), 'N/D') AS ClasseId,
    CONCAT(Nome, ' ', Cognome) AS [Nome Completo],
    ISNULL(CONVERT(NVARCHAR, DataNascita, 103), 'N/D') AS [Data Nascita],
    ISNULL(Sesso, 'N/D') AS Sesso,
    ISNULL(CodiceFiscale, 'N/D') AS CF,
    ISNULL(Email, 'N/D') AS Email,
    ISNULL(Telefono, 'N/D') AS Telefono,
    ISNULL(Indirizzo, 'N/D') AS Indirizzo,
    ISNULL(Citta, 'N/D') AS Citta,
    ISNULL(FORMAT(DataRegistrazione, 'MM/yyyy'), 'N/D') AS [Mese/Anno Registrazione], 
    Attivo
FROM Studenti;


-- =============================================
-- 2. SIMULAZIONE RICHIESTE DI REPORTISTICA
-- =============================================

-- Richiesta 1: Primi 5 studenti in ordine alfabetico con anagrafica formattata
SELECT TOP 5
    ISNULL(CONVERT(NVARCHAR, ClasseId), 'N/D') AS ClasseId,
    CONCAT(Nome, ' ', Cognome) AS [Nome Completo],
    ISNULL(CONVERT(NVARCHAR, DataNascita, 103), 'N/D') AS [Data Nascita],
    ISNULL(Sesso, 'N/D') AS Sesso,
    ISNULL(CodiceFiscale, 'N/D') AS CF,
    ISNULL(FORMAT(DataRegistrazione, 'MM/yyyy'), 'N/D') AS [Mese/Anno Registrazione], 
    Attivo
FROM Studenti
ORDER BY [Nome Completo] ASC;

-- Richiesta 2: Elenco studentesse iscritte ordinato alfabeticamente
SELECT 
    ISNULL(CONVERT(NVARCHAR, s.ClasseId), 'N/D') AS ClasseId,
    CONCAT(s.Nome, ' ', s.Cognome) AS [Nome Completo],
    ISNULL(CONVERT(NVARCHAR, s.DataNascita, 103), 'N/D') AS [Data Nascita],
    ISNULL(s.CodiceFiscale, 'N/D') AS CF,
    ISNULL(FORMAT(s.DataRegistrazione, 'MM/yyyy'), 'N/D') AS [Mese/Anno Registrazione]
FROM Studenti AS s
INNER JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
WHERE s.Sesso = 'F'
ORDER BY [Nome Completo] ASC;

-- Richiesta 3: Report completo iscrizioni attive con dettagli economici del corso
SELECT 
    ISNULL(CONVERT(NVARCHAR, s.ClasseId), 'N/D') AS ClasseId,
    ISNULL(c.NomeCorso, 'Nome non definito') AS [Nome Corso],
    ISNULL(c.Descrizione, 'Non definita') AS Descrizione,
    ISNULL(c.Categoria, 'Non definita') AS Categoria,
    ISNULL(CONVERT(NVARCHAR, c.Costo), 'Non definito') AS Costo,
    CONCAT(s.Nome, ' ', s.Cognome) AS [Nome Completo],
    ISNULL(CONVERT(NVARCHAR, s.DataNascita, 103), 'N/D') AS [Data Nascita],
    ISNULL(s.CodiceFiscale, 'N/D') AS CF,
    ISNULL(FORMAT(s.DataRegistrazione, 'MM/yyyy'), 'N/D') AS [Mese/Anno Registrazione],
    ISNULL(CONVERT(NVARCHAR, i.DataIscrizione, 103), 'N/D') AS [Data Iscrizione],
    i.Stato
FROM Studenti AS s 
INNER JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
INNER JOIN Corsi AS c
    ON c.CorsoId = i.CorsoId
WHERE i.Stato = 'Attiva'
ORDER BY [Nome Completo] ASC;


-- =============================================
-- 3. LEFT JOIN E VISTA GLOBALE DEL DATABASE
-- =============================================

-- Mappatura docenti, corsi assegnati, lezioni e relative aule (inclusi docenti senza corsi)
SELECT 
    d.DocenteId,
    CONCAT(d.Nome, ' ', d.Cognome) AS Docente,
    c.NomeCorso,
    l.Titolo AS Lezione,
    a.NomeAula
FROM Docenti AS d
LEFT JOIN DocentiCorsi AS dc
    ON d.DocenteId = dc.DocenteId
LEFT JOIN Corsi AS c
    ON dc.CorsoId = c.CorsoId
LEFT JOIN Lezioni AS l
    ON dc.CorsoId = l.CorsoId
LEFT JOIN Aule AS a
    ON a.AulaId = l.AulaId;

-- Estrazione relazionale completa: percorso accademico, calendario lezioni e valutazioni
SELECT 
    s.StudenteId,
    CONCAT(s.Nome, ' ', s.Cognome) AS Studente,
    s.CodiceFiscale AS CF,
    ISNULL(cl.NomeClasse, 'Non assegnata') AS Classe,
    ISNULL(asx.NomeAnno, 'Non specificato') AS [Anno Scolastico],
    ISNULL(CONVERT(NVARCHAR, i.IscrizioneId), 'N/D') AS [Iscrizione Id],
    ISNULL(CONVERT(NVARCHAR, i.DataIscrizione, 103), 'N/D') AS [Data Iscrizione],
    ISNULL(i.Stato, 'Non specificato') AS [Stato Iscrizione],
    ISNULL(c.NomeCorso, 'Nessun corso') AS Corso,
    ISNULL(CONVERT(NVARCHAR, l.LezioneId), 'N/D') AS [Lezione Id],
    ISNULL(l.Titolo, 'Nessuna lezione') AS Lezione,
    ISNULL(CONVERT(NVARCHAR, l.DataLezione, 103), 'N/D') AS [Data Lezione],
    ISNULL(CONVERT(NVARCHAR(8), l.OraInizio, 108), 'N/D') AS [Ora Inizio],
    ISNULL(CONVERT(NVARCHAR(8), l.OraFine, 108), 'N/D') AS [Ora Fine],
    ISNULL(CONCAT(d.Nome, ' ', d.Cognome), 'Non assegnato') AS Docente,
    ISNULL(a.NomeAula, 'Non assegnata') AS Aula,
    ISNULL(CONVERT(NVARCHAR(10), v.Voto), 'N/D') AS Voto,
    ISNULL(CONVERT(NVARCHAR(10), v.DataVoto, 103), 'N/D') AS [Data Voto]
FROM Studenti AS s
LEFT JOIN Classi AS cl
    ON s.ClasseId = cl.ClasseId
LEFT JOIN AnniScolastici AS asx
    ON cl.AnnoScolasticoId = asx.AnnoScolasticoId
LEFT JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
LEFT JOIN Corsi AS c
    ON i.CorsoId = c.CorsoId
LEFT JOIN Lezioni AS l
    ON c.CorsoId = l.CorsoId
LEFT JOIN Docenti AS d
    ON l.DocenteId = d.DocenteId
LEFT JOIN Aule AS a
    ON l.AulaId = a.AulaId
LEFT JOIN Voti AS v
    ON i.IscrizioneId = v.IscrizioneId  
ORDER BY s.Nome ASC;