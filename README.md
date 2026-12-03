# SQL Programming Coursework (Sinclair Community College)

This repository contains SQL coursework, assignments, and database exercises completed as part of the **CIS / SQL Programming** curriculum at **Sinclair Community College**, based on *Murach's MySQL*.

The projects cover practical relational database concepts ranging from single-table data filtering and scalar transformation to complex multi-table joins, DML data modifications, summary queries, aggregate window functions, and database modeling.

---

## Technical Stack & Environment

* **RDBMS:** MySQL 8.0
* **IDE / Client:** MySQL Workbench
* **Textbook Reference:** *Murach's MySQL* (by Joel Murach)
* **Dialect:** ANSI / MySQL SQL

---

## Repository Structure

```text
sql_assignments/
│
├── Assignment_02_Retrieve_Data_From_a_Single_Table/
│   ├── docs/
│   │   ├── Retrieving_Data_Worksheet.pdf
│   │   └── Indeed_database.xlsx
│   ├── scripts/
│   │   ├── 01_IMDB_script.sql
│   │   └── 02_Worksheet_Retrieving_Data.sql
│   └── README.md
│
├── Assignment_03_Retrieve_Data_From_2_or_More_Tables/
│   ├── docs/
│   │   ├── Oracle Tutorial ERD.png
│   │   └── RetrievingData2_Worksheet.pdf
│   ├── scripts/
│   │   ├── 01_create_Oracle_Tutorial_database.sql
│   │   ├── 02_populate_Oracle_Tutorial_tables.sql
│   │   └── 03_Worksheet_Retrieving_Data2.sql
│   └── README.md
│
├── Assignment_04_DML_and_Summary_Queries/
│   ├── docs/
│   │   ├── DML_Statements_Worksheet.pdf
│   │   └── Oracle Tutorial ERD.png
│   ├── scripts/
│   │   ├── 01_create_Sinclair_db.sql
│   │   └── 02_Worksheet_DML_Statements.sql
│   └── README.md
│
├── Assignment_06_Functions_and_Window_Functions/
│   ├── docs/
│   │   └── Functions_Worksheet.pdf
│   │   └── Oracle Tutorial ERD.png
│   ├── scripts/
│   │   └── 01_Worksheet_Functions.sql
│   └── README.md
│
├── Assignment_07_DDL_Statements/          
│   ├── docs/
│   │   ├── DDL_Statements_Worksheet.pdf  
│   │   └── food_tracking_erd.png          
│   ├── scripts/
│   │   ├── 01_create_and_load_food_tracking_db.sql  
│   │   └── 02_worksheet_queries.sql                 
│   └── README.md
│
├── Assignment_08_Midterm_Project/
│   ├── docs/
│   │   ├── Midterm_Project_Report.pdf
│   │   └── pm_db_erd.png
│   ├── scripts/
│   │   ├── 01_create_pm_db.sql
│   │   ├── 02_insert_pm_db.sql
│   │   └── 03_queries_pm_db.sql
│   └── README.md
|
├── Assignment_09_Subqueries/
│   ├── docs/
│   │   ├── Subqueries_Worksheet.pdf
│   │   └── Oracle Tutorial ERD.png
│   ├── scripts/
│   │   └── 01_Worksheet_Subqueries.sql
│   └── README.md
|
├── Assignment_10_Views_and_Transactions/
│   ├── docs/
│   │   ├── Views_Worksheet.pdf
│   │   └── Oracle Tutorial ERD.png
│   ├── scripts/
│   │   └── 01_Worksheet_Views.sql
│   └── README.md
|
├── Assignment_11_Stored_Programs/
│   ├── docs/
│   │   ├── Stored_Programs_Worksheet.pdf
│   │   └── Oracle Tutorial ERD.png
│   ├── scripts/
│   │   └── 01_worksheet_wtored_programs.sql
│   └── README.md
|
├── Assignment_12_Transactions/
│   ├── docs/
│   │   └── Transactions_Wprksheet.pdf
│   ├── scripts/
│   │   ├── 01_imdb_seed.sql
│   │   ├── 02_imdb_add_pk.sql
│   │   ├── 03_imdb_normalize_tables.sql
│   │   └── 04_worksheet_transactions.sql
│   └── README.md
│
├── Assignment_13_Triggers_and_Events/
│   ├── docs/
│   │   └── Triggers_and_Events_Worksheet.pdf
│   ├── scripts/
│   │   └── 01_worksheet_triggers_events.sql
│   └── README.md
│
├── Assignment_14_Final_Project/
│   ├── docs/
│   │   ├── Final_Project_Report.pdf
│   │   ├── Project_Management_QA_Database_pm_db.pdf
│   │   └── pm_db_erd.png
│   ├── scripts/
│   │   ├── 01_create_pm_db.sql
│   │   ├── 02_insert_pm_db.sql
│   │   ├── 03_expand_pm_db_7_tables.sql
│   │   └── 04_final_queries_and_security.sql
│   └── README.md
│
└── README.md
 
```
---

