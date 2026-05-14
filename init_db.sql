-- Step 1: Create Database
CREATE DATABASE StudentManagementSystem1;
USE StudentManagementSystem1;

-- Step 2: Create Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    date_of_birth DATE,
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(255)
);

-- Step 3: Create Teachers Table
CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(100),
    subject VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100)
);

-- Step 4: Create Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    course_duration VARCHAR(50),
    fees DECIMAL(10,2)
);

-- Step 5: Create Enrollment Table
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Step 6: Create Attendance Table
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendance_date DATE,
    status VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- Step 7: Create Marks Table
CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject VARCHAR(50),
    marks_obtained INT,
    total_marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- Step 8: Insert Sample Data
INSERT INTO Students (first_name, last_name, gender, date_of_birth, email, phone, address)
VALUES ('Rahul', 'Kumar', 'Male', '2005-06-15', 'rahul@gmail.com', '9876543210', 'Hyderabad');

INSERT INTO Courses (course_name, course_duration, fees)
VALUES ('Python Programming', '6 Months', 15000);

-- Step 9: View Data
SELECT * FROM Students;
SELECT * FROM Courses;

-- Step 10: Update Student Record
UPDATE Students
SET phone = '9999999999'
WHERE student_id = 1;

-- Step 11: Delete Student Record
DELETE FROM Students
WHERE student_id = 1;

-- Step 12: Join Query Example
SELECT 
    Students.first_name,
    Courses.course_name
FROM Enrollment
JOIN Students ON Enrollment.student_id = Students.student_id
JOIN Courses ON Enrollment.course_id = Courses.course_id;

-- Step 13: Attendance Report
SELECT 
    student_id,
    COUNT(*) AS total_present
FROM Attendance
WHERE status = 'Present'
GROUP BY student_id;

-- Step 14: Marks Report
SELECT
    student_id,
    AVG(marks_obtained) AS average_marks
FROM Marks
GROUP BY student_id;
