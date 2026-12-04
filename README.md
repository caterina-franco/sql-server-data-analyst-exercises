# SQL Server (T-SQL) Exercises – Data Analyst Training

A structured collection of SQL scripts developed during my **Data Analyst** training program, focusing on querying, data cleaning, aggregation, and relational data modeling on **Microsoft SQL Server (T-SQL)**.

> **Note:** Database schemas (`ScuolaDb`, `Azienda_Db`), table/column names, and inline comments within the `.sql` scripts are written in **Italian** as part of the coursework.

## Repository Structure

* **`01-Basi-SQL/` (SQL Fundamentals)**
  * `01_creazione_database.sql` & `02_insert.sql`: Relational schema and initial data seeding for the reference database `ScuolaDb` *(provided by the instructor)*.
  * `03_select.sql`: Column selection, aliases, sorting (`ORDER BY`), row limiting (`TOP`), and `NULL` handling.
  * `04_operatori.sql`: Comparison, logical, assignment, and special operators (`BETWEEN`, `IN`, `LIKE`, `EXISTS`).
  * `05_ripasso_ddl_dml.sql`: From-scratch creation of a corporate database (`Azienda_Db`), integrity constraints (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`), `ALTER TABLE`, and deduplication (`DISTINCT`).

* **`02-Query-Intermedie/` (Intermediate Queries)**
  * `01_crud.sql`: Data manipulation operations (`INSERT`, conditional `UPDATE`, `DELETE`).
  * `02_join.sql` & `03_esercizi_join.sql`: Multi-table relationships (`INNER JOIN`, `LEFT JOIN`) and data formatting for reporting (`ISNULL`, `FORMAT`).
  * `04_funzioni_e_condizioni.sql`: Scalar string and date functions (`SUBSTRING`, `DATEDIFF`, `COALESCE`), conditional logic (`CASE WHEN`), and control flow (`IF...ELSE`).
  * `05_aggregazioni_e_report.sql`: Aggregated KPIs and metrics (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`).
  * `06_cte_e_subquery.sql`: Modular queries using Common Table Expressions (`WITH`) and scalar subqueries.

* **`03-Viste/` (SQL Views)**
  * Reusable virtual tables (`CREATE OR ALTER VIEW`) for denormalized reporting datasets, sensitive data masking (Tax ID / *Codice Fiscale*), database auditing (`UNION ALL`), and KPI dashboards.

* **`04-Stored-Procedures/` (Stored Procedures)**
  * Parameterized stored procedures (`CREATE OR ALTER PROCEDURE`) featuring `OUTPUT` parameters (`@@ROWCOUNT`) and input validation with custom error handling (`RAISERROR`).

## Tech Stack
* **DBMS:** Microsoft SQL Server (T-SQL)
* **Tools:** SQL Server Management Studio (SSMS) / Visual Studio Code
