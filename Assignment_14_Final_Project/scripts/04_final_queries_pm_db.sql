--------------------------------------------------------------------------------------
-- Name       : Final Queries, Stored Programs, Triggers, and Security (Project Management)
-- Author     : Yuliia Chernysheva
-- Course     : CIS 2268 SQL Programming
--------------------------------------------------------------------------------------
USE pm_db;

SELECT COUNT(*) FROM tasks;

SELECT COUNT(*) FROM time_logs;

-- ============================================================================
-- ITEM 3: DATABASE ENGINE 
-- ============================================================================
-- Check storage engine used across all 7 tables in pm_db
SELECT TABLE_NAME, ENGINE 
FROM information_schema.TABLES 
WHERE TABLE_SCHEMA = 'pm_db';

-- ============================================================================
-- ITEM 4: JOINS - Join 4 tables together
-- ============================================================================
-- Business Goal (Operational Visibility): Track end-to-end task progress,
-- assigned engineers, and QA review outcomes across active projects.
SELECT p.project_code, p.project_name, t.task_title,
       CONCAT(e.first_name, ' ', e.last_name) AS engineer,
       qr.qa_status, qr.quality_score
FROM projects p
JOIN tasks t USING (project_id)
JOIN employees e ON t.assigned_to = e.employee_id
JOIN qa_reviews qr USING (task_id)
ORDER BY p.project_code, t.task_id;

-- ============================================================================
-- ITEM 5: DATES 
-- ============================================================================
-- 5.1. Calculate QA turnaround time (days from task creation to QA review)
-- and total elapsed days since task creation.
SELECT t.task_id, t.task_title,  
	   t.created_at AS task_created_date,
       qr.review_date AS qa_review_date,
       DATEDIFF(qr.review_date, t.created_at) AS days_to_qa,
       DATEDIFF(CURRENT_DATE(), t.created_at) AS days_open
FROM tasks t
JOIN qa_reviews qr USING (task_id);

-- 5.2. Format QA review dates into full readable calendar format
SELECT review_id,
       task_id,
       qa_status,
       DATE_FORMAT(review_date, '%W, %M %d, %Y') AS formatted_date
FROM qa_reviews;

-- 5.3. Display global and session time zones
SELECT @@global.time_zone AS global_tz,
       @@session.time_zone AS session_tz,
       NOW() AS server_time;

-- ============================================================================
-- ITEM 6: SUBQUERIES 
-- ============================================================================
-- 6.1. Subquery with AVG and COALESCE: Impute missing (NULL) quality scores
-- using the company-wide average QA score for pending reviews.
SELECT review_id,
       task_id,
       qa_status,
       quality_score AS raw_score,
       ROUND(
           COALESCE(quality_score, (SELECT AVG(quality_score) FROM qa_reviews)),
           2
       ) AS imputed_score
FROM qa_reviews;

-- 6.2. Subquery with WHERE and ORDER BY: List all tasks for the highest-budget
-- active project.
SELECT task_id, task_title, priority, estimated_hours
FROM tasks
WHERE project_id = (
    SELECT project_id
    FROM projects
    WHERE status = 'In Progress'
    ORDER BY budget DESC
    LIMIT 1
);
 
-- 6.3. Subquery limiting data across tables: Identify tasks that failed QA
-- ('Needs Fix') and require immediate engineering rework.
SELECT task_id,
       task_title,
       priority,
       completion_pct
FROM tasks
WHERE task_id IN (
    SELECT task_id 
    FROM qa_reviews 
    WHERE qa_status = 'Needs Fix'
);

-- 6.4. Subquery with NOT IN: Identify tasks that have not yet been submitted
-- to the QA review queue.
SELECT task_id,
       task_title,
       priority,
       completion_pct
FROM tasks
WHERE task_id NOT IN (
    SELECT task_id 
    FROM qa_reviews
)
ORDER BY task_id;

-- 6.5. Subquery in DDL action: Create a summary table of high-budget projects
-- exceeding the portfolio average budget.
DROP TABLE IF EXISTS top_budget_projects;

