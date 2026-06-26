CREATE TABLE companies (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(150) NOT NULL,
    industry VARCHAR(100),
    website VARCHAR(200),
    location VARCHAR(150),
    size ENUM('Startup', 'Small', 'Mid-size', 'Large', 'Enterprise'),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE job_applications (
    application_id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT NOT NULL,
    job_title VARCHAR(200) NOT NULL,
    job_url VARCHAR(300),
    application_date DATE NOT NULL,
    source VARCHAR(100),

    status ENUM(
        'Saved',
        'Applied',
        'Phone Screen',
        'Technical Round',
        'Interview',
        'Offer',
        'Rejected',
        'Withdrawn',
        'Ghosted'
    ) DEFAULT 'Applied',

    salary_min DECIMAL(10,2),
    salary_max DECIMAL(10,2),

    job_type ENUM(
        'Full-time',
        'Part-time',
        'Contract',
        'Internship',
        'Freelance'
    ),

    work_mode ENUM(
        'On-site',
        'Remote',
        'Hybrid'
    ),

    priority TINYINT DEFAULT 3,
    cover_letter_sent BOOLEAN DEFAULT FALSE,
    resume_version VARCHAR(50),
    notes TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (company_id)
    REFERENCES companies(company_id)
    ON DELETE CASCADE
);

CREATE TABLE contacts (
    contact_id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT,
    application_id INT,
    full_name VARCHAR(150) NOT NULL,
    job_title VARCHAR(150),
    email VARCHAR(200),
    phone VARCHAR(30),
    linkedin_url VARCHAR(250),

    relationship ENUM(
        'Recruiter',
        'Hiring Manager',
        'Referral',
        'Interviewer',
        'Employee',
        'Other'
    ),

    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (company_id)
    REFERENCES companies(company_id)
    ON DELETE SET NULL,

    FOREIGN KEY (application_id)
    REFERENCES job_applications(application_id)
    ON DELETE SET NULL
);

CREATE TABLE interview_rounds (
    round_id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT NOT NULL,
    contact_id INT,

    round_number TINYINT NOT NULL,

    round_type ENUM(
        'Phone Screen',
        'HR Round',
        'Technical',
        'System Design',
        'Behavioral',
        'Case Study',
        'Pair Programming',
        'Final Round',
        'Offer Call'
    ),

    scheduled_at DATETIME,
    duration_mins INT,
    platform VARCHAR(100),

    status ENUM(
        'Scheduled',
        'Completed',
        'Cancelled',
        'Rescheduled'
    ) DEFAULT 'Scheduled',

    outcome ENUM(
        'Passed',
        'Failed',
        'Pending',
        'No Decision'
    ),

    feedback TEXT,
    preparation TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (application_id)
    REFERENCES job_applications(application_id)
    ON DELETE CASCADE,

    FOREIGN KEY (contact_id)
    REFERENCES contacts(contact_id)
    ON DELETE SET NULL);
    
    CREATE TABLE followups (
    followup_id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT NOT NULL,
    contact_id INT,

    followup_date DATE NOT NULL,

    method ENUM(
        'Email',
        'LinkedIn',
        'Phone',
        'In-person'
    ),

    message_summary TEXT,
    response TEXT,
    next_action TEXT,

    is_done BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (application_id)
    REFERENCES job_applications(application_id)
    ON DELETE CASCADE,

    FOREIGN KEY (contact_id)
    REFERENCES contacts(contact_id)
    ON DELETE SET NULL
);

CREATE TABLE application_skills (
    skill_id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT NOT NULL,
    skill_name VARCHAR(100) NOT NULL,
    is_required BOOLEAN DEFAULT TRUE,

    proficiency ENUM(
        'Beginner',
        'Intermediate',
        'Advanced',
        'Expert'
    ),

    FOREIGN KEY (application_id)
    REFERENCES job_applications(application_id)
    ON DELETE CASCADE
);

CREATE TABLE status_history (
    history_id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT NOT NULL,
    old_status VARCHAR(50),
    new_status VARCHAR(50) NOT NULL,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,

    FOREIGN KEY (application_id)
    REFERENCES job_applications(application_id)
    ON DELETE CASCADE
);