## Coursework & Modules

* **Assignment 02: Retrieve Data from a Single Table (Murach Ch. 3)**
  * **Schema:** `imdb` (`mytable`)
  * **Key Concepts:** Column expressions, arithmetic operations, `WHERE`, `IN`, `BETWEEN`, `REGEXP`, scalar functions (`ROUND`, `LEFT`, `CONCAT`), `IS NULL`, `ORDER BY`.
  * **Status:** Completed

* **Assignment 03: Retrieve Data from Two or More Tables (Murach Ch. 4)**
  * **Schema:** Oracle Tutorial (`OT`)
  * **Key Concepts:** `INNER JOIN`, `LEFT JOIN`, anti-joins (`WHERE ... IS NULL`), multi-table traversal, table aliasing, `USING` vs `ON`, `DISTINCT`, foreign key integrity.
  * **Status:** Completed

* **Assignment 04: DML Statements and Summary Queries (Murach Ch. 5 & 6)**
  * **Schema:** `Sinclair_db` & Oracle Tutorial (`OT`)
  * **Key Concepts:** DML operations (`INSERT`, `UPDATE`, `DELETE`, safe updates configuration), summary queries, aggregate functions (`SUM`, `AVG`, `MAX`, `MIN`, `COUNT`), `GROUP BY`, `HAVING` vs `WHERE`, aggregate window functions (`OVER`, `PARTITION BY`), frames (`ROWS`/`RANGE`), and named windows.
  * **Status:** Completed

* **Assignment 06: Functions, Conditional Expressions, and Window Functions (Murach Ch. 9)**
  * **Schema:** Oracle Tutorial (`OT`), `employees`, `customers`, `products`, `orders`
  * **Key Concepts:** String functions (`CONCAT`, `LEFT`, `LOCATE`), numeric formatting and rounding (`FORMAT`, `ROUND`), date/time functions (`DAYNAME`, `YEAR`), control flow logic (`IF`, `CASE`), and ranking window functions (`RANK`, `DENSE_RANK` with `OVER`).
  * **Status:** Completed
    
* **Assignment 07: DDL Statements, Constraints, and Table Modifications (Murach Ch. 10 & 11)**
  * **Schema:** `food_tracking_db`
  * **Key Concepts:** Database and table creation (`CREATE DATABASE`, `CREATE TABLE`), constraints (`PRIMARY KEY`, `UNIQUE`, `NOT NULL`, `CHECK`, `FOREIGN KEY`), table modifications (`ALTER TABLE`), enumerated types concept, and multi-table `JOIN` queries.
  * **Status:** Completed
 
* **Midterm Project: Project Management Database**
  * **Schema:** `pm_db` (Departments, Employees, Projects, Tasks, Time Logs)
  * **Key Concepts:** Comprehensive relational database design, DDL/DML/TCL statements, cascading referential integrity (`ON DELETE CASCADE` / `SET NULL`), advanced `CHECK` constraints and defaults, table archiving (`CREATE TABLE ... SELECT`), summary aggregations (`GROUP BY` / `HAVING`), complex multi-table joins, set operations (`UNION`), scalar/string/date functions, `CASE` conditional expressions, and `IFNULL` handling.
  * **Status:** Completed