CREATE TABLE top_budget_projects AS
SELECT project_id, project_code, project_name, client_name, budget
FROM projects
WHERE budget > (SELECT AVG(budget) FROM projects);

SELECT * FROM top_budget_projects;

-- 6.6. CTE (WITH statement): Calculate actual logged hours, total labor cost,
-- and remaining budget per project.
WITH labor_stats AS (
    SELECT t.project_id,
           SUM(tl.hours_spent) AS total_hours,
           ROUND(SUM(tl.hours_spent * e.hourly_rate), 2) AS labor_cost
    FROM tasks t
    JOIN time_logs tl USING (task_id)
    JOIN employees e USING (employee_id)
    GROUP BY t.project_id
)
SELECT p.project_code, p.project_name, p.budget,
       COALESCE(ls.total_hours, 0) AS logged_hours,
       COALESCE(ls.labor_cost, 0.00) AS actual_cost,
       ROUND(p.budget - COALESCE(ls.labor_cost, 0), 2) AS remaining_budget
FROM projects p
LEFT JOIN labor_stats ls USING (project_id)
ORDER BY remaining_budget DESC;

-- ============================================================================
-- ITEM 7: VIEWS 
-- ============================================================================
-- 7.1. Simple View: Active staff directory
CREATE OR REPLACE VIEW v_active_staff AS
SELECT employee_id, first_name, last_name, email, hourly_rate, department_id
FROM employees
WHERE is_active = 1;

SELECT * FROM v_active_staff;

-- 7.2. View with WITH CHECK OPTION: Restrict QA queue strictly to 'Pending' items
CREATE OR REPLACE VIEW v_pending_qa AS
SELECT review_id, task_id, reviewer_id, qa_status, quality_score, review_date, comments
FROM qa_reviews
WHERE qa_status = 'Pending'
WITH CHECK OPTION;

SELECT * FROM v_pending_qa;

-- 7.3. Complex View: Departmental headcount, assigned tasks, and logged hours
CREATE OR REPLACE VIEW v_dept_workload AS
SELECT d.department_name,
       COUNT(DISTINCT e.employee_id) AS staff_count,
       COUNT(DISTINCT t.task_id) AS task_count,
       ROUND(COALESCE(SUM(tl.hours_spent), 0), 2) AS logged_hours
FROM departments d
LEFT JOIN employees e USING (department_id)
LEFT JOIN tasks t ON e.employee_id = t.assigned_to
LEFT JOIN time_logs tl USING (task_id)
GROUP BY d.department_id, d.department_name;

SELECT * FROM v_dept_workload;

-- 7.4. Update a record through a simple view
UPDATE v_active_staff
SET hourly_rate = hourly_rate + 2
WHERE employee_id = 5;

SELECT * FROM v_active_staff WHERE employee_id = 5;

-- 7.5. View displaying only the top 10 records from tasks
CREATE OR REPLACE VIEW v_top10_tasks AS
SELECT task_id, project_id, task_title, priority, estimated_hours, completion_pct
FROM tasks
ORDER BY task_id
LIMIT 10;

SELECT * FROM v_top10_tasks;

-- ============================================================================
-- ITEM 8: INDEXES 
-- ============================================================================
-- 8.1. Create non-unique composite and single-column indexes for faster filtering
CREATE INDEX idx_tasks_priority_pct ON tasks(priority, completion_pct);
CREATE INDEX idx_qa_review_status ON qa_reviews(qa_status);

-- 8.2. List all indexes in pm_db
SELECT TABLE_NAME, INDEX_NAME, COLUMN_NAME,
       NON_UNIQUE, INDEX_TYPE
FROM information_schema.STATISTICS
WHERE TABLE_SCHEMA = 'pm_db'
ORDER BY TABLE_NAME, INDEX_NAME;

-- ============================================================================
-- ITEM 10: STORED PROCEDURES AND FUNCTIONS 
-- ============================================================================

