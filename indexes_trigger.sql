CREATE INDEX idx_app_status
ON job_applications(status);

CREATE INDEX idx_app_company
ON job_applications(company_id);

CREATE INDEX idx_app_date
ON job_applications(application_date);

CREATE INDEX idx_app_priority
ON job_applications(priority);

CREATE INDEX idx_interview_app
ON interview_rounds(application_id);

CREATE INDEX idx_followup_app
ON followups(application_id);

CREATE INDEX idx_followup_date
ON followups(followup_date);

CREATE INDEX idx_skills_app
ON application_skills(application_id);

CREATE INDEX idx_history_app
ON status_history(application_id);


DELIMITER $$

CREATE TRIGGER trg_status_change
BEFORE UPDATE ON job_applications
FOR EACH ROW
BEGIN
    IF OLD.status <> NEW.status THEN
        INSERT INTO status_history (
            application_id,
            old_status,
            new_status
        )
        VALUES (
            OLD.application_id,
            OLD.status,
            NEW.status
        );
    END IF;
END$$

DELIMITER ;