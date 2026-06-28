-- INNER JOIN: Students with their attendance records
SELECT s.student_firstname, s.student_surname, a.evaluation, a.amount_paid
FROM students s
INNER JOIN attendance a ON s.student_id = a.student_id;

-- INNER JOIN: Courses with their subject areas
SELECT c.title, c.cost, sa.subject_name
FROM courses c
INNER JOIN subject_areas sa ON c.subject_id = sa.subject_id;

-- INNER JOIN: Offerings with instructor details
SELECT o.offering_id, i.instructor_name, i.salary, o.start_date
FROM offerings o
INNER JOIN instructors i ON o.instructor_id = i.instructor_id;

-- LEFT JOIN: All students even if no attendance record
SELECT s.student_firstname, s.student_surname, a.amount_paid
FROM students s
LEFT JOIN attendance a ON s.student_id = a.student_id;

-- LEFT JOIN: All courses even if no offerings scheduled
SELECT c.title, c.cost, o.start_date
FROM courses c
LEFT JOIN offerings o ON c.course_id = o.course_id;

-- THREE TABLE JOIN: Student, attendance and course together
SELECT s.student_firstname, c.title, a.evaluation
FROM students s
INNER JOIN attendance a ON s.student_id = a.student_id
INNER JOIN offerings o ON a.offering_id = o.offering_id
INNER JOIN courses c ON o.course_id = c.course_id;
