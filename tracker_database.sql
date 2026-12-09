-- Job Application Tracker: SQL database
-- Tables: companies, applications (linked by a foreign key)

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    location   VARCHAR(100)
);

CREATE TABLE applications (
    app_id       INT PRIMARY KEY,
    company_id   INT NOT NULL,
    role         VARCHAR(100) NOT NULL,
    status       VARCHAR(20) NOT NULL,   -- Applied, Interview or Rejected
    applied_date DATE,
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

-- Sample data
INSERT INTO companies VALUES (1, 'Cognizant', 'Chennai');
INSERT INTO companies VALUES (2, 'Zoho', 'Chennai');
INSERT INTO companies VALUES (3, 'TCS', 'Bengaluru');
INSERT INTO companies VALUES (4, 'Infosys', 'Pune');

INSERT INTO applications VALUES (1, 1, 'Programmer Analyst Trainee', 'Applied',   '2026-12-09');
INSERT INTO applications VALUES (2, 2, 'Software Developer',         'Interview', '2026-11-20');
INSERT INTO applications VALUES (3, 3, 'Systems Engineer',           'Rejected',  '2026-11-05');
INSERT INTO applications VALUES (4, 4, 'Associate Engineer',         'Applied',   '2026-12-01');

-- 1. View all applications
SELECT * FROM applications;

-- 2. Filter by status (WHERE)
SELECT * FROM applications WHERE status = 'Interview';

-- 3. Show company name with each application (JOIN)
SELECT c.name, a.role, a.status, a.applied_date
FROM applications a
JOIN companies c ON a.company_id = c.company_id;

-- 4. Count applications by status (GROUP BY)
SELECT status, COUNT(*) AS total
FROM applications
GROUP BY status;

-- 5. Latest applications first (ORDER BY)
SELECT * FROM applications ORDER BY applied_date DESC;

-- 6. Update a status
UPDATE applications SET status = 'Interview' WHERE app_id = 1;

-- 7. Delete an application
DELETE FROM applications WHERE app_id = 3;
