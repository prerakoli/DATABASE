-- Students ordered by surname alphabetically
SELECT student_firstname, student_surname
FROM students
ORDER BY student_surname ASC;

-- Courses ordered by cost highest to lowest
SELECT title, cost
FROM courses
ORDER BY cost DESC;

-- Instructors ordered by salary lowest to highest
SELECT instructor_name, salary
FROM instructors
ORDER BY salary ASC;

-- Attendance ordered by evaluation score highest first
SELECT student_id, evaluation, amount_paid
FROM attendance
ORDER BY evaluation DESC;

-- Companies ordered by number of employees descending
SELECT company_name, no_employees
FROM companies
ORDER BY no_employees DESC;

-- Courses ordered by duration then cost
SELECT title, duration, cost
FROM courses
ORDER BY duration ASC, cost DESC;
