/*
=============================================================================
                INTERROGAZIONE DELLE VISTE CREATE
Database di riferimento: ScuolaDb
Obiettivo: Verificare il corretto funzionamento e l'output delle viste.
=============================================================================
*/

USE ScuolaDb;
GO

-- 1. Anagrafica base e anagrafica formattata con data masking
SELECT * FROM vw_BaseStudenti;
SELECT * FROM vw_ListaStudenti;

-- 2. Dettaglio iscrizioni ai corsi
SELECT * FROM vw_ListaStudentiIscrittiCorsi;

-- 3. Audit conteggio record per tabella
SELECT * FROM vw_ReportCompleto
ORDER BY TotaleRecord DESC;

-- 4. Dashboard KPI aggregati
SELECT * FROM vw_ReportScolastico;