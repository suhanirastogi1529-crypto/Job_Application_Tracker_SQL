SELECT
    status,
    COUNT(*) AS total_applications
FROM job_applications
GROUP BY status
ORDER BY total_applications DESC;

SELECT
    source,
    COUNT(*) AS total
FROM job_applications
GROUP BY source
ORDER BY total DESC;


SELECT
    work_mode,
    ROUND(AVG((salary_min + salary_max)/2), 0) AS avg_salary
FROM job_applications
GROUP BY work_mode;


SELECT
    c.company_name,
    ja.job_title,
    ja.salary_max
FROM job_applications ja
JOIN companies c
ON ja.company_id = c.company_id
ORDER BY ja.salary_max DESC;


SELECT *
FROM v_active_applications;