* **Assignment 09: Subqueries and Common Table Expressions (Murach Ch. 7)**
  * **Schema:** Oracle Tutorial (`OT`) (`order_items`, `products`, `warehouses`, `locations`, `countries`, `customers`)
  * **Key Concepts:** Subqueries in `WHERE` clauses, scalar subqueries with aggregate functions (`AVG`), multi-table subquery filtering (`IN`), Common Table Expressions (`WITH` syntax), multi-CTE pipelines, and aggregated order amount calculations.
  * **Status:** Completed
 
* **Assignment 10: Views and Transaction Control (Murach Ch. 12 & 13)**
  * **Schema:** Oracle Tutorial (`OT`) (`employees`, `order_items`, `warehouses`, `locations`, `countries`, `products`, `inventories`, `regions`)
  * **Key Concepts:** Database view creation (`CREATE OR REPLACE VIEW`), filtering and sorting in views, multi-table joins in views, updatable views vs. read-only views, derived/calculated column update constraints (Error 1348), view data integrity via `WITH CHECK OPTION` (Error 1369), and transaction processing behavior (`SET autocommit = 0`, `ROLLBACK` limitations, and DDL-triggered implicit commits).
  * **Status:** Completed

* **Assignment 11: Stored Programs and Procedural Logic (Murach Ch. 13)**
  * **Schema:** Oracle Tutorial (`OT`) (`products`)
  * **Key Concepts:** Delimiter management (`DELIMITER //`), stored procedure creation (`CREATE PROCEDURE`) and removal (`DROP PROCEDURE IF EXISTS`), input parameters (`IN`), local variable declarations (`DECLARE`) with numeric precision (`DECIMAL(9,4)`), assigning query output to variables (`SELECT ... INTO`), string concatenation (`CONCAT`), and procedural control flow (`IF ... ELSE`).
  * **Status:** Completed

* **Assignment 12: Transactions, Locking, and Stored Procedures (Murach Ch. 14 & 15)**
  - **Schema:** Oracle Tutorial (`OT`) (`locations`, `countries`) & `imdb` (`movies`, `actor`, `director`)
  - **Key Concepts:** Atomic transactions (`START TRANSACTION`, `COMMIT`, `ROLLBACK`), autocommit control (`SET autocommit = 0`), exception handling (`DECLARE EXIT/CONTINUE HANDLER FOR SQLEXCEPTION`), table normalization (`CREATE TABLE ... AS SELECT`, `UNION ALL`), `CHECK` constraints (`BETWEEN`), and parameterized stored procedures (`IN` parameters).
  - **Status:** Completed

* **Assignment 13: Triggers and Events (Murach Ch. 16)**
  - **Schema:** Oracle Tutorial (`OT`) (`locations`, `inventories`, `employees`, `old_job_titles`)
  - **Key Concepts:** Transaction control inside stored procedures (`SET autocommit = 0`, `START TRANSACTION`, `COMMIT`/`ROLLBACK` with `SQLEXCEPTION` handler), row-level `BEFORE UPDATE` and `AFTER UPDATE` triggers (`FOR EACH ROW`), `OLD` vs. `NEW` row references, null-safe change detection (`<=>`), conditional inventory threshold flagging, and automated audit logging tables (`CREATE TABLE ... AS SELECT ... WHERE 1 = 0`).
  - **Status:** Completed
 
