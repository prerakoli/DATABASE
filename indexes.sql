-- Index on student surname for faster name searches
CREATE INDEX idx_student_surname
ON students(student_surname);

-- Index on course cost for faster range queries
CREATE INDEX idx_course_cost
ON courses(cost);

-- Index on instructor salary
CREATE INDEX idx_instructor_salary
ON instructors(salary);

-- Composite index on attendance for student and offering lookups
CREATE INDEX idx_attendance_student_offering
ON attendance(student_id, offering_id);

-- Index on company name for faster company searches
CREATE INDEX idx_company_name
ON companies(company_name);

-- Unique index on subject name to prevent duplicates
CREATE UNIQUE INDEX idx_unique_subject_name
ON subject_areas(subject_name);

-- Drop an index (if needed)
-- DROP INDEX idx_course_cost;
