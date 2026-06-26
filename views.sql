CREATE VIEW v_application_summary AS
SELECT
    ja.application_id,
    c.company_name,
    ja.job_title,
    ja.status,
    ja.application_date,
    ja.source,
    ja.work_mode,
    ja.salary_min,
    ja.salary_max
FROM job_applications ja
JOIN companies c
ON ja.company_id = c.company_id;

CREATE VIEW v_active_applications AS
SELECT *
FROM v_application_summary
WHERE status NOT IN ('Rejected', 'Withdrawn', 'Ghosted');


CREATE VIEW v_pending_followups AS
SELECT
    f.followup_id,
    f.followup_date,
    ja.job_title,
    c.company_name
FROM followups f
JOIN job_applications ja
ON f.application_id = ja.application_id
JOIN companies c
ON ja.company_id = c.company_id
WHERE f.is_done = FALSE;