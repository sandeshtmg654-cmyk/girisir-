CREATE DATABASE LMS_DB;
USE LMS_DB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    registration_date DATE,
    country VARCHAR(50)
);

INSERT INTO Students VALUES
(1, 'Aayush', 'Adhikari', 'aayush.adhikari@mail.com', '2026-01-10', 'Nepal'),
(2, 'Bina', 'Shrestha', 'bina.shrestha@mail.com', '2026-01-12', 'Nepal'),
(3, 'Chiran', 'Thapa', 'chiran.thapa@mail.com', '2026-01-15', 'Nepal'),
(4, 'Deepa', 'Pokhrel', 'deepa.pokhrel@mail.com', '2026-01-18', 'Nepal'),
(5, 'Amit', 'Sharma', 'amit.sharma@mail.in', '2026-01-20', 'India'),
(6, 'Rahul', 'Verma', 'rahul.v@mail.in', '2026-01-22', 'India'),
(7, 'Priya', 'Patel', 'priya.patel@mail.in', '2026-01-25', 'India'),
(8, 'Anisur', 'Rahman', 'anisur.r@mail.bd', '2026-01-28', 'Bangladesh'),
(9, 'Fatima', 'Ahmed', 'fatima.a@mail.bd', '2026-02-01', 'Bangladesh'),
(10, 'Tenzin', 'Dorji', 'tenzin.d@mail.bt', '2026-02-03', 'Bhutan'),
(11, 'Laxmi', 'Acharya', 'laxmi.acharya@mail.com', '2026-02-05', 'Nepal'),
(12, 'Manish', 'Basnet', 'manish.basnet@mail.com', '2026-02-08', 'Nepal'),
(13, 'Niranjan', 'Bhattarai', 'niranjan.b@mail.com', '2026-02-10', 'Nepal'),
(14, 'Chaminda', 'Silva', 'chaminda.s@mail.lk', '2026-02-12', 'Sri Lanka'),
(15, 'Pooja', 'Sharma', 'pooja.sharma@mail.com', '2026-02-15', 'Nepal'),
(16, 'Ramesh', 'Poudel', 'ramesh.poudel@mail.com', '2026-02-18', 'Nepal'),
(17, 'Sita', 'Tamang', 'sita.tamang@mail.com', '2026-02-20', 'Nepal'),
(18, 'Ibrahim', 'Nasir', 'ibrahim.n@mail.mv', '2026-02-22', 'Maldives'),
(19, 'Umesh', 'Maharjan', 'umesh.m@mail.com', '2026-02-25', 'Nepal'),
(20, 'Vivek', 'Khadka', 'vivek.khadka@mail.com', '2026-02-28', 'Nepal');



CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(100),
    specialization VARCHAR(100),
    joining_date DATE
);

INSERT INTO Instructors VALUES
(1, 'Dr. Ram Prasad Devkota', 'Computer Science', '2025-01-01'),
(2, 'Prof. Sita Devi Bhatta', 'Mathematics', '2025-01-15'),
(3, 'Er. Sandesh Shrestha', 'Software Engineering', '2025-02-01'),
(4, 'Dr. Binod Upadhaya', 'Physics', '2025-02-15'),
(5, 'Sunita Rajbhandari', 'Chemistry', '2025-03-01'),
(6, 'Er. Prakash Neupane', 'Network Security', '2025-03-15'),
(7, 'Dr. Anjana Shakya', 'Distributed Systems', '2025-04-01'),
(8, 'Yam Bahadur Thapa', 'General Education', '2025-05-01');


CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    category VARCHAR(50),
    course_fee DECIMAL(10,2),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 'Data Science', 15000.00, 1),
(102, 'Advanced Python', 'Programming', 25000.00, 1),
(103, 'Discrete Mathematics', 'Math', 12000.00, 2),
(104, 'Calculus I', 'Math', 14000.00, 2),
(105, 'Data Structures & Algorithms', 'Computer Science', 30000.00, 3),
(106, 'Web Development BootCamp', 'Programming', 45000.00, 3),
(107, 'Classical Mechanics', 'Physics', 18000.00, 4),
(108, 'Quantum Physics 101', 'Physics', 50000.00, 4),
(109, 'Organic Chemistry', 'Chemistry', 16000.00, 5),
(110, 'Distributed Databases', 'Data Science', 35000.00, 7),
(111, 'Machine Learning Basics', 'Data Science', 28000.00, 1),
(112, 'Java Programming', 'Programming', 22000.00, 3),
(113, 'Linear Algebra', 'Math', 11000.00, 2),
(114, 'Thermodynamics', 'Physics', 19000.00, 4),
(115, 'Empty Course Spec', 'Data Science', 8000.00, 1);


CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    completion_status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2026-01-15', 'Completed'), (2, 1, 102, '2026-01-16', 'In Progress'),
(3, 2, 101, '2026-01-15', 'Completed'), (4, 2, 105, '2026-01-20', 'In Progress'),
(5, 3, 103, '2026-01-18', 'Completed'), (6, 3, 104, '2026-01-22', 'In Progress'),
(7, 4, 106, '2026-01-20', 'In Progress'), (8, 4, 108, '2026-01-25', 'In Progress'),
(9, 5, 105, '2026-01-22', 'Completed'), (10, 5, 110, '2026-01-28', 'In Progress'),
(11, 6, 101, '2026-01-24', 'Completed'), (12, 6, 106, '2026-02-01', 'In Progress'),
(13, 7, 102, '2026-01-26', 'Completed'), (14, 7, 111, '2026-02-02', 'In Progress'),
(15, 8, 103, '2026-01-29', 'Completed'), (16, 8, 113, '2026-02-05', 'In Progress'),
(17, 9, 107, '2026-02-02', 'Completed'), (18, 9, 114, '2026-02-08', 'In Progress'),
(19, 10, 108, '2026-02-05', 'Completed'), (20, 10, 101, '2026-02-10', 'In Progress'),
(21, 11, 109, '2026-02-06', 'Completed'), (22, 11, 112, '2026-02-12', 'In Progress'),
(23, 12, 106, '2026-02-10', 'In Progress'), (24, 12, 110, '2026-02-15', 'In Progress'),
(25, 13, 101, '2026-02-11', 'Completed'), (26, 13, 105, '2026-02-18', 'In Progress'),
(27, 14, 102, '2026-02-14', 'Completed'), (28, 14, 111, '2026-02-20', 'In Progress'),
(29, 15, 103, '2026-02-16', 'Completed'), (30, 15, 104, '2026-02-22', 'In Progress'),
(31, 16, 107, '2026-02-20', 'Completed'), (32, 16, 108, '2026-02-25', 'In Progress'),
(33, 17, 109, '2026-02-22', 'Completed'), (34, 17, 114, '2026-02-28', 'In Progress'),
(35, 18, 105, '2026-02-24', 'Completed'), (36, 18, 106, '2026-03-01', 'In Progress'),
(37, 19, 101, '2026-02-26', 'Completed'), (38, 19, 108, '2026-03-02', 'In Progress'),
(39, 20, 102, '2026-02-28', 'Completed'), (40, 20, 112, '2026-03-05', 'In Progress'),
(41, 1, 111, '2026-03-01', 'In Progress'), (42, 2, 112, '2026-03-02', 'In Progress'),
(43, 3, 113, '2026-03-03', 'In Progress'), (44, 4, 114, '2026-03-04', 'In Progress'),
(45, 5, 101, '2026-03-05', 'In Progress'), (46, 6, 102, '2026-03-06', 'In Progress'),
(47, 7, 103, '2026-03-07', 'In Progress'), (48, 8, 104, '2026-03-08', 'In Progress'),
(49, 9, 105, '2026-03-09', 'In Progress'), (50, 10, 106, '2026-03-10', 'In Progress');