-- 10.1. Stored procedure that reads task data for a specific project
DROP PROCEDURE IF EXISTS sp_project_tasks;
DELIMITER //
CREATE PROCEDURE sp_project_tasks(IN p_proj_id INT)
BEGIN
    SELECT task_id, task_title, priority, estimated_hours, completion_pct
    FROM tasks
    WHERE project_id = p_proj_id
    ORDER BY task_id;
END//
DELIMITER ;

CALL sp_project_tasks(1);

-- 10.2. Stored procedure with CASE statement to classify QA quality tiers
DROP PROCEDURE IF EXISTS sp_qa_tier;
DELIMITER //
CREATE PROCEDURE sp_qa_tier(IN p_rev_id INT)
BEGIN
    SELECT review_id, task_id, quality_score,
           CASE
               WHEN quality_score IS NULL THEN 'Not Scored'
               WHEN quality_score >= 95.00 THEN 'Gold Standard'
               WHEN quality_score >= 85.00 THEN 'Acceptable'
               ELSE 'Needs Rework'
           END AS quality_tier
    FROM qa_reviews
    WHERE review_id = p_rev_id;
END//
DELIMITER ;

CALL sp_qa_tier(1);

-- 10.3. Stored procedure with IF statement to check task readiness for QA
DROP PROCEDURE IF EXISTS sp_task_status;
DELIMITER //
CREATE PROCEDURE sp_task_status(IN p_tid INT)
BEGIN
    DECLARE v_pct INT;
    SELECT completion_pct INTO v_pct FROM tasks WHERE task_id = p_tid;
    
    IF v_pct = 100 THEN
        SELECT CONCAT('Task #', p_tid, ' is 100% COMPLETE and ready for QA.') AS status_msg;
    ELSEIF v_pct >= 50 THEN
        SELECT CONCAT('Task #', p_tid, ' is IN PROGRESS (', v_pct, '% done).') AS status_msg;
    ELSE
        SELECT CONCAT('Task #', p_tid, ' is EARLY STAGE (', v_pct, '% done).') AS status_msg;
    END IF;
END//
DELIMITER ;

CALL sp_task_status(4);

-- 10.4. Stored procedure with conditional handler for SQLWARNING
DROP PROCEDURE IF EXISTS sp_safe_comment;
DELIMITER //
CREATE PROCEDURE sp_safe_comment(IN p_rev_id INT, IN p_note VARCHAR(500))
BEGIN
    DECLARE v_warn BOOLEAN DEFAULT FALSE;
    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        SET v_warn = TRUE;
    END;

    -- Trigger a SQLWARNING (casting non-numeric text to UNSIGNED)
    SELECT CAST('warning_test' AS UNSIGNED) INTO @dummy;

    UPDATE qa_reviews
    SET comments = LEFT(p_note, 255)
    WHERE review_id = p_rev_id;

    SELECT p_rev_id AS review_id,
           v_warn AS warning_caught,
           'Comment updated, SQLWARNING successfully handled.' AS msg;
END//
DELIMITER ;

CALL sp_safe_comment(5, 'Verified audit note via stored procedure');

-- 10.5. Stored procedure with atomic transaction (COMMIT / ROLLBACK)
DROP PROCEDURE IF EXISTS sp_approve_qa;
DELIMITER //
CREATE PROCEDURE sp_approve_qa(IN p_rev_id INT, IN p_score DECIMAL(5,2))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction rolled back due to SQL error.' AS result;
    END;

    START TRANSACTION;
        UPDATE qa_reviews
        SET qa_status = 'Passed',
            quality_score = p_score,
            review_date = CURRENT_DATE()
        WHERE review_id = p_rev_id;

        UPDATE tasks
        SET completion_pct = 100
        WHERE task_id = (SELECT task_id FROM qa_reviews WHERE review_id = p_rev_id);
    COMMIT;

    SELECT 'QA approved and task marked 100% complete.' AS result;
END//
DELIMITER ;

CALL sp_approve_qa(5, 96);

