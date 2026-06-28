-- Students whose first name starts with P (like PRERAK)
SELECT student_firstname, student_surname
FROM students
WHERE student_firstname LIKE 'P%';

-- Courses with 'PROGRAMMING' anywhere in the title
SELECT title, cost
FROM courses
WHERE title LIKE '%PROGRAMMING%';

-- Instructors whose name ends in 'OLI'
SELECT instructor_name, salary
FROM instructors
WHERE instructor_name LIKE '%OLI';

-- Companies whose name starts with 'B' (like BOUDDHA TECH)
SELECT company_name, revenue
FROM companies
WHERE company_name LIKE 'B%';

-- Students with exactly 4-letter first name using _ wildcard
SELECT student_firstname, student_surname
FROM students
WHERE student_firstname LIKE '____';

-- Courses that start with any letter followed by 'SQL'
SELECT title, cost
FROM courses
WHERE title LIKE '%SQL%';
