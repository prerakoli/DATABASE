-- Courses with no notes (NULL notes column)
SELECT title, cost
FROM courses
WHERE notes IS NULL;

-- Courses that do have notes entered
SELECT title, notes
FROM courses
WHERE notes IS NOT NULL;

-- Students with no phone number recorded
SELECT student_firstname, student_surname
FROM students
WHERE phone_number IS NULL;

-- Use NVL to show 'NOT SET' where phone number is missing
SELECT student_firstname, NVL(phone_number, 'NOT SET') AS phone_number
FROM students;

-- Use NVL to replace NULL notes with 'NO NOTES AVAILABLE'
SELECT title, NVL(notes, 'NO NOTES AVAILABLE') AS notes
FROM courses;

-- Students who have no preferred language set
SELECT student_firstname, student_surname
FROM students
WHERE preferred_language IS NULL;