-- 10.6. Stored function to calculate projected task cost
DROP FUNCTION IF EXISTS fn_task_cost;
DELIMITER //
CREATE FUNCTION fn_task_cost(p_hours DECIMAL(5,2), p_rate DECIMAL(6,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN ROUND(p_hours * p_rate, 2);
END//
DELIMITER ;

SELECT task_id,
       task_title,
       estimated_hours,
       fn_task_cost(estimated_hours, 50.00) AS est_cost_at_50
FROM tasks
LIMIT 5;

-- ============================================================================
-- ITEM 11: TRIGGERS 
-- ============================================================================

-- 11.1. UPDATE Trigger: Auto-lower priority to 'Low' when task hits 100%
DROP TRIGGER IF EXISTS trg_task_before_upd;
DELIMITER //
CREATE TRIGGER trg_task_before_upd
BEFORE UPDATE ON tasks
FOR EACH ROW
BEGIN
    IF NEW.completion_pct = 100 AND OLD.completion_pct < 100 THEN
        SET NEW.priority = 'Low';
    END IF;
END//
DELIMITER ;

UPDATE tasks SET completion_pct = 100 WHERE task_id = 3;
SELECT task_id, task_title, priority, completion_pct FROM tasks WHERE task_id = 3;

-- 11.2. Audit Trigger: Log completion_pct and priority changes into task_audit_logs
DROP TRIGGER IF EXISTS trg_task_after_upd;
DELIMITER //
CREATE TRIGGER trg_task_after_upd
AFTER UPDATE ON tasks
FOR EACH ROW
BEGIN
    IF OLD.completion_pct <> NEW.completion_pct THEN
        INSERT INTO task_audit_logs (task_id, changed_field, old_value, new_value, changed_by)
        VALUES (NEW.task_id, 'completion_pct', CAST(OLD.completion_pct AS CHAR), CAST(NEW.completion_pct AS CHAR), USER());
    END IF;
    
    IF OLD.priority <> NEW.priority THEN
        INSERT INTO task_audit_logs (task_id, changed_field, old_value, new_value, changed_by)
        VALUES (NEW.task_id, 'priority', OLD.priority, NEW.priority, USER());
    END IF;
END//
DELIMITER ;

UPDATE tasks SET completion_pct = 100 WHERE task_id = 4;
SELECT * FROM task_audit_logs;

-- ============================================================================
-- ITEM 12: UNDO - ROLLBACK USING A SAVEPOINT 
-- ============================================================================
START TRANSACTION;

-- Step 1: Insert valid time log (will be kept)
INSERT INTO time_logs (task_id, employee_id, hours_spent, log_date, work_description, is_billable)
VALUES (1, 5, 2.00, CURRENT_DATE(), 'Final documentation review', 1);

SAVEPOINT sp_valid_log;

-- Step 2: Insert erroneous duplicate log (will be rolled back)
INSERT INTO time_logs (task_id, employee_id, hours_spent, log_date, work_description, is_billable)
VALUES (1, 5, 12.00, CURRENT_DATE(), 'Erroneous duplicate log entry', 1);

-- Undo only the second insert
ROLLBACK TO SAVEPOINT sp_valid_log;

-- Commit the valid insert
COMMIT;

-- Verify only the valid log remains
SELECT * FROM time_logs WHERE task_id = 1 ORDER BY log_id DESC LIMIT 3;

-- ============================================================================
-- ITEM 14: SECURITY - USER CREATION & PRIVILEGES 
-- ============================================================================

-- 1. Create a user with the password 'password'
DROP USER IF EXISTS 'pm_app_user'@'localhost';
CREATE USER 'pm_app_user'@'localhost' IDENTIFIED BY 'password';

-- 2. Grant SELECT, INSERT, UPDATE on only one database/schema (pm_db)
GRANT SELECT, INSERT, UPDATE ON pm_db.* TO 'pm_app_user'@'localhost';
SHOW GRANTS FOR 'pm_app_user'@'localhost';

-- 3. Display the list of users
SELECT User, Host
FROM mysql.user
ORDER BY User;