-- ============================================================
-- RTM Coverage Analysis — Financial Reporting System
-- Author: Yash Sonawane
-- Description: Analyzes requirement coverage and test linkage
--              across the RTM for the SQL reconciliation system
-- ============================================================

-- ── Sample RTM Data ─────────────────────────────────────────
CREATE TABLE rtm (
    req_id          VARCHAR(10),
    description     VARCHAR(200),
    category        VARCHAR(30),
    priority        VARCHAR(10),
    user_story_id   VARCHAR(10),
    test_case_id    VARCHAR(15),
    test_status     VARCHAR(10),
    sprint          VARCHAR(10),
    dev_status      VARCHAR(20),
    coverage_status VARCHAR(20)
);

INSERT INTO rtm VALUES
('FR-001','Compare source vs reported using SQL joins','Data Validation','HIGH','US-001','TC-DV-001','PASS','Sprint 1','Done','Covered'),
('FR-002','Classify records as MATCHED/MISMATCH/MISSING','Data Validation','HIGH','US-002','TC-DV-002','PASS','Sprint 1','Done','Covered'),
('FR-002','Classify records as MATCHED/MISMATCH/MISSING','Data Validation','HIGH','US-002','TC-DV-003','PASS','Sprint 1','Done','Covered'),
('FR-002','Classify records as MATCHED/MISMATCH/MISSING','Data Validation','HIGH','US-002','TC-RC-003','PASS','Sprint 1','Done','Covered'),
('FR-003','Calculate variance amount per mismatch','Data Validation','HIGH','US-003','TC-RC-004','PASS','Sprint 1','Done','Covered'),
('FR-004','Classify break severity HIGH/MEDIUM/LOW','Break Analysis','HIGH','US-004','TC-RC-005','PASS','Sprint 2','Done','Covered'),
('FR-004','Classify break severity HIGH/MEDIUM/LOW','Break Analysis','HIGH','US-004','TC-EC-003','PASS','Sprint 2','Done','Covered'),
('FR-004','Classify break severity HIGH/MEDIUM/LOW','Break Analysis','HIGH','US-004','TC-EC-004','PASS','Sprint 2','Done','Covered'),
('FR-005','Generate daily reconciliation summary','Reporting','HIGH','US-005','TC-RP-001','PASS','Sprint 2','Done','Covered'),
('FR-006','Flag duplicate transaction IDs','Data Quality','MEDIUM','US-006','TC-DV-004','PASS','Sprint 2','Done','Covered'),
('FR-007','Track control checkpoint status','Controls','HIGH','US-007','TC-DV-001','PASS','Sprint 3','Done','Covered'),
('FR-008','Produce exception report for breaks','Reporting','HIGH','US-008','TC-RC-002','PASS','Sprint 3','Done','Covered'),
('FR-009','Calculate match rate per reporting cycle','Reporting','MEDIUM','US-009','TC-RP-001','PASS','Sprint 3','Done','Covered'),
('FR-010','Support filtering by region and date','Reporting','MEDIUM','US-010','TC-RP-002','PASS','Sprint 3','Done','Covered'),
('FR-011','Maintain audit trail with timestamps','Audit','HIGH','US-011','TC-DV-005','PASS','Sprint 4','Done','Covered'),
('FR-012','Expose output tables for Tableau','BI Integration','MEDIUM','US-012','TC-RP-005','PASS','Sprint 4','Done','Covered'),
('FR-013','Support UAT validation on sample data','UAT','HIGH','US-013','TC-DV-001','PASS','Sprint 4','Done','Covered');

-- ── 1. Overall Coverage Summary ──────────────────────────────
SELECT
    COUNT(DISTINCT req_id)                              AS total_requirements,
    COUNT(DISTINCT test_case_id)                        AS total_test_cases,
    COUNT(DISTINCT CASE WHEN coverage_status = 'Covered' 
        THEN req_id END)                                AS covered_requirements,
    ROUND(
        COUNT(DISTINCT CASE WHEN coverage_status = 'Covered'
            THEN req_id END) * 100.0 /
        COUNT(DISTINCT req_id), 1)                      AS coverage_rate_pct,
    COUNT(CASE WHEN test_status = 'PASS' THEN 1 END)    AS tests_passed,
    ROUND(
        COUNT(CASE WHEN test_status = 'PASS' THEN 1 END) * 100.0 /
        COUNT(test_case_id), 1)                         AS pass_rate_pct
FROM rtm;

-- ── 2. Coverage by Category ───────────────────────────────────
SELECT
    category,
    COUNT(DISTINCT req_id)                              AS total_reqs,
    COUNT(DISTINCT test_case_id)                        AS test_cases_linked,
    COUNT(DISTINCT CASE WHEN coverage_status = 'Covered'
        THEN req_id END)                                AS covered,
    ROUND(
        COUNT(DISTINCT CASE WHEN coverage_status = 'Covered'
            THEN req_id END) * 100.0 /
        COUNT(DISTINCT req_id), 0)                      AS coverage_pct
FROM rtm
GROUP BY category
ORDER BY total_reqs DESC;

-- ── 3. Coverage by Priority ───────────────────────────────────
SELECT
    priority,
    COUNT(DISTINCT req_id)                              AS total_reqs,
    COUNT(DISTINCT CASE WHEN coverage_status = 'Covered'
        THEN req_id END)                                AS covered,
    COUNT(DISTINCT CASE WHEN coverage_status != 'Covered'
        THEN req_id END)                                AS not_covered,
    ROUND(
        COUNT(DISTINCT CASE WHEN coverage_status = 'Covered'
            THEN req_id END) * 100.0 /
        COUNT(DISTINCT req_id), 0)                      AS coverage_pct
FROM rtm
GROUP BY priority
ORDER BY CASE priority WHEN 'HIGH' THEN 1 WHEN 'MEDIUM' THEN 2 ELSE 3 END;

-- ── 4. Sprint Delivery Tracker ────────────────────────────────
SELECT
    sprint,
    COUNT(DISTINCT req_id)                              AS reqs_delivered,
    COUNT(DISTINCT user_story_id)                       AS user_stories,
    COUNT(DISTINCT test_case_id)                        AS test_cases,
    COUNT(CASE WHEN test_status = 'PASS' THEN 1 END)    AS tests_passed,
    ROUND(
        COUNT(CASE WHEN test_status = 'PASS' THEN 1 END) * 100.0 /
        COUNT(test_case_id), 0)                         AS sprint_pass_rate
FROM rtm
GROUP BY sprint
ORDER BY sprint;

-- ── 5. Requirements with Multiple Test Cases ──────────────────
SELECT
    req_id,
    description,
    COUNT(DISTINCT test_case_id)                        AS test_case_count,
    SUM(CASE WHEN test_status = 'PASS' THEN 1 ELSE 0 END) AS passed,
    coverage_status
FROM rtm
GROUP BY req_id, description, coverage_status
HAVING COUNT(DISTINCT test_case_id) > 1
ORDER BY test_case_count DESC;

-- ── 6. Uncovered Requirements (gap analysis) ─────────────────
SELECT
    req_id,
    description,
    category,
    priority,
    coverage_status
FROM rtm
WHERE coverage_status != 'Covered'
ORDER BY CASE priority WHEN 'HIGH' THEN 1 WHEN 'MEDIUM' THEN 2 ELSE 3 END;
