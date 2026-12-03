--------------------------------------------------------------------------------------
-- Name       : Expand Database Schema and Sample Data (Project Management)
-- Author     : Yuliia Chernysheva
-- Course     : CIS 2268 SQL Programming
--------------------------------------------------------------------------------------
USE pm_db;

-- ============================================================================
-- 1. ADDING 2 NEW TABLES (TOTAL OF 7 RELATED TABLES)
-- ============================================================================

DROP TABLE IF EXISTS qa_reviews;
DROP TABLE IF EXISTS task_audit_logs;

-- Table 6: Quality control and task performance evaluation 
CREATE TABLE qa_reviews (
    review_id      INT 			PRIMARY KEY AUTO_INCREMENT,
    task_id        INT 			NOT NULL,
    reviewer_id    INT,
    qa_status      VARCHAR(20) 	NOT NULL 	DEFAULT 'Pending',
    quality_score  DECIMAL(5,2) NULL, 	
    review_date    DATE 		NOT NULL 	DEFAULT (CURRENT_DATE),
    comments       VARCHAR(255),
    CONSTRAINT qa_reviews_fk_tasks FOREIGN KEY (task_id) REFERENCES tasks(task_id) ON DELETE CASCADE,
    CONSTRAINT qa_reviews_fk_employees FOREIGN KEY (reviewer_id) REFERENCES employees(employee_id) ON DELETE SET NULL,
    CONSTRAINT qa_review_chk_status CHECK (qa_status IN ('Pending', 'Passed', 'Needs Fix')),
    CONSTRAINT qa_review_chk_score CHECK (quality_score IS NULL OR (quality_score BETWEEN 0 AND 100))
);

-- Table 7: Task Change Audit Log
CREATE TABLE task_audit_logs (
    audit_id       INT 			PRIMARY KEY 	AUTO_INCREMENT,
    task_id        INT 			NOT NULL,
    changed_field  VARCHAR(50) 	NOT NULL,
    old_value      VARCHAR(50),
    new_value      VARCHAR(50),
    changed_by     VARCHAR(100) NOT NULL,
    changed_at     TIMESTAMP 	NOT NULL		DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_audit_logs_fk_tasks FOREIGN KEY (task_id) REFERENCES tasks(task_id) ON DELETE CASCADE
);

-- ============================================================================
-- 2. INCREASING THE NUMBER OF RECORDS IN TASKS AND TIME_LOGS TO 15+ (Step 2)
-- ============================================================================

-- Adding 4 new tasks to the tasks table (was 12 -> will become 16)
INSERT INTO tasks (project_id, assigned_to, task_title, priority, estimated_hours, completion_pct, created_at) VALUES
	(3, 7, 'Cloud Migration Post-Cutover QA', 'High', 25.00, 100, '2026-01-21'),
	(4, 8, 'ETL Schema Drift Validation', 'Critical', 30.00, 50, '2026-04-01'),
	(6, 6, 'Stripe Webhook Payment Integration', 'High', 45.00, 20, '2026-05-10'),
	(10, 5, 'IoT Sensor Telemetry Ingestion', 'Medium', 60.00, 10, '2026-06-15');

-- Adding 4 new records to time_logs (was 12 -> will become 16)
INSERT INTO time_logs (task_id, employee_id, hours_spent, log_date, work_description, is_billable) VALUES
	(13, 7, 6.50, '2026-01-22', 'Verified S3 data integrity post-migration', 1),
	(14, 8, 5.00, '2026-04-03', 'Checked null constraints on retail staging tables', 1),
	(15, 6, 4.00, '2026-05-12', 'Tested sandbox payment callbacks', 1),
	(16, 5, 7.50, '2026-06-18', 'Configured Kafka topic for warehouse sensors', 1);
    
-- Populating the qa_reviews table (10 records, including a NULL value in quality_score)
INSERT INTO qa_reviews (task_id, reviewer_id, qa_status, quality_score, review_date, comments) VALUES
	(1, 3, 'Passed', 98.50, '2026-01-18', '3NF schema and constraints verified'),
	(2, 7, 'Passed', 94.00, '2026-02-10', 'REST endpoints passed load testing'),
	(3, 3, 'Needs Fix', 76.50, '2026-02-12', 'Two edge cases failed in Jest suite'),
	(4, 8, 'Passed', 91.00, '2026-02-25', 'Responsive breakpoints approved'),
	(5, 3, 'Pending', NULL, '2026-03-05', 'Awaiting OAuth token refresh audit'),
	(6, 7, 'Passed', 99.00, '2026-01-19', 'Zero data loss confirmed on 5TB transfer'),
	(7, 8, 'Pending', NULL, '2026-04-10', 'Model precision validation in progress'),
	(8, 3, 'Needs Fix', 72.00, '2026-04-12', 'Found 1.5% duplicate rows in staging'),
	(12, 3, 'Passed', 95.50, '2025-11-15', 'OWASP Top 10 vulnerabilities cleared'),
	(13, 7, 'Pending', NULL, '2026-01-25', 'Final sign-off pending');
    
