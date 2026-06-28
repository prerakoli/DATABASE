-- Start a transaction: Insert a new student
INSERT INTO students (student_id, student_firstname, student_surname)
VALUES (7099, 'PRERAK', 'OLI');

-- Savepoint after first insert
SAVEPOINT sp_after_student;

-- Insert a related course
INSERT INTO courses (course_id, title, duration, cost, max_students, notes)
VALUES (2099, 'MACHINE LEARNING', 6, 4500, 20, NULL);

-- Savepoint after second insert
SAVEPOINT sp_after_course;

-- Insert instructor
INSERT INTO instructors (instructor_id, instructor_name, salary)
VALUES (3099, 'PRERAK OLI', 5800);

-- Something went wrong with instructor - rollback to after course
ROLLBACK TO sp_after_course;

-- Confirm student and course are still there, instructor rolled back
SELECT * FROM students WHERE student_id = 7099;
SELECT * FROM courses WHERE course_id = 2099;

-- All looks good - commit the remaining changes
COMMIT;

-- Demonstrate full rollback
INSERT INTO students (student_id, student_firstname, student_surname)
VALUES (7098, 'TEST', 'USER');

-- Changed our mind - undo everything since last commit
ROLLBACK;

-- Confirm test student was not saved
SELECT * FROM students WHERE student_id = 7098;
