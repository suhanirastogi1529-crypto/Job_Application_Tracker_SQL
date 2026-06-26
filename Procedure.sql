DELIMITER $$

CREATE PROCEDURE GetApplications()
BEGIN
    SELECT * FROM job_applications;
END$$

DELIMITER ;

CALL GetApplications();