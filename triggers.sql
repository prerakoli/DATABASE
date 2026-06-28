-- Trigger: Automatically set preferred_language to 'NP' on new student insert
CREATE OR REPLACE TRIGGER trg_student_default_language
BEFORE INSERT ON students
FOR EACH ROW
BEGIN
    IF :NEW.preferred_language IS NULL THEN
        :NEW.preferred_language := 'NP';
    END IF;
END trg_student_default_language;
/

-- Trigger: Prevent salary being set below 3000 for instructors
CREATE OR REPLACE TRIGGER trg_min_instructor_salary
BEFORE INSERT OR UPDATE ON instructors
FOR EACH ROW
BEGIN
    IF :NEW.salary < 3000 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Salary cannot be less than 3000');
    END IF;
END trg_min_instructor_salary;
/

-- Trigger: Prevent course cost from being set to 0 or negative
CREATE OR REPLACE TRIGGER trg_valid_course_cost
BEFORE INSERT OR UPDATE ON courses
FOR EACH ROW
BEGIN
    IF :NEW.cost <= 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Course cost must be greater than 0');
    END IF;
END trg_valid_course_cost;
/

-- Test the triggers
INSERT INTO students (student_id, student_firstname, student_surname)
VALUES (7043, 'PRERAK', 'OLI');

SELECT student_id, student_firstname, preferred_language
FROM students WHERE student_id = 7043;
