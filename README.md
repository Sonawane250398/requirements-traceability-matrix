# Requirements Traceability Matrix (RTM)
## Financial Reporting System — SQL Reconciliation Framework

A complete RTM mapping 13 functional requirements to user stories, 
test cases, sprint delivery, and coverage status for a SQL-based 
financial reconciliation system.

---

## Business Problem

Financial reporting projects often lose traceability between what 
was requested, what was built, and what was tested. Requirements 
get missed, test cases become orphaned, and audit reviews expose 
gaps that could have been caught earlier.

This RTM provides end-to-end traceability across the full delivery 
lifecycle — from BRD requirements through to UAT sign-off.

---

## What This RTM Covers

| Layer | Artifact | Count |
|---|---|---|
| Requirements | Functional Requirements (FR-001 to FR-013) | 13 |
| User Stories | Mapped user stories per requirement | 13 |
| Test Cases | UAT test cases linked to requirements | 17 |
| Sprints | Delivery tracked across sprint cycles | 4 |
| Coverage | 100% requirements covered | 13/13 |

---

## RTM Structure (3 Sheets)

**Sheet 1 — RTM (Main)**
Full traceability matrix mapping each requirement to:
- BRD section reference
- User story ID and description
- Test case ID and description
- Test execution status
- Defect ID (if any)
- Sprint delivery
- Coverage status

**Sheet 2 — Coverage Summary**
Auto-calculated dashboard showing:
- Total requirements and test cases
- Coverage rate % and pass rate %
- Coverage breakdown by category
- Open defect count

**Sheet 3 — Sprint Tracker**
Sprint-by-sprint delivery view showing which requirements, 
user stories, and test cases were completed per sprint.

---

## Requirement Categories Covered

| Category | Requirements |
|---|---|
| Data Validation | FR-001, FR-002, FR-003 |
| Break Analysis | FR-004 |
| Reporting | FR-005, FR-008, FR-009, FR-010 |
| Data Quality | FR-006 |
| Controls | FR-007 |
| Audit | FR-011 |
| BI Integration | FR-012 |
| UAT | FR-013 |

---

## Coverage Results

- ✅ 13/13 requirements fully covered
- ✅ 100% test pass rate
- ✅ Zero open defects
- ✅ All 4 sprints delivered on schedule

---

## Related Repositories

| Repo | Description |
|---|---|
| [sql-reconciliation-framework](https://github.com/Sonawane250398/sql-reconciliation-framework) | SQL framework these requirements were built for |
| [financial-reporting-uat-framework](https://github.com/Sonawane250398/financial-reporting-uat-framework) | UAT test cases referenced in this RTM |

---

## Files

| File | Description |
|---|---|
| `RTM_Financial_Reporting_System.xlsx` | Full RTM with 3 sheets |
| `rtm_coverage_analysis.sql` | SQL analysis of RTM coverage gaps |
| `README.md` | Project documentation |

---

## Author
**Yash Sonawane** — Business Analyst
LinkedIn: https://linkedin.com/in/yash-sonawane25
Portfolio: https://yashsonawane.vercel.app
