-- View: Active students with their company name
CREATE OR REPLACE VIEW view_student_company AS
SELECT s.student_id, s.student_firstname, s.student_surname, c.company_name
FROM students s
INNER JOIN companies c ON s.company_id = c.company_id;

-- View: Course details with subject name
CREATE OR REPLACE VIEW view_course_details AS
SELECT c.course_id, c.title, c.cost, c.duration, sa.subject_name
FROM courses c
INNER JOIN subject_areas sa ON c.subject_id = sa.subject_id;

-- View: Instructor offering summary
CREATE OR REPLACE VIEW view_instructor_offerings AS
SELECT i.instructor_name, i.salary, COUNT(o.offering_id) AS total_offerings
FROM instructors i
LEFT JOIN offerings o ON i.instructor_id = o.instructor_id
GROUP BY i.instructor_name, i.salary;

-- View: Student attendance summary
CREATE OR REPLACE VIEW view_attendance_summary AS
SELECT s.student_firstname, s.student_surname,
       COUNT(a.offering_id) AS courses_attended,
       SUM(a.amount_paid) AS total_paid
FROM students s
INNER JOIN attendance a ON s.student_id = a.student_id
GROUP BY s.student_firstname, s.student_surname;

-- Query the views
SELECT * FROM view_student_company;
SELECT * FROM view_course_details;
SELECT * FROM view_instructor_offerings;
SELECT * FROM view_attendance_summary;
