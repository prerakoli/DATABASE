-- Subjects that have more than 2 courses
SELECT subject_id, COUNT(*) AS total_courses
FROM courses
GROUP BY subject_id
HAVING COUNT(*) > 2;

-- Instructors teaching more than 1 offering
SELECT instructor_id, COUNT(*) AS total_offerings
FROM offerings
GROUP BY instructor_id
HAVING COUNT(*) > 1;

-- Companies with more than 3 students enrolled
SELECT company_id, COUNT(*) AS total_students
FROM students
GROUP BY company_id
HAVING COUNT(*) > 3;

-- Evaluations where average amount paid exceeds 3000
SELECT evaluation, AVG(amount_paid) AS avg_paid
FROM attendance
GROUP BY evaluation
HAVING AVG(amount_paid) > 3000;

-- Courses where total capacity exceeds 20
SELECT course_id, SUM(max_students) AS total_capacity
FROM offerings
GROUP BY course_id
HAVING SUM(max_students) > 20;
