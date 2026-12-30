CREATE DATABASE IF NOT EXISTS college;
USE college;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    semester INT NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    grade CHAR(2),
    CONSTRAINT fk_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO students (full_name, department, semester) VALUES
('Arun Kumar', 'CSE', 3),
('Divya Nair', 'ECE', 3),
('Karthik S', 'IT', 5),
('Meena R', 'CSE', 5),
('Priya V', 'AIDS', 1);

INSERT INTO enrollments (student_id, course_code, grade) VALUES
(1, 'CS301', 'A'),
(2, 'EC302', 'B+'),
(3, 'IT501', 'A+'),
(4, 'CS301', 'A'),
(5, 'AI101', 'B');

-- Query 1: All students
SELECT * FROM students;

-- Query 2: Enrollments for semester 3 or higher
SELECT enrollment_id, student_id, course_code, grade
FROM enrollments
WHERE grade IN ('A', 'A+');

-- Query 3: Join students and enrollments
SELECT s.full_name, s.department, e.course_code, e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
ORDER BY s.student_id;
