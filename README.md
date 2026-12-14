# Campus Placement & Recruitment Analytics System

A MySQL 8.0 portfolio project that models a campus recruitment process and answers practical placement analytics questions.

## Problem statement
Placement information is often spread across student records, company requirements, applications, interviews and offers. This project builds a relational database to organize those records and produce consistent recruitment reports.

## What is included
- 9 related tables: departments, students, companies, skills, student_skills, job_openings, applications, interviews and offers.
- Primary/foreign keys, unique constraints, CHECK constraints and ENUM-based status fields.
- Sample data for 12 students, 5 companies and 7 job openings.
- Indexes on frequently joined or filtered columns.
- 15 business questions using joins, aggregations, subqueries, CTEs and window functions.
- Two reporting views.
- A stored procedure for company-level application reporting.
- A trigger that prevents offers from being inserted unless the application is selected.

## Requirements
- MySQL 8.0 or later (the project uses CTEs and window functions).
- MySQL Workbench or another MySQL client.

## Run it
1. Open `campus_placement.sql` in MySQL Workbench.
2. Execute the complete script.
3. The script creates and selects the `campus_placement` database, then creates and populates the tables.
4. Run individual analysis queries in section 5.
5. Test the views:
   ```sql
   SELECT * FROM vw_student_application_summary;
   SELECT * FROM vw_accepted_offers;
   ```
6. Test the stored procedure:
   ```sql
   CALL GetCompanyApplications(1);
   ```

## Suggested GitHub repository structure
```text
campus-placement-sql/
├── campus_placement.sql
└── README.md
```

## Important notes
- The included records are fictional sample data for demonstration.
- Package figures are represented in LPA (lakhs per annum); internship stipends are also stored numerically in the same field for this sample. In a production system, compensation type and currency should be modeled separately.
- The sample application statuses and offers are illustrative, not real placement outcomes.
- The trigger enforces the selected-status rule at offer insertion time. A production system should also define how later application-status changes are handled.

## How to describe this project
Designed a normalized MySQL database for campus recruitment tracking. Implemented relational constraints, indexes, joins, subqueries, CTEs and window functions to analyze applications, eligibility, interview outcomes and offers. Created reusable reporting views, a stored procedure for company-level application reports, and a trigger to enforce offer eligibility.
