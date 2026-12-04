/*
=============================================================================
        ESECUZIONE E TEST DELLE STORED PROCEDURES
Database di riferimento: ScuolaDb
Obiettivo: Testare le procedure con parametri di input, output e gestione errori.
=============================================================================
*/

USE ScuolaDb;
GO

-- 1. Elenco completo studenti
EXEC sp_Elenco_Studenti;

-- 2. Ricerca per ID (passaggio parametro posizionale e nominale)
EXEC sp_CercaStudentePerId 8;
EXEC sp_CercaStudentePerId @StudenteId = 8;

-- 3. Ricerca parziale per Nome
EXEC sp_CercaStudentePerNome @Nome = 'Ma';

-- 4. Aggiornamento anagrafica con recupero righe modificate (OUTPUT)
DECLARE @Righe INT;

EXEC sp_AggiornaStudente 
    @StudenteId = 1,
    @Nome = 'Mauro',
    @Cognome = 'Di Moro',
    @RigheModificate = @Righe OUTPUT;

SELECT @Righe AS RigheModificate;

-- 5. Estrazione primi N e ultimi N studenti
EXEC sp_TopStudenti @NumeroRecord = 10; 
EXEC sp_UltimiStudenti @NumeroRecord = 8;

-- 6. Test validazione parametri (5 o 10 ammessi; 100 solleva RAISERROR)
EXEC sp_UltimiStudenti_CD @NumeroRecord = 5;
-- EXEC sp_UltimiStudenti_CD @NumeroRecord = 100;

-- 7. Estrazione dinamica primi ('P') o ultimi ('U') record
EXEC sp_VisualizzaRigheStudenti @NumeroRecord = 10, @Tipo = 'U';
EXEC sp_VisualizzaRigheStudenti @NumeroRecord = 5,  @Tipo = 'P';