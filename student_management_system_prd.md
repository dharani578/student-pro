# Student Management System – PRD (Product Requirements Document)

## 1. Project Overview

### Project Name

**Student Management System (SMS)**

### Objective

The Student Management System is used to manage student information such as:

* Student registration
* Course management
* Attendance
* Marks
* Fees
* Teacher details

The system stores all data using **SQL Database**.

---

# 2. Problem Statement

Schools and colleges often manage student data manually using papers or Excel sheets. This causes:

* Data duplication
* Difficulty in searching records
* Errors in attendance and marks
* Time-consuming report generation

The Student Management System solves these problems using SQL.

---

# 3. Goals

* Store student data securely
* Reduce manual work
* Generate reports quickly
* Manage attendance and marks efficiently
* Improve data accuracy

---

# 4. Users of the System

| User    | Role                         |
| ------- | ---------------------------- |
| Admin   | Manages entire system        |
| Teacher | Updates attendance and marks |
| Student | Views marks and attendance   |

---

# 5. Functional Requirements

## 5.1 Student Module

* Add student
* Update student
* Delete student
* Search student

## 5.2 Course Module

* Add courses
* Assign courses to students

## 5.3 Attendance Module

* Mark attendance
* View attendance reports

## 5.4 Marks Module

* Add marks
* Calculate grades

## 5.5 Fees Module

* Track fee payments

---

# 6. Non-Functional Requirements

* Fast database performance
* Secure login system
* Backup support
* Easy user interface

---

# 7. Database Design (SQL Tables)

---

# Step-by-Step SQL Process

---

# Step 1: Create Database

```sql
CREATE DATABASE StudentManagementSystem;
```

Use the database:

```sql
USE StudentManagementSystem;
```

---

# Step 2: Create Students Table

```sql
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
```

### Explanation

* `student_id` → Unique ID for each student
* `VARCHAR` → Stores text
* `DATE` → Stores birth date
* `PRIMARY KEY` → Unique identifier

---

# Step 3: Create Teachers Table

```sql
CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(100),
    subject VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100)
);
```

---

# Step 4: Create Courses Table

```sql
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    course_duration VARCHAR(50),
    fees DECIMAL(10,2)
);
```

---

# Step 5: Create Enrollment Table

This table connects students and courses.

```sql
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
```

### Explanation

* `FOREIGN KEY` connects tables
* One student can join many courses

---

# Step 6: Create Attendance Table

```sql
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendance_date DATE,
    status VARCHAR(10),

    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);
```

### Status Values

* Present
* Absent

---

# Step 7: Create Marks Table

```sql
CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject VARCHAR(50),
    marks_obtained INT,
    total_marks INT,

    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);
```

---

# Step 8: Insert Sample Data

## Insert Student

```sql
INSERT INTO Students 
(first_name, last_name, gender, date_of_birth, email, phone, address)
VALUES
('Rahul', 'Kumar', 'Male', '2005-06-15', 'rahul@gmail.com', '9876543210', 'Hyderabad');
```

---

## Insert Course

```sql
INSERT INTO Courses
(course_name, course_duration, fees)
VALUES
('Python Programming', '6 Months', 15000);
```

---

# Step 9: View Data

## Display Students

```sql
SELECT * FROM Students;
```

## Display Courses

```sql
SELECT * FROM Courses;
```

---

# Step 10: Update Student Record

```sql
UPDATE Students
SET phone = '9999999999'
WHERE student_id = 1;
```

---

# Step 11: Delete Student Record

```sql
DELETE FROM Students
WHERE student_id = 1;
```

---

# Step 12: Join Query Example

Display student names with enrolled courses.

```sql
SELECT 
    Students.first_name,
    Courses.course_name
FROM Enrollment
JOIN Students
ON Enrollment.student_id = Students.student_id
JOIN Courses
ON Enrollment.course_id = Courses.course_id;
```

---

# Step 13: Attendance Report

```sql
SELECT 
    student_id,
    COUNT(*) AS total_present
FROM Attendance
WHERE status = 'Present'
GROUP BY student_id;
```

---

# Step 14: Marks Report

```sql
SELECT
    student_id,
    AVG(marks_obtained) AS average_marks
FROM Marks
GROUP BY student_id;
```

---

# 8. ER Diagram Explanation

Main Relationships:

* One student → Many attendance records
* One student → Many marks
* Many students ↔ Many courses

---

# 9. System Workflow

## Admin Flow

1. Login
2. Add teachers
3. Add students
4. Create courses

## Teacher Flow

1. Login
2. Mark attendance
3. Update marks

## Student Flow

1. Login
2. View attendance
3. View marks

---

# 10. Future Enhancements

* Mobile application
* Online fee payment
* SMS notifications
* AI-based performance analysis

---

# 11. Advantages of Using SQL

* Easy data management
* Faster queries
* Data security
* Relationships between tables
* Easy report generation

---

# 12. Conclusion

The Student Management System using SQL helps educational institutions manage student data efficiently. Using SQL tables, relationships, and queries, the system becomes fast, accurate, and secure.
