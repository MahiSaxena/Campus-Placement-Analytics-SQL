CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    graduation_year YEAR NOT NULL,
    cgpa DECIMAL(3,2) NOT NULL,
    enrollment_date DATE NOT NULL,
    CONSTRAINT chk_student_cgpa CHECK (cgpa BETWEEN 0 AND 10),
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE companies (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(120) NOT NULL UNIQUE,
    industry VARCHAR(80) NOT NULL,
    headquarters VARCHAR(100),
    website VARCHAR(200)
);

CREATE TABLE skills (
    skill_id INT PRIMARY KEY AUTO_INCREMENT,
    skill_name VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE student_skills (
    student_id INT NOT NULL,
    skill_id INT NOT NULL,
    proficiency ENUM('Beginner', 'Intermediate', 'Advanced') NOT NULL,
    PRIMARY KEY (student_id, skill_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id) ON DELETE CASCADE
);

-- 2. Recruitment tables
CREATE TABLE job_openings (
    job_id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT NOT NULL,
    job_title VARCHAR(120) NOT NULL,
    job_type ENUM('Internship', 'Full-time') NOT NULL,
    minimum_cgpa DECIMAL(3,2) NOT NULL,
    package_lpa DECIMAL(6,2) NOT NULL,
    openings INT NOT NULL DEFAULT 1,
    application_deadline DATE NOT NULL,
    CONSTRAINT chk_job_cgpa CHECK (minimum_cgpa BETWEEN 0 AND 10),
    CONSTRAINT chk_job_package CHECK (package_lpa >= 0),
    CONSTRAINT chk_job_openings CHECK (openings > 0),
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

CREATE TABLE applications (
    application_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    job_id INT NOT NULL,
    applied_on DATE NOT NULL,
    application_status ENUM(
        'Applied', 'Shortlisted', 'Rejected', 'Interviewing', 'Selected', 'Withdrawn'
    ) NOT NULL DEFAULT 'Applied',
    UNIQUE (student_id, job_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (job_id) REFERENCES job_openings(job_id)
);

CREATE TABLE interviews (
    interview_id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT NOT NULL,
    interview_round TINYINT NOT NULL,
    interview_date DATE NOT NULL,
    interview_type ENUM('Technical', 'HR', 'Aptitude', 'Managerial') NOT NULL,
    result ENUM('Pending', 'Cleared', 'Rejected') NOT NULL DEFAULT 'Pending',
    interviewer_notes VARCHAR(500),
    UNIQUE (application_id, interview_round),
    CONSTRAINT chk_interview_round CHECK (interview_round > 0),
    FOREIGN KEY (application_id) REFERENCES applications(application_id) ON DELETE CASCADE
);

CREATE TABLE offers (
    offer_id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT NOT NULL UNIQUE,
    offered_package_lpa DECIMAL(6,2) NOT NULL,
    offer_date DATE NOT NULL,
    offer_status ENUM('Pending', 'Accepted', 'Declined') NOT NULL DEFAULT 'Pending',
    joining_date DATE,
    CONSTRAINT chk_offer_package CHECK (offered_package_lpa >= 0),
    FOREIGN KEY (application_id) REFERENCES applications(application_id)
);

-- 3. Indexes for commonly filtered/joined columns
CREATE INDEX idx_students_department_cgpa ON students(department_id, cgpa);
CREATE INDEX idx_jobs_company_deadline ON job_openings(company_id, application_deadline);
CREATE INDEX idx_applications_status ON applications(application_status);
CREATE INDEX idx_interviews_date_result ON interviews(interview_date, result);

-- 4. Sample data
INSERT INTO departments (department_name) VALUES
('Computer Science'), ('Information Technology'), ('Electronics'),
('Mechanical Engineering'), ('Business Administration');

INSERT INTO students (full_name, email, department_id, graduation_year, cgpa, enrollment_date) VALUES
('Aarav Sharma','aarav.sharma@example.com',1,2026,8.70,'2022-08-01'),
('Diya Verma','diya.verma@example.com',1,2026,9.10,'2022-08-01'),
('Kabir Mehta','kabir.mehta@example.com',2,2026,7.80,'2022-08-02'),
('Ananya Rao','ananya.rao@example.com',1,2026,8.20,'2022-08-01'),
('Rohan Gupta','rohan.gupta@example.com',3,2026,7.20,'2022-08-03'),
('Ishita Nair','ishita.nair@example.com',2,2026,8.95,'2022-08-02'),
('Vivaan Patel','vivaan.patel@example.com',1,2026,6.90,'2022-08-01'),
('Meera Iyer','meera.iyer@example.com',4,2026,8.00,'2022-08-04'),
('Arjun Singh','arjun.singh@example.com',1,2026,9.35,'2022-08-01'),
('Sara Khan','sara.khan@example.com',5,2026,8.40,'2022-08-05'),
('Neel Joshi','neel.joshi@example.com',2,2026,7.60,'2022-08-02'),
('Tara Das','tara.das@example.com',3,2026,8.60,'2022-08-03');

INSERT INTO companies (company_name, industry, headquarters, website) VALUES
('TechNova','Information Technology','Bengaluru','https://example.com/technova'),
('DataBridge','Analytics','Hyderabad','https://example.com/databridge'),
('CloudPeak','Cloud Computing','Pune','https://example.com/cloudpeak'),
('FinEdge','Financial Services','Mumbai','https://example.com/finedge'),
('InnoWorks','Product Engineering','Noida','https://example.com/innoworks');

INSERT INTO skills (skill_name) VALUES
('Python'), ('SQL'), ('Java'), ('Machine Learning'), ('Power BI'),
('JavaScript'), ('C++'), ('AWS'), ('Communication'), ('Excel');

INSERT INTO student_skills (student_id, skill_id, proficiency) VALUES
(1,1,'Advanced'),(1,2,'Intermediate'),(1,4,'Intermediate'),(1,9,'Advanced'),
(2,1,'Advanced'),(2,2,'Advanced'),(2,4,'Advanced'),(2,8,'Intermediate'),
(3,2,'Advanced'),(3,3,'Intermediate'),(3,5,'Intermediate'),
(4,1,'Intermediate'),(4,2,'Advanced'),(4,6,'Intermediate'),
(5,3,'Intermediate'),(5,7,'Advanced'),(5,9,'Intermediate'),
(6,1,'Advanced'),(6,2,'Advanced'),(6,5,'Advanced'),(6,10,'Intermediate'),
(7,1,'Intermediate'),(7,2,'Beginner'),(7,6,'Intermediate'),
(8,3,'Advanced'),(8,7,'Intermediate'),(8,9,'Advanced'),
(9,1,'Advanced'),(9,2,'Advanced'),(9,4,'Advanced'),(9,8,'Advanced'),
(10,5,'Advanced'),(10,9,'Advanced'),(10,10,'Advanced'),
(11,2,'Intermediate'),(11,3,'Advanced'),(11,8,'Intermediate'),
(12,1,'Intermediate'),(12,2,'Intermediate'),(12,4,'Intermediate');

INSERT INTO job_openings
(company_id, job_title, job_type, minimum_cgpa, package_lpa, openings, application_deadline) VALUES
(1,'Python Developer','Full-time',7.50,8.50,3,'2026-12-20'),
(1,'Backend Engineering Intern','Internship',7.00,0.60,4,'2026-12-18'),
(2,'Data Analyst','Full-time',7.00,7.20,2,'2026-12-22'),
(2,'Machine Learning Associate','Full-time',8.00,10.50,2,'2026-12-25'),
(3,'Cloud Support Engineer','Full-time',7.50,6.80,3,'2026-12-19'),
(4,'Business Data Associate','Full-time',7.00,6.20,2,'2026-12-21'),
(5,'Software Engineer','Full-time',8.50,12.00,2,'2026-12-26');

INSERT INTO applications (student_id, job_id, applied_on, application_status) VALUES
(1,1,'2026-12-01','Shortlisted'),(2,1,'2026-12-01','Selected'),
(3,1,'2026-12-02','Rejected'),(4,1,'2026-12-02','Interviewing'),
(6,3,'2026-12-03','Selected'),(2,3,'2026-12-03','Shortlisted'),
(9,4,'2026-12-04','Selected'),(1,4,'2026-12-04','Interviewing'),
(3,5,'2026-12-05','Applied'),(6,5,'2026-12-05','Shortlisted'),
(10,6,'2026-12-06','Selected'),(11,6,'2026-12-06','Rejected'),
(9,7,'2026-12-07','Shortlisted'),(2,7,'2026-12-07','Interviewing'),
(5,2,'2026-12-08','Applied'),(8,2,'2026-12-08','Shortlisted'),
(12,3,'2026-12-09','Interviewing'),(4,3,'2026-12-09','Rejected');

INSERT INTO interviews
(application_id, interview_round, interview_date, interview_type, result, interviewer_notes) VALUES
(1,1,'2026-12-10','Technical','Cleared','Good fundamentals'),
(2,1,'2026-12-10','Technical','Cleared','Strong coding skills'),
(2,2,'2026-12-12','HR','Cleared','Good communication'),
(4,1,'2026-12-11','Technical','Pending','Awaiting evaluation'),
(5,1,'2026-12-11','Technical','Cleared','Strong analytical skills'),
(7,1,'2026-12-12','Technical','Cleared','Strong ML fundamentals'),
(7,2,'2026-12-13','Managerial','Cleared','Recommended'),
(8,1,'2026-12-13','Technical','Pending','In progress'),
(10,1,'2026-12-13','Aptitude','Cleared','Passed aptitude round'),
(11,1,'2026-12-13','HR','Cleared','Good discussion'),
(13,1,'2026-12-14','Technical','Pending','Scheduled'),
(14,1,'2026-12-14','Technical','Pending','Scheduled');

INSERT INTO offers
(application_id, offered_package_lpa, offer_date, offer_status, joining_date) VALUES
(2,8.50,'2026-12-13','Accepted','2027-07-01'),
(5,7.20,'2026-12-13','Pending','2027-07-05'),
(7,10.50,'2026-12-14','Accepted','2027-07-01'),
(11,6.20,'2026-12-14','Pending','2027-07-10');

-- 5. Business questions and analytical queries

-- Q1. List students with their department and CGPA.
SELECT s.student_id, s.full_name, d.department_name, s.cgpa
FROM students s
JOIN departments d ON d.department_id = s.department_id
ORDER BY s.cgpa DESC;

-- Q2. Find students eligible for each full-time role.
SELECT j.job_title, c.company_name, s.full_name, s.cgpa
FROM job_openings j
JOIN companies c ON c.company_id = j.company_id
JOIN students s ON s.cgpa >= j.minimum_cgpa
WHERE j.job_type = 'Full-time'
ORDER BY j.job_title, s.cgpa DESC;

-- Q3. Count applications by job opening, including jobs with zero applications.
SELECT j.job_id, j.job_title, c.company_name, COUNT(a.application_id) AS application_count
FROM job_openings j
JOIN companies c ON c.company_id = j.company_id
LEFT JOIN applications a ON a.job_id = j.job_id
GROUP BY j.job_id, j.job_title, c.company_name
ORDER BY application_count DESC;

-- Q4. Calculate application status distribution.
SELECT application_status, COUNT(*) AS total_applications
FROM applications
GROUP BY application_status
ORDER BY total_applications DESC;

-- Q5. Find students who have not applied to any job.
SELECT s.student_id, s.full_name
FROM students s
LEFT JOIN applications a ON a.student_id = s.student_id
WHERE a.application_id IS NULL;

-- Q6. Find the second-highest CGPA using a subquery.
SELECT MAX(cgpa) AS second_highest_cgpa
FROM students
WHERE cgpa < (SELECT MAX(cgpa) FROM students);

-- Q7. Find students who have Advanced SQL proficiency.
SELECT s.full_name, sk.skill_name, ss.proficiency
FROM student_skills ss
JOIN students s ON s.student_id = ss.student_id
JOIN skills sk ON sk.skill_id = ss.skill_id
WHERE sk.skill_name = 'SQL' AND ss.proficiency = 'Advanced';

-- Q8. Department-wise average CGPA and student count.
SELECT d.department_name, COUNT(*) AS student_count, ROUND(AVG(s.cgpa), 2) AS average_cgpa
FROM departments d
JOIN students s ON s.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY average_cgpa DESC;

-- Q9. Rank students by CGPA within each department (window function).
SELECT
    s.full_name,
    d.department_name,
    s.cgpa,
    DENSE_RANK() OVER (PARTITION BY s.department_id ORDER BY s.cgpa DESC) AS department_rank
FROM students s
JOIN departments d ON d.department_id = s.department_id;

-- Q10. Find companies whose average offered package is above the overall offer average (CTE).
WITH company_offer_average AS (
    SELECT c.company_id, c.company_name, AVG(o.offered_package_lpa) AS avg_package
    FROM companies c
    JOIN job_openings j ON j.company_id = c.company_id
    JOIN applications a ON a.job_id = j.job_id
    JOIN offers o ON o.application_id = a.application_id
    GROUP BY c.company_id, c.company_name
)
SELECT company_name, ROUND(avg_package, 2) AS average_offer_lpa
FROM company_offer_average
WHERE avg_package > (SELECT AVG(offered_package_lpa) FROM offers);

SELECT s.full_name, COUNT(*) AS applications_submitted
FROM students s
JOIN applications a ON a.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 1
ORDER BY applications_submitted DESC;

SELECT s.full_name, MAX(o.offered_package_lpa) AS highest_offer_lpa
FROM students s
LEFT JOIN applications a ON a.student_id = s.student_id
LEFT JOIN offers o ON o.application_id = a.application_id
GROUP BY s.student_id, s.full_name
ORDER BY highest_offer_lpa DESC;

SELECT interview_type,
       COUNT(*) AS interviews_held,
       SUM(result = 'Cleared') AS interviews_cleared,
       ROUND(100 * SUM(result = 'Cleared') / COUNT(*), 2) AS clearance_percentage
FROM interviews
GROUP BY interview_type
ORDER BY clearance_percentage DESC;

SELECT s.student_id, s.full_name
FROM students s
JOIN student_skills ss ON ss.student_id = s.student_id
JOIN skills sk ON sk.skill_id = ss.skill_id
WHERE sk.skill_name IN ('Python', 'SQL')
GROUP BY s.student_id, s.full_name
HAVING COUNT(DISTINCT sk.skill_name) = 2;

SELECT c.company_name,
       COUNT(DISTINCT a.application_id) AS total_applications,
       COUNT(DISTINCT CASE WHEN a.application_status = 'Shortlisted' THEN a.application_id END) AS shortlisted,
       COUNT(DISTINCT CASE WHEN a.application_status = 'Selected' THEN a.application_id END) AS selected,
       COUNT(DISTINCT o.offer_id) AS offers_made
FROM companies c
JOIN job_openings j ON j.company_id = c.company_id
LEFT JOIN applications a ON a.job_id = j.job_id
LEFT JOIN offers o ON o.application_id = a.application_id
GROUP BY c.company_id, c.company_name
ORDER BY total_applications DESC;

CREATE VIEW vw_student_application_summary AS
SELECT s.student_id, s.full_name, d.department_name,
       COUNT(a.application_id) AS applications_submitted,
       SUM(a.application_status = 'Selected') AS selected_applications
FROM students s
JOIN departments d ON d.department_id = s.department_id
LEFT JOIN applications a ON a.student_id = s.student_id
GROUP BY s.student_id, s.full_name, d.department_name;

CREATE VIEW vw_accepted_offers AS
SELECT s.full_name, c.company_name, j.job_title,
       o.offered_package_lpa, o.offer_date, o.joining_date
FROM offers o
JOIN applications a ON a.application_id = o.application_id
JOIN students s ON s.student_id = a.student_id
JOIN job_openings j ON j.job_id = a.job_id
JOIN companies c ON c.company_id = j.company_id
WHERE o.offer_status = 'Accepted';

DELIMITER //
CREATE PROCEDURE GetCompanyApplications(IN p_company_id INT)
BEGIN
    SELECT c.company_name, j.job_title, s.full_name,
           a.applied_on, a.application_status
    FROM applications a
    JOIN students s ON s.student_id = a.student_id
    JOIN job_openings j ON j.job_id = a.job_id
    JOIN companies c ON c.company_id = j.company_id
    WHERE c.company_id = p_company_id
    ORDER BY a.applied_on DESC, s.full_name;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER trg_validate_offer_before_insert
BEFORE INSERT ON offers
FOR EACH ROW
BEGIN
    DECLARE v_status VARCHAR(20);
    SELECT application_status INTO v_status
    FROM applications
    WHERE application_id = NEW.application_id;

    IF v_status <> 'Selected' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'An offer can only be created for a selected application';
    END IF;
END //
DELIMITER ;

SHOW TABLES; -- Will basisically shows the table
SELECT COUNT(*) FROM students; -- count all the students from the table
SELECT -- Analytical query
    d.department_name,
    COUNT(s.student_id) AS total_students,
    ROUND(AVG(s.cgpa), 2) AS average_cgpa
FROM departments d
JOIN students s
    ON d.department_id = s.department_id
GROUP BY d.department_name;
