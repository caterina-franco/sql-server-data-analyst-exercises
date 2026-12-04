/*
=============================================================================
VISTA: vw_ReportScolastico
Obiettivo: Cruscotto riepilogativo (KPI Dashboard) con metriche aggregate
           trasversali su anagrafiche, didattica, valutazioni e pagamenti.
Nota tecnica: L'unione diretta di più tabelle 1-a-molti (Lezioni, Presenze,
              Voti) genera una moltiplicazione delle righe (fan-out); pertanto
              i conteggi usano COUNT(DISTINCT), mentre in uno scenario di
              produzione le somme economiche andrebbero pre-aggregate via CTE.
=============================================================================
*/

USE ScuolaDb;
GO

CREATE OR ALTER VIEW vw_ReportScolastico
AS
    SELECT 
        -- Anni Scolastici e Strutture
        COUNT(DISTINCT a.AnnoScolasticoId) AS [Tot Anni Scolastici],
        COUNT(DISTINCT al.AulaId) AS [Tot Aule],
        MIN(al.Capacita) AS [Capienza Minima Aula],
        MAX(al.Capacita) AS [Capienza Massima Aula],
        COUNT(DISTINCT cl.ClasseId) AS [Tot Classi],
        
        -- Corsi (Durata, Crediti, Costi)
        COUNT(DISTINCT c.CorsoId) AS [Tot Corsi],
        SUM(DISTINCT c.DurataOre) AS [Tot Ore Distinte],
        CONVERT(DECIMAL(10,2), AVG(CAST(c.DurataOre AS DECIMAL(10,2)))) AS [Media Ore],
        MIN(c.DurataOre) AS [Minimo Ore],
        MAX(c.DurataOre) AS [Massimo Ore],
        
        SUM(c.Crediti) AS [Tot Crediti],
        CONVERT(DECIMAL(10,2), AVG(CAST(c.Crediti AS DECIMAL(10,2)))) AS [Media Crediti],
        MIN(c.Crediti) AS [Credito Minimo],
        MAX(c.Crediti) AS [Credito Massimo],

        SUM(c.Costo) AS [Tot Costi],
        CONVERT(DECIMAL(10,2), AVG(c.Costo)) AS [Costo Medio],
        MIN(c.Costo) AS [Costo Minimo],
        MAX(c.Costo) AS [Costo Massimo],

        -- Corpo Docente e Didattica
        COUNT(DISTINCT d.DocenteId) AS [Tot Docenti],
        COUNT(DISTINCT dc.DocenteCorsoId) AS [Tot Assegnazioni Docenti],
        COUNT(DISTINCT l.LezioneId) AS [Tot Lezioni],
        
        -- Pagamenti
        COUNT(DISTINCT paga.PagamentoId) AS [Tot Pagamenti],
        SUM(paga.Importo) AS [Tot Importi],
        MIN(paga.Importo) AS [Importo Minimo],
        MAX(paga.Importo) AS [Importo Massimo],
        
        -- Studenti, Presenze e Valutazioni
        COUNT(DISTINCT p.PresenzaId) AS [Tot Presenze],
        COUNT(DISTINCT s.StudenteId) AS [Tot Studenti],
        COUNT(DISTINCT v.VotoId) AS [Tot Voti],
        CONVERT(DECIMAL(10,2), AVG(v.Voto)) AS [Voto Medio],
        MIN(v.Voto) AS [Voto Minimo],
        MAX(v.Voto) AS [Voto Massimo]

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
    INNER JOIN Presenze AS p
        ON p.StudenteId = s.StudenteId
    INNER JOIN Lezioni AS l
        ON l.CorsoId = c.CorsoId
    INNER JOIN Aule AS al
        ON al.AulaId = l.AulaId
    INNER JOIN Docenti AS d
        ON d.DocenteId = l.DocenteId
    INNER JOIN DocentiCorsi AS dc
        ON dc.DocenteId = d.DocenteId
    INNER JOIN Voti AS v
        ON v.IscrizioneId = i.IscrizioneId;
GO