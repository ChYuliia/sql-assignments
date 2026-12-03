# Final Project: IT Project Management & QA Database (`pm_db`)

This project encompasses the expanded design, implementation, automation, security hardening, and analytical querying of a centralized IT project management and quality assurance relational database (`pm_db`), completed as the **Final Project** for the **CIS 2268 / SQL Programming** curriculum at **Sinclair Community College**.

Building upon the 5-table midterm foundation, this final system expands the schema to 7 normalized InnoDB tables—integrating quality assurance evaluations (`qa_reviews`) and automated change auditing (`task_audit_logs`) alongside project budgets, employee hours, and labor cost analytics.

## Database Overview

- **RDBMS / Tool:** MySQL 8.0 / MySQL Workbench
- **Storage Engine:** InnoDB (ACID transactions, foreign keys, row-level locking)
- **Sample Schema:** `pm_db`
- **Core Tables (7):**
  - `departments` — Organizational units, locations, and budget allocations
  - `employees` — Staff directory, hourly rates (`>= $15.00`), department links, and manager hierarchy
  - `projects` — Client engagements, budgets, timelines, and project leads
  - `tasks` — Work items, priorities, estimated hours, and completion percentages (`0–100%`)
  - `time_logs` — Daily billable and non-billable work hour records
  - `qa_reviews` — Quality assurance statuses (`Pending`, `Passed`, `Needs Fix`), scores, and reviewer notes
  - `task_audit_logs` — Automated audit trail capturing field-level task changes and user metadata

---

The updated 7-table entity-relationship diagram is located at `docs/pm_db_erd.png`.

![ERD](docs/pm_db_erd.png)

---

## Repository Structure

```text
Assignment_14_Final_Project/
├── docs/
│   ├── Final_Project_Report.pdf                       # Comprehensive submission report with DBDL, queries, security plan, and screenshots
│   ├── Project_Management_QA_Database_pm_db.pdf       # Executive presentation slides (8-slide walkthrough)
│   └── pm_db_erd.png                                  # Updated 7-table relational schema ERD diagram
├── scripts/
│   ├── 01_create_pm_db.sql                            # Core 5-table DDL creation, CHECK constraints, and foreign keys
│   ├── 02_insert_pm_db.sql                            # Initial sample data load and baseline DML operations
│   ├── 03_expand_pm_db_7_tables.sql                   # Schema expansion (qa_reviews, task_audit_logs) and 15+ record scaling
│   └── 04_final_queries_and_security.sql              # Joins, subqueries, CTEs, views, indexes, procedures, triggers, SAVEPOINT, and RBAC
└── README.md

```
---

## Technical Scope & Key Features

- **Data Definition Language (DDL) & Engine:** Expansion from 5 to 7 normalized InnoDB tables (`departments`, `employees`, `projects`, `tasks`, `time_logs`, `qa_reviews`, `task_audit_logs`) with auto-increment primary keys, `UNIQUE` constraints, `NOT NULL` rules, default initializations (`CURRENT_DATE`, `CURRENT_TIMESTAMP`, status flags), and ANSI `CHECK` constraints (hourly rate `>= $15.00`, completion `0–100%`, valid QA scores and date ranges).
- **Referential Integrity & Concurrency:** Foreign key configurations utilizing cascading rules (`ON DELETE CASCADE` and `ON DELETE SET NULL`), row-level locking, ACID transactions, and targeted isolation levels (`REPEATABLE READ` for reporting, `SERIALIZABLE` for QA approvals).
- **Advanced Querying, Subqueries & CTEs:** 4-table `JOIN` for end-to-end project/QA visibility, date calculations, subqueries (`IN`, `NOT IN`, `WHERE`/`ORDER BY`, `AVG`/`COALESCE` imputation for missing QA scores, and DDL `CREATE TABLE ... AS SELECT`), and Common Table Expressions (`WITH labor_stats`) for logged hours, actual labor cost, and remaining budget.
- **Views & Indexing:** Updatable, complex, and top-N views (`v_active_staff`, `v_pending_qa` with `WITH CHECK OPTION`, `v_dept_workload`, `v_top10_tasks`), plus non-unique composite and single-column B-Tree indexes (`idx_tasks_priority_pct`, `idx_qa_review_status`) verified via `information_schema.STATISTICS`.
- **Stored Programs, Triggers & Transaction Control (TCL):** Stored procedures with `IF`, `CASE`, `SQLWARNING` handling, and atomic transactions (`sp_approve_qa`); `DETERMINISTIC` stored function (`fn_task_cost`, resolving MySQL Error 1418 under binary logging); `BEFORE`/`AFTER UPDATE` triggers (`trg_task_before_upd`, `trg_task_after_upd`) for auto-lowering priority at 100% completion and audit logging; and `SAVEPOINT`/`ROLLBACK TO SAVEPOINT` recovery for duplicate time logs.
- **Database Security (RBAC):** Four-level role-based access plan (`role_dba`, `role_pm`, `role_engineer`, `role_auditor`) enforcing least privilege and protecting compensation data, alongside a restricted application account (`pm_app_user` limited to `SELECT`, `INSERT`, and `UPDATE` on `pm_db`).

