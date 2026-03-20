-- CREATE DATABASE Attendance_management;
-- USE Attendance_management;

-- CREATE TABLE classes (
--     class_id INT PRIMARY KEY,
--     class_name VARCHAR(50),
--     academic_year VARCHAR(20)
-- );

-- CREATE TABLE students (
--     student_id INT PRIMARY KEY,
--     student_name VARCHAR(50),
--     gender VARCHAR(10),
--     date_of_birth DATE,
--     parent_name VARCHAR(50),
--     parent_phone VARCHAR(15),
--     class_id INT,
--     FOREIGN KEY (class_id) REFERENCES classes(class_id)
-- );

-- CREATE TABLE teachers (
--     teacher_id INT PRIMARY KEY,
--     teacher_name VARCHAR(50),
--     phone VARCHAR(15),
--     email VARCHAR(50)
-- );

-- CREATE TABLE subjects (
--     subject_id INT PRIMARY KEY,
--     subject_name VARCHAR(50)
-- );

-- CREATE TABLE attendance (
--     attendance_id INT PRIMARY KEY,
--     student_id INT,
--     class_id INT,
--     subject_id INT,
--     teacher_id INT,
--     attendance_date DATE,
--     status VARCHAR(10),
--     FOREIGN KEY (student_id) REFERENCES students(student_id),
--     FOREIGN KEY (class_id) REFERENCES classes(class_id),
--     FOREIGN KEY (subject_id) REFERENCES subjects(subject_id),
--     FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
-- );

-- INSERT INTO classes VALUES
-- (1, 'IT1', '2026'),
-- (2, 'IT2', '2026');

-- INSERT INTO students VALUES
-- (1, 'Dara', 'Male', '2005-06-10', 'Mr. Sok', '012345678', 1),
-- (2, 'Sokha', 'Female', '2005-08-15', 'Mrs. Chan', '098765432', 1),
-- (3, 'Vanna', 'Male', '2005-05-20', 'Mr. Lim', '011223344', 2);

-- INSERT INTO teachers VALUES
-- (1, 'Mr. Sok', '012111111', 'sok@gmail.com'),
-- (2, 'Ms. Lina', '012222222', 'lina@gmail.com');

-- INSERT INTO subjects VALUES
-- (1, 'Database'),
-- (2, 'Java'),
-- (3, 'English');

-- INSERT INTO attendance VALUES
-- (1, 1, 1, 1, 1, '2026-03-20', 'Present'),
-- (2, 2, 1, 1, 1, '2026-03-20', 'Absent'),
-- (3, 1, 1, 2, 2, '2026-03-21', 'Late'),
-- (4, 2, 1, 2, 2, '2026-03-21', 'Present'),
-- (5, 3, 2, 1, 1, '2026-03-20', 'Present');


-- SHOW TABLES;

-- SELECT * FROM students;
-- SELECT * FROM attendance;

-- SELECT 
--     s.student_name,
--     c.class_name,
--     sub.subject_name,
--     t.teacher_name,
--     a.attendance_date,
--     a.status
-- FROM attendance a
-- JOIN students s ON a.student_id = s.student_id
-- JOIN classes c ON a.class_id = c.class_id
-- JOIN subjects sub ON a.subject_id = sub.subject_id
-- JOIN teachers t ON a.teacher_id = t.teacher_id;

-- SELECT 
--     sub.subject_name,
--     COUNT(*) AS total_records
-- FROM attendance a
-- JOIN subjects sub ON a.subject_id = sub.subject_id
-- GROUP BY sub.subject_name;

-- SELECT 
--     sub.subject_name,
--     COUNT(*) AS total_present
-- FROM attendance a
-- JOIN subjects sub ON a.subject_id = sub.subject_id
-- WHERE a.status = 'Present'
-- GROUP BY sub.subject_name;

-- SELECT 
--     s.student_name,
--     s.parent_name,
--     s.parent_phone,
--     (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS attendance_percent
-- FROM attendance a
-- JOIN students s ON a.student_id = s.student_id
-- GROUP BY s.student_id
-- HAVING attendance_percent < 75;

-- SELECT 
--     s.student_name,
--     a.attendance_date,
--     a.status
-- FROM attendance a
-- JOIN students s ON a.student_id = s.student_id
-- WHERE a.attendance_date = '2026-03-20';

-- SELECT 
--     c.class_name,
--     COUNT(*) AS total_records
-- FROM attendance a
-- JOIN classes c ON a.class_id = c.class_id
-- GROUP BY c.class_name;
