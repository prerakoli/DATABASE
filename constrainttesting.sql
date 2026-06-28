-- Primary Key Test
INSERT INTO students(student_id,student_firstname,student_surname)
VALUES(7043,'PRERAK','OLI');

-- Foreign Key Test
INSERT INTO courses
VALUES(8888,'PYTHON',6,3500,888,NULL);

-- Check Constraint Test
INSERT INTO students
(student_id,student_firstname,student_surname)
VALUES(7150,'Prerak','Oli');

-- Duration Check
INSERT INTO courses
VALUES(6666,'AI',9,4800,25,NULL);

-- Valid Insert
INSERT INTO courses
VALUES(5555,'SQL',4,1800,15,NULL);