CREATE TABLE Assignments (
    assignment_id INT PRIMARY KEY,
    course_id INT,
    assignment_title VARCHAR(100),
    max_marks INT,
    due_date DATE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Assignments VALUES
(1, 101, 'SQL Basics Quiz', 50, '2026-02-01'), (2, 101, 'Joins and Subqueries', 100, '2026-02-15'),
(3, 102, 'Python Lists & Dicts', 50, '2026-02-05'), (4, 102, 'OOP in Python', 100, '2026-02-20'),
(5, 103, 'Sets & Logic', 60, '2026-02-02'), (6, 103, 'Graph Theory Basics', 100, '2026-02-18'),
(7, 104, 'Limits & Continuity', 50, '2026-02-10'), (8, 104, 'Derivatives HW', 100, '2026-02-25'),
(9, 105, 'Arrays & Linked Lists', 100, '2026-02-12'), (10, 105, 'Trees & Graphs Project', 150, '2026-03-01'),
(11, 106, 'HTML/CSS Portfolio', 100, '2026-02-15'), (12, 106, 'JavaScript Game', 150, '2026-03-05'),
(13, 107, 'Vectors & Kinematics', 50, '2026-02-10'), (14, 107, 'Newtons Laws Essay', 100, '2026-02-28'),
(15, 108, 'Wave-Particle Duality', 100, '2026-02-20'), (16, 108, 'Schrodinger Equation', 200, '2026-03-10'),
(17, 109, 'Alkanes Structures', 50, '2026-02-15'), (18, 109, 'Stereochemistry Lab', 100, '2026-03-02'),
(19, 110, 'Sharding Systems Architecture', 100, '2026-02-25'), (20, 110, 'CAP Theorem Paper', 100, '2026-03-12'),
(21, 111, 'Linear Regression Task', 100, '2026-02-20'), (22, 112, 'Java Syntax Basics', 50, '2026-02-22'),
(23, 113, 'Matrix Determinants', 50, '2026-02-20'), (24, 114, 'Laws of Thermo HW', 100, '2026-03-01'),
(25, 101, 'Final SQL Exam', 200, '2026-03-05'), (26, 102, 'Final Python Project', 200, '2026-03-10'),
(27, 103, 'Final Math Exam', 150, '2026-03-02'), (28, 105, 'Algorithm Performance Lab', 100, '2026-03-08'),
(29, 106, 'React App Deploy', 200, '2026-03-15'), (30, 107, 'Final Physics Exam', 150, '2026-03-05');


CREATE TABLE Assignment_Submissions (
    submission_id INT PRIMARY KEY,
    assignment_id INT,
    student_id INT,
    marks_obtained INT,
    submission_date DATE,
    FOREIGN KEY (assignment_id) REFERENCES Assignments(assignment_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Assignment_Submissions VALUES
(1, 1, 1, 45, '2026-01-30'), (2, 2, 1, 88, '2026-02-14'), (3, 3, 1, 42, '2026-02-04'),
(4, 1, 2, 48, '2026-01-31'), (5, 2, 2, 92, '2026-02-13'), (6, 9, 2, 85, '2026-02-11'),
(7, 5, 3, 55, '2026-02-01'), (8, 6, 3, 78, '2026-02-17'), (9, 7, 3, 40, '2026-02-09'),
(10, 11, 4, 95, '2026-02-14'), (11, 15, 4, 82, '2026-02-19'), (12, 12, 4, 130, '2026-03-04'),
(13, 9, 5, 90, '2026-02-10'), (14, 10, 5, 140, '2026-02-28'), (15, 19, 5, 88, '2026-02-24'),
(16, 1, 6, 38, '2026-01-29'), (17, 2, 6, 75, '2026-02-15'), (18, 11, 6, 82, '2026-02-14'),
(19, 3, 7, 47, '2026-02-03'), (20, 4, 7, 89, '2026-02-19'), (21, 21, 7, 91, '2026-02-19'),
(22, 5, 8, 58, '2026-02-01'), (23, 6, 8, 94, '2026-02-16'), (24, 23, 8, 44, '2026-02-19'),
(25, 13, 9, 42, '2026-02-08'), (26, 14, 9, 81, '2026-02-27'), (27, 24, 9, 85, '2026-02-28'),
(28, 15, 10, 96, '2026-02-18'), (29, 16, 10, 182, '2026-03-09'), (30, 1, 10, 49, '2026-02-09'),
(31, 17, 11, 44, '2026-02-14'), (32, 18, 11, 83, '2026-03-01'), (33, 22, 11, 46, '2026-02-21'),
(34, 11, 12, 88, '2026-02-14'), (35, 12, 12, 125, '2026-03-04'), (36, 19, 12, 79, '2026-02-24'),
(37, 1, 13, 40, '2026-02-05'), (38, 2, 13, 80, '2026-02-15'), (39, 9, 13, 76, '2026-02-12'),
(40, 3, 14, 45, '2026-02-04'), (41, 4, 14, 85, '2026-02-19'), (42, 21, 14, 87, '2026-02-19'),
(43, 5, 15, 52, '2026-02-02'), (44, 6, 15, 88, '2026-02-17'), (45, 7, 15, 45, '2026-02-09'),
(46, 13, 16, 46, '2026-02-09'), (47, 14, 16, 86, '2026-02-27'), (48, 15, 16, 78, '2026-02-19'),
(49, 17, 17, 41, '2026-02-14'), (50, 18, 17, 80, '2026-03-01'), (51, 24, 17, 76, '2026-02-27'),
(52, 9, 18, 92, '2026-02-12'), (53, 10, 18, 135, '2026-02-28'), (54, 11, 18, 91, '2026-02-14'),
(55, 25, 1, 180, '2026-03-04'), (56, 26, 1, 175, '2026-03-09'), (57, 25, 2, 190, '2026-03-04'),
(58, 28, 2, 92, '2026-03-07'), (59, 27, 3, 138, '2026-03-01'), (60, 29, 4, 185, '2026-03-14'),
(61, 28, 5, 89, '2026-03-07'), (62, 25, 6, 160, '2026-03-05'), (63, 26, 7, 182, '2026-03-09'),
(64, 27, 8, 122, '2026-03-02'), (65, 30, 9, 134, '2026-03-04'), (66, 25, 10, 170, '2026-03-04'),
(67, 25, 13, 155, '2026-03-05'), (68, 26, 14, 168, '2026-03-10'), (69, 27, 15, 141, '2026-03-02'),
(70, 30, 16, 129, '2026-03-04'), (71, 28, 18, 95, '2026-03-07'), 
(72, 2, 3, 85, '2026-02-14'), (73, 8, 3, 77, '2026-02-24'), (74, 12, 6, 110, '2026-03-04'),
(75, 4, 1, 90, '2026-02-19'), (76, 8, 8, 85, '2026-02-24'), (77, 12, 18, 142, '2026-03-04'),
(78, 10, 2, 120, '2026-02-28'), (79, 2, 10, 80, '2026-02-14'), (80, 4, 20, 60, '2026-02-20');


CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount_paid DECIMAL(10,2),
    payment_date DATE,
    payment_method VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Payments VALUES
(1, 1, 15000.00, '2026-01-15', 'eSewa'), (2, 1, 25000.00, '2026-01-16', 'Khalti'),
(3, 2, 15000.00, '2026-01-15', 'ConnectIPS'), (4, 2, 30000.00, '2026-01-20', 'eSewa'),
(5, 3, 12000.00, '2026-01-18', 'Khalti'), (6, 3, 14000.00, '2026-01-22', 'eSewa'),
(7, 4, 45000.00, '2026-01-20', 'ConnectIPS'), (8, 4, 50000.00, '2026-01-25', 'eSewa'),
(9, 5, 30000.00, '2026-01-22', 'Online Banking'), (10, 5, 35000.00, '2026-01-28', 'UPI'),
(11, 6, 15000.00, '2026-01-24', 'UPI'), (12, 6, 45000.00, '2026-02-01', 'Card Payment'),
(13, 7, 25000.00, '2026-01-26', 'UPI'), (14, 7, 28000.00, '2026-02-02', 'Net Banking'),
(15, 8, 12000.00, '2026-01-29', 'bKash'), (16, 8, 11000.00, '2026-02-05', 'bKash'),
(17, 9, 18000.00, '2026-02-02', 'Rocket'), (18, 9, 19000.00, '2026-02-08', 'bKash'),
(19, 10, 50000.00, '2026-02-05', 'M-BoB'), (20, 10, 15000.00, '2026-02-10', 'M-BoB'),
(21, 11, 16000.00, '2026-02-06', 'Khalti'), (22, 11, 22000.00, '2026-02-12', 'eSewa'),
(23, 12, 45000.00, '2026-02-10', 'eSewa'), (24, 12, 35000.00, '2026-02-15', 'ConnectIPS'),
(25, 13, 15000.00, '2026-02-11', 'Khalti'), (26, 13, 30000.00, '2026-02-18', 'eSewa'),
(27, 14, 25000.00, '2026-02-14', 'Dialog Wallet'), (28, 14, 28000.00, '2026-02-20', 'Card'),
(29, 15, 12000.00, '2026-02-16', 'Khalti'), (30, 15, 14000.00, '2026-02-22', 'eSewa'),
(31, 16, 18000.00, '2026-02-20', 'eSewa'), (32, 16, 50000.00, '2026-02-25', 'ConnectIPS'),
(33, 17, 16000.00, '2026-02-22', 'Khalti'), (34, 17, 19000.00, '2026-02-28', 'eSewa'),
(35, 18, 30000.00, '2026-02-24', 'BML Mobile'), (36, 18, 45000.00, '2026-03-01', 'Card'),
(37, 19, 15000.00, '2026-02-26', 'Khalti'), (38, 19, 50000.00, '2026-03-02', 'eSewa'),
(39, 20, 25000.00, '2026-02-28', 'eSewa'), (40, 20, 22000.00, '2026-03-05', 'ConnectIPS');