* **Assignment 14: Final Project — IT Project Management & QA Database**
  - **Schema:** `pm_db` (7 InnoDB tables: `departments`, `employees`, `projects`, `tasks`, `time_logs`, `qa_reviews`, `task_audit_logs`)
  - **Key Concepts:** End-to-end relational database design expanding the midterm schema to 7 normalized tables, referential integrity (`ON DELETE CASCADE` / `SET NULL`), `CHECK` constraints, 4-table `JOIN`, date calculations, subqueries (`IN`, `NOT IN`, `AVG`/`COALESCE`, DDL `CREATE TABLE ... AS SELECT`), CTE (`WITH`), updatable and complex views (`WITH CHECK OPTION`), B-Tree indexes, stored procedures (`IF`, `CASE`, `SQLWARNING`, `SQLEXCEPTION` transactions), `DETERMINISTIC` stored functions (Error 1418 resolution), `BEFORE`/`AFTER UPDATE` triggers for priority auto-lowering and audit logging, `SAVEPOINT`/`ROLLBACK` transaction control, 4-level RBAC security plan (`DBA`, `Manager`, `Engineer`, `Auditor`), least-privilege user (`pm_app_user`), and `REPEATABLE READ` / `SERIALIZABLE` isolation levels.
  - **Status:** Completed
---

# Execution Guide

Each assignment directory in this repository is completely self-contained with its own schema initialization scripts, sample data loads, and documented query solutions. Follow the steps below to set up and run any module locally in **MySQL Workbench**.

---

## Step-by-Step Instructions

### 1. Select an Assignment Directory
Navigate into the desired module directory (e.g.,  
`Assignment_02_Retrieve_Data_From_a_Single_Table/`,  
`Assignment_03_Retrieve_Data_From_2_or_More_Tables/`,   
`Assignment_04_DML_and_Summary_Queries/`,  
`Assignment_06_Functions_and_Window_Functions/`,   
`Assignment_07_DDL_Statements`,  
`Assignment_08_Midterm_Project/`,   
`Assignment_09_Subqueries/`,   
`Assignment_10_Views_and_Transactions/`,   
`Assignment_11_Stored_Programs/`,    
`Assignment_12_Transactions_and_Stored_Procedures/`,   
`Assignment_13_Triggers_and_Events/`, or
`Assignment_14_Final_Project/`).

### 2. Initialize & Populate the Database
Open **MySQL Workbench** and execute the setup scripts located in the `scripts/` subfolder in numerical order:
* **Run the Schema/DDL script** (e.g., `01_...sql`) first to define the database schema, create tables, and establish primary/foreign key constraints.
* **Run subsequent data load or setup scripts** (e.g., `02_...sql` / `03_...sql`) if required by the specific module to populate sample records.

### 3. Run Query Solutions
Open and execute the worksheet solution script (e.g., `02_Worksheet_Retrieving_Data.sql`, `03_Worksheet_Retrieving_Data2.sql`, or `02_Worksheet_DML_Statements.sql`) to reproduce all task outputs, updates, and result grids.

### 4. Verify Results
Compare your live execution output sets against the compiled reports, worksheets, and execution screenshots available in the `docs/` folder of each module.

---

## Pro-Tips for MySQL Workbench
* Make sure your active connection is connected to your local MySQL server instance.
* Always check that the correct database is selected or set as default using the `USE database_name;` command before running queries.
* For modules involving `UPDATE` or `DELETE` statements (such as Assignment 04), ensure safe updates configuration (`SET sql_safe_updates = 0; / SET sql_safe_updates = 1;`) is managed properly around your transaction blocks.
* **Implicit Commits with DDL:** In MySQL, Data Definition Language statements (`CREATE VIEW`, `ALTER VIEW`, `DROP VIEW`) trigger an implicit `COMMIT`. Even when `SET autocommit = 0;` is configured, running DDL commands permanently commits prior uncommitted DML transactions, bypassing `ROLLBACK`.
* **Statement Delimiters in Stored Programs:** When defining procedures, functions, or triggers in MySQL Workbench, always reassign the command delimiter (e.g., `DELIMITER //`) so semicolons inside the `BEGIN ... END` body do not prematurely terminate procedure creation.
* **Trigger Row Context (`OLD` vs. `NEW`):** In `BEFORE UPDATE` triggers, you can modify incoming column values directly via `SET NEW.column_name = ...`, whereas `AFTER UPDATE` triggers are read-only for the base table and are best suited for writing audit trails to separate history tables.
