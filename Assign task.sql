CREATE DATABASE IF NOT EXISTS LMaS_DB;
USE LMaS_DB;

-- 1. Students
CREATE TABLE Students (
 student_id INT PRIMARY KEY,
 first_name VARCHAR(50),
 last_name VARCHAR(50),
 email VARCHAR(100),
 registration_date DATE,
 country VARCHAR(50)
);

-- 2. Instructors
CREATE TABLE Instructors (
 instructor_id INT PRIMARY KEY,
 instructor_name VARCHAR(100),
 specialization VARCHAR(100),
 joining_date DATE
);

-- 3. Courses
CREATE TABLE Courses (
 course_id INT PRIMARY KEY,
 course_name VARCHAR(100),
 category VARCHAR(50),
 course_fee DECIMAL(10,2),
 instructor_id INT,
 FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

-- 4. Enrollments
CREATE TABLE Enrollments (
 enrollment_id INT PRIMARY KEY,
 student_id INT,
 course_id INT,
 enrollment_date DATE,
 completion_status VARCHAR(20),
 FOREIGN KEY (student_id) REFERENCES Students(student_id),
 FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 5. Assignments
CREATE TABLE Assignments (
 assignment_id INT PRIMARY KEY,
 course_id INT,
 assignment_title VARCHAR(100),
 max_marks INT,
 due_date DATE,
 FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 6. Assignment_Submissions
CREATE TABLE Assignment_Submissions (
 submission_id INT PRIMARY KEY,
 assignment_id INT,
 student_id INT,
 marks_obtained INT,
 submission_date DATE,
 FOREIGN KEY (assignment_id) REFERENCES Assignments(assignment_id),
 FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- 7. Payments
CREATE TABLE Payments (
 payment_id INT PRIMARY KEY,
 student_id INT,
 amount_paid DECIMAL(10,2),
 payment_date DATE,
 payment_method VARCHAR(20),
 FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students (student_id, first_name, last_name, email, registration_date, country) VALUES
(1, 'Aarav', 'Sharma', 'aarav.sharma@lms.np', '2024-01-10', 'Nepal'),
(2, 'Binita', 'Thapa', 'binita.thapa@lms.np', '2024-01-12', 'Nepal'),
(3, 'Chiranjibi', 'Adhikari', 'chiranjibi.a@lms.np', '2024-01-15', 'Nepal'),
(4, 'Deepika', 'Gurung', 'deepika.g@lms.np', '2024-01-18', 'Nepal'),
(5, 'Eshan', 'Karki', 'eshan.karki@lms.np', '2024-01-20', 'Nepal'),
(6, 'Fulmaya', 'Tamang', 'fulmaya.t@lms.np', '2024-01-22', 'Nepal'),
(7, 'Gaurav', 'Bhattarai', 'gaurav.b@lms.np', '2024-01-25', 'Nepal'),
(8, 'Himal', 'Poudel', 'himal.poudel@lms.np', '2024-02-01', 'Nepal'),
(9, 'Ishani', 'Rai', 'ishani.rai@lms.np', '2024-02-05', 'Nepal'),
(10, 'Janak', 'Khadka', 'janak.khadka@lms.np', '2024-02-08', 'Nepal'),
(11, 'Kritika', 'Shrestha', 'kritika.s@lms.np', '2024-02-10', 'Nepal'),
(12, 'Laxman', 'Basnet', 'laxman.basnet@lms.np', '2024-02-12', 'Nepal'),
(13, 'Manisha', 'Magar', 'manisha.magar@lms.np', '2024-02-15', 'Nepal'),
(14, 'Nabin', 'Dhakal', 'nabin.dhakal@lms.np', '2024-02-18', 'Nepal'),
(15, 'Om', 'Sapkota', 'om.sapkota@lms.np', '2024-02-20', 'Nepal'),
(16, 'Pooja', 'Lama', 'pooja.lama@lms.np', '2024-02-22', 'Nepal'),
(17, 'Rajesh', 'Pandey', 'rajesh.pandey@lms.np', '2024-02-25', 'Nepal'),
(18, 'Sita', 'Dahal', 'sita.dahal@lms.np', '2024-03-01', 'Nepal'),
(19, 'Sujan', 'Ghimire', 'sujan.ghimire@lms.np', '2024-03-05', 'Nepal'),
(20, 'Usha', 'Bhandari', 'usha.bhandari@lms.np', '2024-03-08', 'Nepal'),
(21, 'Bishal', 'Rana', 'bishal.rana@lms.np', '2024-03-10', 'Nepal'),
(22, 'Anjali', 'Malla', 'anjali.malla@lms.np', '2024-03-12', 'Nepal');


INSERT INTO Instructors (instructor_id, instructor_name, specialization, joining_date) VALUES
(1, 'Dr. Ram Baran Yadav', 'Information Technology', '2020-01-05'),
(2, 'Prof. Sushma Koirala', 'Web Technologies', '2020-02-10'),
(3, 'Mr. Prachanda Shrestha', 'Data Science', '2020-03-15'),
(4, 'Ms. Bidya Devi Bhandari', 'Digital Marketing', '2020-04-20'),
(5, 'Dr. Khadga Prasad Oli', 'Python Programming', '2020-05-25'),
(6, 'Mr. Sher Bahadur Deuba', 'Graphic Design', '2020-06-30'),
(7, 'Ms. Onsari Gharti', 'Cyber Security', '2020-07-05'),
(8, 'Mr. Upendra Yadav', 'Mobile Development', '2020-08-10'),
(9, 'Mr. Gagan Thapa', 'Cloud Architecture', '2021-01-15');


INSERT INTO Courses (course_id, course_name, category, course_fee, instructor_id) VALUES
(1, 'Introduction to IT', 'Technology', 5000.00, 1),
(2, 'Web Development', 'Technology', 8000.00, 2),
(3, 'Data Science Basics', 'Data', 12000.00, 3),
(4, 'Digital Marketing', 'Business', 6000.00, 4),
(5, 'Advanced Python', 'Programming', 15000.00, 5),
(6, 'Graphic Design', 'Design', 7000.00, 6),
(7, 'Cyber Security', 'Security', 10000.00, 7),
(8, 'Mobile App Dev', 'Technology', 9000.00, 8),
(9, 'Cloud Computing', 'Technology', 11000.00, 1),
(10, 'Machine Learning', 'Data', 14000.00, 2),
(11, 'UI/UX Design', 'Design', 8500.00, 3),
(12, 'Blockchain Basics', 'Technology', 13000.00, 4),
(13, 'Database Management', 'Technology', 7500.00, 5),
(14, 'Network Administration', 'Technology', 6500.00, 6),
(15, 'Tourism Management in Nepal', 'Business', 9500.00, 7);


INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date, completion_status) VALUES
(1, 1, 1, '2024-02-01', 'Completed'), (2, 2, 1, '2024-02-02', 'Completed'), (3, 3, 2, '2024-02-03', 'Completed'),
(4, 4, 2, '2024-02-04', 'Completed'), (5, 5, 3, '2024-02-05', 'In Progress'), (6, 6, 3, '2024-02-06', 'In Progress'),
(7, 7, 4, '2024-02-07', 'Completed'), (8, 8, 4, '2024-02-08', 'Completed'), (9, 9, 5, '2024-02-09', 'In Progress'),
(10, 10, 5, '2024-02-10', 'In Progress'), (11, 11, 6, '2024-02-11', 'Completed'), (12, 12, 6, '2024-02-12', 'Completed'),
(13, 13, 7, '2024-02-13', 'In Progress'), (14, 14, 7, '2024-02-14', 'In Progress'), (15, 15, 8, '2024-02-15', 'Completed'),
(16, 16, 8, '2024-02-16', 'Completed'), (17, 17, 9, '2024-02-17', 'In Progress'), (18, 18, 9, '2024-02-18', 'In Progress'),
(19, 19, 10, '2024-02-19', 'Completed'), (20, 20, 10, '2024-02-20', 'Completed'), (21, 21, 11, '2024-02-21', 'In Progress'),
(22, 22, 11, '2024-02-22', 'In Progress'), (23, 1, 12, '2024-02-23', 'Completed'), (24, 2, 12, '2024-02-24', 'Completed'),
(25, 3, 13, '2024-02-25', 'In Progress'), (26, 4, 13, '2024-02-26', 'In Progress'), (27, 5, 14, '2024-02-27', 'Completed'),
(28, 6, 14, '2024-02-28', 'Completed'), (29, 7, 1, '2024-03-01', 'In Progress'), (30, 8, 2, '2024-03-02', 'In Progress'),
(31, 9, 3, '2024-03-03', 'Completed'), (32, 10, 4, '2024-03-04', 'Completed'), (33, 11, 5, '2024-03-05', 'In Progress'),
(34, 12, 6, '2024-03-06', 'In Progress'), (35, 13, 7, '2024-03-07', 'Completed'), (36, 14, 8, '2024-03-08', 'Completed'),
(37, 15, 9, '2024-03-09', 'In Progress'), (38, 16, 10, '2024-03-10', 'In Progress'), (39, 17, 11, '2024-03-11', 'Completed'),
(40, 18, 12, '2024-03-12', 'Completed'), (41, 19, 13, '2024-03-13', 'In Progress'), (42, 20, 14, '2024-03-14', 'In Progress'),
(43, 21, 1, '2024-03-15', 'Completed'), (44, 22, 2, '2024-03-16', 'Completed'), (45, 1, 3, '2024-03-17', 'In Progress'),
(46, 2, 4, '2024-03-18', 'In Progress'), (47, 3, 5, '2024-03-19', 'Completed'), (48, 4, 6, '2024-03-20', 'Completed'),
(49, 5, 7, '2024-03-21', 'In Progress'), (50, 6, 8, '2024-03-22', 'In Progress'), (51, 7, 9, '2024-03-23', 'Completed'),
(52, 8, 10, '2024-03-24', 'Completed'), (53, 9, 11, '2024-03-25', 'In Progress'), (54, 10, 12, '2024-03-26', 'In Progress'),
(55, 11, 13, '2024-03-27', 'Completed');


INSERT INTO Assignments (assignment_id, course_id, assignment_title, max_marks, due_date) VALUES
(1, 1, 'IT Fundamentals Quiz', 50, '2024-03-01'), (2, 1, 'Hardware Identification', 50, '2024-03-15'),
(3, 2, 'HTML/CSS Layout', 100, '2024-03-05'), (4, 2, 'JavaScript Basics', 100, '2024-03-20'),
(5, 3, 'Data Cleaning Task', 80, '2024-03-10'), (6, 3, 'Pandas DataFrame', 80, '2024-03-25'),
(7, 4, 'SEO Audit', 60, '2024-03-12'), (8, 4, 'Social Media Plan', 60, '2024-03-28'),
(9, 5, 'Python OOP', 100, '2024-03-15'), (10, 5, 'Django Project', 100, '2024-04-01'),
(11, 6, 'Logo Design', 70, '2024-03-18'), (12, 6, 'Poster Creation', 70, '2024-04-05'),
(13, 7, 'Network Security Basics', 90, '2024-03-20'), (14, 7, 'Cryptography Quiz', 90, '2024-04-10'),
(15, 8, 'Flutter UI', 100, '2024-03-22'), (16, 8, 'API Integration', 100, '2024-04-15'),
(17, 9, 'AWS EC2 Setup', 80, '2024-03-25'), (18, 9, 'S3 Bucket Config', 80, '2024-04-20'),
(19, 10, 'Linear Regression', 100, '2024-03-28'), (20, 10, 'Neural Networks Intro', 100, '2024-04-25'),
(21, 11, 'Wireframing', 75, '2024-04-01'), (22, 11, 'Prototyping', 75, '2024-04-30'),
(23, 12, 'Smart Contract Basics', 90, '2024-04-05'), (24, 12, 'Crypto Wallet Setup', 90, '2024-05-05'),
(25, 13, 'SQL Queries', 85, '2024-04-08'), (26, 13, 'Normalization', 85, '2024-05-10'),
(27, 14, 'Subnetting', 70, '2024-04-10'), (28, 14, 'Router Config', 70, '2024-05-15'),
(29, 15, 'Tourism Plan Nepal', 100, '2024-04-12'), (30, 15, 'Hospitality Management', 100, '2024-05-20');


INSERT INTO Assignment_Submissions (submission_id, assignment_id, student_id, marks_obtained, submission_date) VALUES
(1, 1, 1, 45, '2024-02-28'), (2, 1, 2, 48, '2024-02-28'), (3, 2, 1, 40, '2024-03-14'), (4, 2, 2, 42, '2024-03-14'),
(5, 3, 3, 85, '2024-03-04'), (6, 3, 4, 90, '2024-03-04'), (7, 4, 3, 80, '2024-03-19'), (8, 4, 4, 88, '2024-03-19'),
(9, 5, 5, 70, '2024-03-09'), (10, 5, 6, 75, '2024-03-09'), (11, 6, 5, 65, '2024-03-24'), (12, 6, 6, 72, '2024-03-24'),
(13, 7, 7, 55, '2024-03-11'), (14, 7, 8, 58, '2024-03-11'), (15, 8, 7, 50, '2024-03-27'), (16, 8, 8, 52, '2024-03-27'),
(17, 9, 9, 90, '2024-03-14'), (18, 9, 10, 85, '2024-03-14'), (19, 10, 9, 88, '2024-03-31'), (20, 10, 10, 92, '2024-03-31'),
(21, 11, 11, 65, '2024-03-17'), (22, 11, 12, 68, '2024-03-17'), (23, 12, 11, 60, '2024-04-04'), (24, 12, 12, 62, '2024-04-04'),
(25, 13, 13, 80, '2024-03-19'), (26, 13, 14, 82, '2024-03-19'), (27, 14, 13, 75, '2024-04-09'), (28, 14, 14, 78, '2024-04-09'),
(29, 15, 15, 95, '2024-03-21'), (30, 15, 16, 90, '2024-03-21'), (31, 16, 15, 85, '2024-04-14'), (32, 16, 16, 88, '2024-04-14'),
(33, 17, 17, 70, '2024-03-24'), (34, 17, 18, 72, '2024-03-24'), (35, 18, 17, 65, '2024-04-19'), (36, 18, 18, 68, '2024-04-19'),
(37, 19, 19, 85, '2024-03-27'), (38, 19, 20, 88, '2024-03-27'), (39, 20, 19, 80, '2024-04-24'), (40, 20, 20, 82, '2024-04-24'),
(41, 21, 21, 65, '2024-03-31'), (42, 21, 22, 68, '2024-03-31'), (43, 22, 21, 60, '2024-04-29'), (44, 22, 22, 62, '2024-04-29'),
(45, 23, 1, 80, '2024-04-04'), (46, 23, 2, 82, '2024-04-04'), (47, 24, 1, 75, '2024-05-04'), (48, 24, 2, 78, '2024-05-04'),
(49, 25, 3, 75, '2024-04-07'), (50, 25, 4, 78, '2024-04-07'), (51, 26, 3, 70, '2024-05-09'), (52, 26, 4, 72, '2024-05-09'),
(53, 27, 5, 60, '2024-04-09'), (54, 27, 6, 62, '2024-04-09'), (55, 28, 5, 55, '2024-05-14'), (56, 28, 6, 58, '2024-05-14'),
(57, 1, 7, 46, '2024-02-29'), (58, 2, 7, 41, '2024-03-15'), (59, 3, 8, 88, '2024-03-05'), (60, 4, 8, 82, '2024-03-20'),
(61, 5, 9, 72, '2024-03-10'), (62, 6, 9, 68, '2024-03-25'), (63, 7, 10, 56, '2024-03-12'), (64, 8, 10, 54, '2024-03-28'),
(65, 9, 11, 92, '2024-03-15'), (66, 10, 11, 86, '2024-04-01'), (67, 11, 12, 66, '2024-03-18'), (68, 12, 12, 64, '2024-04-05'),
(69, 13, 13, 84, '2024-03-20'), (70, 14, 13, 76, '2024-04-10'), (71, 15, 14, 96, '2024-03-22'), (72, 16, 14, 89, '2024-04-15'),
(73, 17, 15, 74, '2024-03-25'), (74, 18, 15, 66, '2024-04-20'), (75, 19, 16, 86, '2024-03-28'), (76, 20, 16, 84, '2024-04-25'),
(77, 21, 17, 69, '2024-04-01'), (78, 22, 17, 61, '2024-04-30'), (79, 23, 18, 81, '2024-04-05'), (80, 24, 18, 79, '2024-05-05'),
(81, 25, 19, 76, '2024-04-08'), (82, 26, 19, 71, '2024-05-10'), (83, 27, 20, 64, '2024-04-10'), (84, 28, 20, 59, '2024-05-15'),
(85, 1, 21, 47, '2024-02-28');


INSERT INTO Payments (payment_id, student_id, amount_paid, payment_date, payment_method) VALUES
(1, 1, 5000.00, '2024-02-01', 'eSewa'), (2, 2, 5000.00, '2024-02-02', 'Khalti'), (3, 3, 8000.00, '2024-02-03', 'ConnectIPS'),
(4, 4, 8000.00, '2024-02-04', 'Bank Transfer'), (5, 5, 12000.00, '2024-02-05', 'eSewa'), (6, 6, 12000.00, '2024-02-06', 'Khalti'),
(7, 7, 6000.00, '2024-02-07', 'ConnectIPS'), (8, 8, 6000.00, '2024-02-08', 'Bank Transfer'), (9, 9, 15000.00, '2024-02-09', 'eSewa'),
(10, 10, 15000.00, '2024-02-10', 'Khalti'), (11, 11, 7000.00, '2024-02-11', 'ConnectIPS'), (12, 12, 7000.00, '2024-02-12', 'Bank Transfer'),
(13, 13, 10000.00, '2024-02-13', 'eSewa'), (14, 14, 10000.00, '2024-02-14', 'Khalti'), (15, 15, 9000.00, '2024-02-15', 'ConnectIPS'),
(16, 16, 9000.00, '2024-02-16', 'Bank Transfer'), (17, 17, 11000.00, '2024-02-17', 'eSewa'), (18, 18, 11000.00, '2024-02-18', 'Khalti'),
(19, 19, 14000.00, '2024-02-19', 'ConnectIPS'), (20, 20, 14000.00, '2024-02-20', 'Bank Transfer'), (21, 21, 8500.00, '2024-02-21', 'eSewa'),
(22, 22, 8500.00, '2024-02-22', 'Khalti'), (23, 1, 13000.00, '2024-02-23', 'ConnectIPS'), (24, 2, 13000.00, '2024-02-24', 'Bank Transfer'),
(25, 3, 7500.00, '2024-02-25', 'eSewa'), (26, 4, 7500.00, '2024-02-26', 'Khalti'), (27, 5, 6500.00, '2024-02-27', 'ConnectIPS'),
(28, 6, 6500.00, '2024-02-28', 'Bank Transfer'), (29, 7, 5000.00, '2024-03-01', 'eSewa'), (30, 8, 8000.00, '2024-03-02', 'Khalti'),
(31, 9, 12000.00, '2024-03-03', 'ConnectIPS'), (32, 10, 6000.00, '2024-03-04', 'Bank Transfer'), (33, 11, 15000.00, '2024-03-05', 'eSewa'),
(34, 12, 7000.00, '2024-03-06', 'Khalti'), (35, 13, 10000.00, '2024-03-07', 'ConnectIPS'), (36, 14, 9000.00, '2024-03-08', 'Bank Transfer'),
(37, 15, 11000.00, '2024-03-09', 'eSewa'), (38, 16, 14000.00, '2024-03-10', 'Khalti'), (39, 17, 8500.00, '2024-03-11', 'ConnectIPS'),
(40, 18, 13000.00, '2024-03-12', 'Bank Transfer'), (41, 19, 7500.00, '2024-03-13', 'eSewa'), (42, 20, 6500.00, '2024-03-14', 'Khalti'),
(43, 21, 5000.00, '2024-03-15', 'ConnectIPS'), (44, 22, 8000.00, '2024-03-16', 'Bank Transfer'), (45, 1, 2000.00, '2024-03-17', 'eSewa');


SELECT * FROM Students 
WHERE student_id IN (
    SELECT student_id FROM Payments 
    WHERE amount_paid > (SELECT AVG(amount_paid) FROM Payments)
);


SELECT * FROM Courses 
WHERE course_fee > (SELECT AVG(course_fee) FROM Courses);


SELECT * FROM Instructors 
WHERE instructor_id IN (
    SELECT instructor_id FROM Courses 
    WHERE course_fee = (SELECT MAX(course_fee) FROM Courses)
);


SELECT * FROM Students 
WHERE student_id IN (
    SELECT student_id FROM Enrollments 
    WHERE course_id = (
        SELECT course_id FROM Courses 
        WHERE course_fee = (SELECT MAX(course_fee) FROM Courses)
    )
);


SELECT * FROM Assignments 
WHERE max_marks > (SELECT AVG(max_marks) FROM Assignments);


SELECT * FROM Students 
WHERE student_id IN (SELECT student_id FROM Assignment_Submissions);


SELECT * FROM Students 
WHERE student_id NOT IN (SELECT student_id FROM Assignment_Submissions);


SELECT * FROM Courses 
WHERE course_id IN (SELECT course_id FROM Enrollments);


SELECT * FROM Courses 
WHERE course_id NOT IN (SELECT course_id FROM Enrollments);


SELECT * FROM Instructors 
WHERE instructor_id NOT IN (SELECT instructor_id FROM Courses);


SELECT s.student_id, s.first_name, s.last_name 
FROM Students s
WHERE (SELECT SUM(p.amount_paid) FROM Payments p WHERE p.student_id = s.student_id) > 
      (SELECT AVG(total_paid) FROM (SELECT SUM(amount_paid) AS total_paid FROM Payments GROUP BY student_id) AS avg_table);