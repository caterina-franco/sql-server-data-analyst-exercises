/*
=============================================================================
            FUNZIONI SCALARI, LOGICA CONDIZIONALE (CASE) E CONTROLLO DI FLUSSO
Database di riferimento: ScuolaDb
Obiettivo: Manipolare stringhe e date, gestire fallback su valori NULL
           (COALESCE), classificare dati con CASE WHEN e implementare blocchi
           condizionali IF...ELSE con EXISTS.
=============================================================================
*/

USE ScuolaDb;
GO

-- =============================================
-- 1. FUNZIONI SU STRINGHE (UPPER, LOWER, LEN, LEFT, RIGHT, SUBSTRING)
-- =============================================

-- Normalizzazione del testo e filtro sulla lunghezza del cognome
SELECT
    CONCAT(Nome, ' ', Cognome) AS [Nome Completo],
    UPPER(Cognome) AS CognomeMaiuscolo,
    LOWER(Email) AS EmailMinuscolo,
    LEN(Cognome) AS LunghezzaCognome
FROM Studenti
WHERE LEN(Cognome) <= 6;

-- Mascheramento parziale (data masking) ed estrazione di sottostringhe dal Codice Fiscale
SELECT 
    CodiceFiscale,
    LEFT(CodiceFiscale, 6) + '**********' AS CF_MascheratoInizio, 
    '**********' + RIGHT(CodiceFiscale, 1) AS CF_MascheratoFine,
    SUBSTRING(CodiceFiscale, 7, 2) AS AnnoNascitaCodice
FROM Studenti;


-- =============================================
-- 2. GESTIONE NULL E FORMATTAZIONE DATE (COALESCE, CONVERT, DATEDIFF)
-- =============================================

-- COALESCE restituisce il primo valore non NULL tra gli argomenti passati
SELECT
    ISNULL(Nome, 'Non definito') AS Nome,
    COALESCE(Email, Telefono, 'Nessun recapito disponibile') AS RecapitoPrincipale
FROM Studenti;

-- Formattazione data in stile italiano (gg.mm.aaaa - codice 104)
SELECT
    Nome,
    Cognome,
    CONVERT(NVARCHAR(10), DataNascita, 104) AS DataNascitaItaliana
FROM Studenti;

-- Calcolo della durata in minuti tra due orari tramite DATEDIFF
SELECT 
    CorsoId, 
    DataLezione, 
    OraInizio, 
    OraFine,
    DATEDIFF(MINUTE, OraInizio, OraFine) AS DurataMinuti
FROM Lezioni;


-- =============================================
-- 3. LOGICA CONDIZIONALE (CASE WHEN)
-- =============================================

-- Classificazione dei corsi in base ai crediti formativi
SELECT 
    NomeCorso,
    Crediti,
    CASE 
        WHEN Crediti < 6 THEN 'Introduttivo'
        WHEN Crediti BETWEEN 6 AND 8 THEN 'Intermedio'
        ELSE 'Avanzato'
    END AS LivelloCorso
FROM Corsi;

-- Valutazione qualitativa dei voti
SELECT 
    Voto,
    CASE 
        WHEN Voto < 6 THEN 'Insufficiente'
        WHEN Voto >= 6 AND Voto < 8 THEN 'Sufficiente'
        WHEN Voto >= 8 AND Voto < 10 THEN 'Distinto'
        ELSE 'Ottimo'
    END AS Esito
FROM Voti
ORDER BY Voto ASC;


-- =============================================
-- 4. CONTROLLO DI FLUSSO T-SQL (IF...ELSE / EXISTS)
-- =============================================

-- Verifica esistenza record nella tabella Corsi
IF EXISTS (SELECT 1 FROM Corsi)
BEGIN
    PRINT N'Verifica superata: la tabella Corsi contiene almeno un record.';
END;

-- Verifica presenza di corsi con almeno 5 crediti
IF EXISTS (
    SELECT 1
    FROM Corsi 
    WHERE Crediti >= 5
)
BEGIN 
    PRINT N'Disponibile almeno un corso con 5 o più crediti.';
END
ELSE
BEGIN
    PRINT N'Nessun corso trovato con 5 o più crediti.';
END;

-- Verifica esistenza studenti registrati
IF EXISTS (SELECT 1 FROM Studenti)
BEGIN 
    PRINT N'Studenti presenti a sistema.'; 
END
ELSE
BEGIN 
    PRINT N'Nessuno studente registrato.'; 
END;