---

## Tasks Summary

- **Task 1: Schema & ERD Architecture**  
  Provides the updated Database Definition Language (DBDL) and normalized 7-table Entity-Relationship Diagram (ERD) expanding `pm_db` with `qa_reviews` and `task_audit_logs`.

- **Task 2–3: Tables, Scaling & Storage Engine**  
  Establishes 7 linked InnoDB tables with `DATE` columns, intentional `NULL` values in `quality_score`, and 15+ records in `tasks` and `time_logs`, leveraging InnoDB for foreign keys, row-level locking, and ACID transactions.

- **Task 4–5: Multi-Table Joins & Date Analytics**  
  Executes a 4-table `JOIN` (`projects`, `tasks`, `employees`, `qa_reviews`) for end-to-end operational visibility and date calculations tracking task duration and QA turnaround.

- **Task 6: Subqueries & Common Table Expressions (CTE)**  
  Implements scalar subqueries (`AVG` / `COALESCE` for missing QA scores), `WHERE` / `ORDER BY` filtering, `IN` and `NOT IN` cross-table filters, DDL table creation (`CREATE TABLE ... AS SELECT`), and a `WITH` CTE (`labor_stats`) for actual labor costs and remaining project budgets.

- **Task 7: Views**  
  Creates and tests a simple view (`v_active_staff`), a `WITH CHECK OPTION` view (`v_pending_qa`), a complex aggregated view (`v_dept_workload`), an `UPDATE` through a simple view, and a Top-10 view (`v_top10_tasks`).

- **Task 8–9: Indexes**  
  Creates non-unique composite and single-column B-Tree indexes (`idx_tasks_priority_pct`, `idx_qa_review_status`), queries `information_schema.STATISTICS` to list all schema indexes, and documents indexing trade-offs.

- **Task 10: Stored Procedures & Functions**  
  Builds and executes stored procedures covering data retrieval (`sp_project_tasks`), `CASE` logic (`sp_qa_tier`), `IF` logic (`sp_task_status`), `SQLWARNING` handling (`sp_safe_comment`), atomic transactions (`sp_approve_qa`), and a `DETERMINISTIC` stored function (`fn_task_cost`).

- **Task 11–12: Triggers & Transaction Undo (`SAVEPOINT`)**  
  Implements `BEFORE UPDATE` (`trg_task_before_upd`) to auto-lower priority at 100% completion, `AFTER UPDATE` (`trg_task_after_upd`) to log changes into `task_audit_logs`, and `SAVEPOINT` / `ROLLBACK TO SAVEPOINT` to revert duplicate time logs cleanly.

- **Task 13–14: Database Security (RBAC & Privileges)**  
  Defines a 4-level role-based security plan (`role_dba`, `role_pm`, `role_engineer`, `role_auditor`) and creates a restricted test user (`pm_app_user`) granted `SELECT`, `INSERT`, and `UPDATE` strictly on `pm_db`.

- **Task 15: Error Code Diagnostics**  
  Explains and resolves MySQL error codes `1288`, `1395`, `1451`, `1146`, and project-encountered `Error 1418` (resolved safely via `DETERMINISTIC` under binary logging).

- **Task 16–20: Administration, Isolation & Server Diagnostics**  
  Documents Schema Inspector metrics, transaction isolation levels (`REPEATABLE READ` for reporting, `SERIALIZABLE` for QA approvals), MySQL log types and access, Users & Privileges / Status & System Variables screenshots, and global vs. local variable usage.

- **Task 21: Submission & Documentation**  
  Compiles the project description, 7-table ERD, numbered screenshot report, commented SQL execution scripts, and presentation deck.
  
---

## How to Run

### Using MySQL Workbench (GUI)

1. Open **MySQL Workbench** and establish a connection to your local MySQL 8.0 server.
2. Open and execute `scripts/01_create_pm_db.sql` to create the `pm_db` database, define the core 5 tables, set defaults and `CHECK` constraints, and apply foreign keys via `ALTER TABLE`.
3. Open and execute `scripts/02_insert_pm_db.sql` to populate initial test records, run the archival table workflow, and execute baseline `UPDATE` statements.
4. Open and execute `scripts/03_expand_pm_db_7_tables.sql` to add `qa_reviews` and `task_audit_logs` (expanding the schema to 7 InnoDB tables) and scale `tasks` and `time_logs` to 15+ records.
5. Open and execute `scripts/04_final_queries_and_security.sql` to run the 4-table `JOIN`, subqueries, CTE (`labor_stats`), views, B-Tree indexes, stored procedures and `DETERMINISTIC` function, `BEFORE`/`AFTER UPDATE` triggers, `SAVEPOINT`/`ROLLBACK` demo, and `pm_app_user` privilege setup.
6. Verify your live results against the compiled project report, execution screenshots, and presentation slides available in the `docs/` folder.
