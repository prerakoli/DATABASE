-- Exception: Handle NO_DATA_FOUND when fetching a student
DECLARE
    v_firstname students.student_firstname%TYPE;
    v_surname   students.student_surname%TYPE;
BEGIN
    SELECT student_firstname, student_surname
    INTO v_firstname, v_surname
    FROM students
    WHERE student_id = 9999;

    DBMS_OUTPUT.PUT_LINE('Student: ' || v_firstname || ' ' || v_surname);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: No student found with that ID.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('UNEXPECTED ERROR: ' || SQLERRM);
END;
/

-- Exception: Handle TOO_MANY_ROWS
DECLARE
    v_title courses.title%TYPE;
BEGIN
    SELECT title
    INTO v_title
    FROM courses
    WHERE cost > 1000;

    DBMS_OUTPUT.PUT_LINE('Course: ' || v_title);
EXCEPTION
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: More than one course returned. Use a cursor instead.');
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: No courses found above that cost.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('UNEXPECTED ERROR: ' || SQLERRM);
END;
/

-- Exception: Custom exception for invalid salary
DECLARE
    v_salary        instructors.salary%TYPE;
    e_low_salary    EXCEPTION;
BEGIN
    SELECT salary
    INTO v_salary
    FROM instructors
    WHERE instructor_id = 3047;

    IF v_salary < 3000 THEN
        RAISE e_low_salary;
    ELSE
        DBMS_OUTPUT.PUT_LINE('Salary is valid: ' || v_salary);
    END IF;
EXCEPTION
    WHEN e_low_salary THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Instructor salary is below minimum threshold.');
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Instructor ID 3047 not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('UNEXPECTED ERROR: ' || SQLERRM);
END;
/
