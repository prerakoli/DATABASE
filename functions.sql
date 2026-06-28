-- Function: Get total amount paid by a specific student
CREATE OR REPLACE FUNCTION get_student_total_paid
(p_student_id IN NUMBER)
RETURN NUMBER IS
    v_total NUMBER;
BEGIN
    SELECT SUM(amount_paid)
    INTO v_total
    FROM attendance
    WHERE student_id = p_student_id;

    RETURN NVL(v_total, 0);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        RETURN -1;
END get_student_total_paid;
/

-- Function: Get total number of courses for a subject
CREATE OR REPLACE FUNCTION get_course_count_by_subject
(p_subject_id IN NUMBER)
RETURN NUMBER IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM courses
    WHERE subject_id = p_subject_id;

    RETURN v_count;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        RETURN -1;
END get_course_count_by_subject;
/

-- Function: Check if an instructor exists by ID
CREATE OR REPLACE FUNCTION instructor_exists
(p_instructor_id IN NUMBER)
RETURN VARCHAR2 IS
    v_name instructors.instructor_name%TYPE;
BEGIN
    SELECT instructor_name
    INTO v_name
    FROM instructors
    WHERE instructor_id = p_instructor_id;

    RETURN 'EXISTS: ' || v_name;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'NOT FOUND';
    WHEN OTHERS THEN
        RETURN SQLERRM;
END instructor_exists;
/

-- Call the functions
SELECT get_student_total_paid(7043) AS total_paid FROM dual;
SELECT get_course_count_by_subject(63) AS course_count FROM dual;
SELECT instructor_exists(3047) AS instructor_check FROM dual;
