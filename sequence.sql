-- Sequence for student IDs starting from 7100
CREATE SEQUENCE seq_student_id
START WITH 7100
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- Sequence for course IDs starting from 3000
CREATE SEQUENCE seq_course_id
START WITH 3000
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- Sequence for instructor IDs starting from 4000
CREATE SEQUENCE seq_instructor_id
START WITH 4000
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- Sequence for offering IDs starting from 5000
CREATE SEQUENCE seq_offering_id
START WITH 5000
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- Using sequences on INSERT
INSERT INTO students (student_id, student_firstname, student_surname)
VALUES (seq_student_id.NEXTVAL, 'PRERAK', 'OLI');

INSERT INTO courses (course_id, title, duration, cost, max_students, notes)
VALUES (seq_course_id.NEXTVAL, 'DATA SCIENCE', 5, 4200, 20, NULL);

INSERT INTO instructors (instructor_id, instructor_name, salary)
VALUES (seq_instructor_id.NEXTVAL, 'PRERAK OLI', 5800);

-- Check current value of sequences
SELECT seq_student_id.CURRVAL FROM dual;
SELECT seq_course_id.CURRVAL FROM dual;
