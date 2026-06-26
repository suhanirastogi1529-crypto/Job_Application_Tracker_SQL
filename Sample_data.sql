INSERT INTO companies
(company_name, industry, website, location, size)
VALUES
('Google', 'Technology', 'google.com', 'Mountain View, CA', 'Enterprise'),
('Microsoft', 'Technology', 'microsoft.com', 'Redmond, WA', 'Enterprise'),
('Amazon', 'Technology', 'amazon.com', 'Seattle, WA', 'Enterprise'),
('Infosys', 'IT Services', 'infosys.com', 'Bangalore, India', 'Large'),
('TCS', 'IT Services', 'tcs.com', 'Mumbai, India', 'Enterprise');

INSERT INTO job_applications
(company_id, job_title, application_date, source, status,
salary_min, salary_max, job_type, work_mode, priority)
VALUES
(1, 'Software Engineer', '2026-06-01', 'LinkedIn', 'Applied',
120000, 150000, 'Full-time', 'Hybrid', 1),

(2, 'Backend Developer', '2026-06-05', 'Referral', 'Interview',
130000, 170000, 'Full-time', 'Remote', 1),

(3, 'Data Analyst', '2026-06-08', 'Indeed', 'Phone Screen',
90000, 120000, 'Full-time', 'Hybrid', 2),

(4, 'SQL Developer', '2026-06-10', 'Company Site', 'Applied',
70000, 100000, 'Full-time', 'On-site', 2),

(5, 'Database Engineer', '2026-06-12', 'LinkedIn', 'Offer',
100000, 140000, 'Full-time', 'Hybrid', 1);