SELECT gender,COUNT(*)
FROM students
GROUP BY gender;

SELECT subject_id,COUNT(*)
FROM courses
GROUP BY subject_id;

SELECT instructor_id,SUM(salary)
FROM instructors
GROUP BY instructor_id;

SELECT company_id,COUNT(*)
FROM students
GROUP BY company_id;

SELECT evaluation,AVG(amount_paid)
FROM attendance
GROUP BY evaluation;
