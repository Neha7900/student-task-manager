
-- ==========================================
-- STUDENT TASK MANAGER DATABASE
-- ==========================================

CREATE DATABASE IF NOT EXISTS student_task_manager;

USE student_task_manager;


-- ==========================================
-- 1. STUDENTS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS students
(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20),
    mobile_number VARCHAR(50),
    email VARCHAR(100),
    course_name VARCHAR(100),
    admission_date DATE
);


-- ==========================================
-- INSERT STUDENT RECORDS
-- ==========================================

INSERT INTO students
(first_name, last_name, gender, mobile_number, email, course_name, admission_date)
VALUES
('Rahul', 'Patil', 'Male', '9877775645', 'rahul@test.com', 'Python', CURDATE()),
('Ayush', 'Chougale', 'Male', '9877775645', 'ayu@test.com', 'Python', CURDATE()),
('Neha', 'Patil', 'Female', '9877775645', 'neha@test.com', 'Python', CURDATE()),
('Prathamesh', 'Kadam', 'Male', '9877775645', 'pratham@test.com', 'Python', CURDATE()),
('Aditya', 'Kenavde', 'Male', '12651525522', 'adi@test.com', 'Python', CURDATE());


-- ==========================================
-- 2. ATTENDANCE TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS attendance
(
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    attendance_status VARCHAR(20) NOT NULL,
    remark TEXT,

    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
    ON DELETE CASCADE
);


-- ==========================================
-- INSERT ATTENDANCE RECORDS
-- ==========================================

INSERT INTO attendance
(student_id, attendance_date, attendance_status, remark)
VALUES
(1, CURDATE(), 'Present', 'On Time'),
(2, CURDATE(), 'Present', 'On Time'),
(3, CURDATE(), 'Present', 'On Time'),
(4, CURDATE(), 'Leave', 'Medical Leave'),
(5, CURDATE(), 'Present', 'On Time');


-- ==========================================
-- 3. TASKS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS tasks
(
    task_id INT PRIMARY KEY AUTO_INCREMENT,
    task_name VARCHAR(100) NOT NULL,
    due_date DATE,
    maximum_marks INT NOT NULL DEFAULT 100,
    task_description TEXT
);


-- ==========================================
-- INSERT SAMPLE TASKS
-- ==========================================

INSERT INTO tasks
(task_name, due_date, maximum_marks, task_description)
VALUES
('Python Assignment 1', DATE_ADD(CURDATE(), INTERVAL 7 DAY), 100, 'Basic Python programming assignment'),
('HTML Assignment', DATE_ADD(CURDATE(), INTERVAL 10 DAY), 50, 'Create a basic webpage using HTML'),
('Database Assignment', DATE_ADD(CURDATE(), INTERVAL 15 DAY), 100, 'SQL queries and database operations');


-- ==========================================
-- 4. STUDENT TASKS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    task_id INT NOT NULL,
    marks_obtained INT,
    submission_date DATE,
    submission_status VARCHAR(50),
    remarks TEXT,

    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
    ON DELETE CASCADE,

    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
    ON DELETE CASCADE
);


-- ==========================================
-- INSERT SAMPLE STUDENT TASK RECORDS
-- ==========================================

INSERT INTO student_tasks
(student_id, task_id, marks_obtained, submission_date, submission_status, remarks)
VALUES
(1, 1, 85, CURDATE(), 'Submitted', 'Good work'),
(2, 1, 94, CURDATE(), 'Submitted', 'Good work'),
(3, 1, 95, CURDATE(), 'Submitted', 'Excellent work'),
(4, 2, 40, CURDATE(), 'Submitted', 'Good'),
(5, 2,56, CURDATE(), 'Pending', 'Pending submission');


-- ==========================================
-- DISPLAY TABLES
-- ==========================================

SHOW TABLES;


-- ==========================================
-- DISPLAY STUDENTS
-- ==========================================

SELECT * FROM students;
SELECT * FROM attendance;



-- ==========================================
-- DISPLAY ATTENDANCE
-- ==========================================

SELECT
    a.attendance_id,
    a.student_id,
    s.first_name,
    s.last_name,
    s.course_name,
    a.attendance_date,
    a.attendance_status,
    a.remark
FROM attendance a
JOIN students s
ON a.student_id = s.student_id
ORDER BY a.attendance_date DESC;


-- ==========================================
-- DISPLAY TASKS
-- ==========================================

SELECT * FROM tasks;


-- ==========================================
-- DISPLAY STUDENT TASKS
-- ==========================================

SELECT
    st.student_task_id,
    s.first_name,
    s.last_name,
    t.task_name,
    t.maximum_marks,
    st.marks_obtained,
    st.submission_date,
    st.submission_status,
    st.remarks
FROM student_tasks st
JOIN students s
ON st.student_id = s.student_id
JOIN tasks t
ON st.task_id = t.task_id;

DESCRIBE students;

SHOW TABLES;

CREATE TABLE users
(
    users_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password VARCHAR(100),
    full_name VARCHAR(200)
);

INSERT INTO users
(
    username,
    password,
    full_name
)
VALUES
('neha', 'neha123', 'Neha patil');

INSERT INTO users
(
    username,
    password,
    full_name
)
VALUES
('prathamesh', 'prathamesh123', 'Prathamesh Kadam');


SELECT * FROM users;
USE student_task_manager;

ALTER TABLE attendance
CHANGE COLUMN remark remarks TEXT;
