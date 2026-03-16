
CREATE DATABASE IF NOT EXISTS school_management_system;
USE school_management_system;

-- -----------------------
-- TABLE CREATION
-- -----------------------
-- Teachers Table
CREATE TABLE Teachers (
    TeacherID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Subject VARCHAR(50),
    Email VARCHAR(100)
);

-- Parents Table
CREATE TABLE Parents (
    ParentID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Contact VARCHAR(20),
    Email VARCHAR(100)
);

-- Classrooms Table
CREATE TABLE Classrooms (
    ClassID INT AUTO_INCREMENT PRIMARY KEY,
    ClassName VARCHAR(20),
    Section VARCHAR(5)
);

-- Students Table
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Gender ENUM('Male', 'Female'),
    DOB DATE,
    ClassID INT,
    ParentID INT,
    FOREIGN KEY (ClassID) REFERENCES Classrooms(ClassID),
    FOREIGN KEY (ParentID) REFERENCES Parents(ParentID)
);

-- Subjects Table
CREATE TABLE Subjects (
    SubjectID INT AUTO_INCREMENT PRIMARY KEY,
    SubjectName VARCHAR(50),
    TeacherID INT,
    FOREIGN KEY (TeacherID) REFERENCES Teachers(TeacherID)
);

-- Exams Table
CREATE TABLE Exams (
    ExamID INT AUTO_INCREMENT PRIMARY KEY,
    ExamType VARCHAR(50),
    ExamDate DATE
);

-- Grades Table
CREATE TABLE Grades (
    GradeID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    SubjectID INT NOT NULL,
    ExamID INT NOT NULL,
    Marks INT NOT NULL CHECK (Marks BETWEEN 0 AND 100),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID),
    FOREIGN KEY (ExamID) REFERENCES Exams(ExamID)
);


-- Assignments Table
CREATE TABLE Assignments (
    AssignmentID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(100),
    SubjectID INT,
    AssignedDate DATE,
    DueDate DATE,
    FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID)
);

-- Fees Table
CREATE TABLE Fees (
    FeeID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    Amount DECIMAL(10, 2),
    Status ENUM('Paid', 'Unpaid'),
    DueDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

-- -----------------------
-- SAMPLE DATA
-- -----------------------

-- Teachers

INSERT INTO Teachers (Name, Subject, Email) VALUES
('Ahmed Iqbal', 'Mathematics', 'ahmed565iqbal@school.edu.pk'),
('Sara Mehmood', 'English', '098saramehmood@school.edu.pk'),
('Farhan Aziz', 'Science', 'farhan.aziz@school.edu.pk'),
('Shabana Tariq', 'Biology', 'shabana.t@school.edu.pk'),
('Tariq Mehmood', 'Chemistry', 'tariq.chem@school.edu.pk'),
('Iqra Riaz', 'Physics', 'iqra.r@school.edu.pk'),
('Saad Khan', 'Arts', 'saad.khan@school.edu.pk'),
('Nadia Bukhari', 'Urdu', 'nadia.urdu@school.edu.pk'),
('Bilal Zafar', 'Pak Study', 'bilal.pakstudy@school.edu.pk'),
('Habiba Fayyaz', 'Islamyat', 'habiba.islam@school.edu.pk'),
('Moin Raza', 'Computer', 'moin.computer@school.edu.pk'),
('Kiran Niazi', 'Islamyat', 'kiran.islam@school.edu.pk');

-- Parents
INSERT INTO Parents (Name, Contact, Email) VALUES
('Ali Raza', '03111230001', 'ali.raza1@gmail.com'),
('Farah Khan', '03111230002', 'farah.khan2@gmail.com'),
('Ahmed Ali', '03111230003', 'ahmed.ali3@gmail.com'),
('Zainab Tariq', '03111230004', 'zainab.tariq4@gmail.com'),
('Omar Qureshi', '03111230005', 'omar.qureshi5@gmail.com'),
('Fatima Shah', '03111230006', 'fatima.shah6@gmail.com'),
('Imran Javed', '03111230007', 'imran.javed7@gmail.com'),
('Sana Ali', '03111230008', 'sana.ali8@gmail.com'),
('Usman Khalid', '03111230009', 'usman.khalid9@gmail.com'),
('Ayesha Mir', '03111230010', 'ayesha.mir10@gmail.com'),
('Kashif Mehmood', '03111230011', 'kashif.mehmood11@gmail.com'),
('Nida Hussain', '03111230012', 'nida.hussain12@gmail.com'),
('Tariq Aziz', '03111230013', 'tariq.aziz13@gmail.com'),
('Mehwish Rehman', '03111230014', 'mehwish.rehman14@gmail.com'),
('Bilal Zafar', '03111230015', 'bilal.zafar15@gmail.com'),
('Sadia Nawaz', '03111230016', 'sadia.nawaz16@gmail.com'),
('Hassan Raza', '03111230017', 'hassan.raza17@gmail.com'),
('Maria Khan', '03111230018', 'maria.khan18@gmail.com'),
('Noman Butt', '03111230019', 'noman.butt19@gmail.com'),
('Iqra Aslam', '03111230020', 'iqra.aslam20@gmail.com'),
('Saad Akbar', '03111230021', 'saad.akbar21@gmail.com'),
('Hina Javed', '03111230022', 'hina.javed22@gmail.com'),
('Fahad Siddiqui', '03111230023', 'fahad.siddiqui23@gmail.com'),
('Saira Yousuf', '03111230024', 'saira.yousuf24@gmail.com'),
('Yasir Nawaz', '03111230025', 'yasir.nawaz25@gmail.com'),
('Areeba Tariq', '03111230026', 'areeba.tariq26@gmail.com'),
('Danish Shahid', '03111230027', 'danish.shahid27@gmail.com'),
('Mariam Saeed', '03111230028', 'mariam.saeed28@gmail.com'),
('Rizwan Ali', '03111230029', 'rizwan.ali29@gmail.com'),
('Huma Nadeem', '03111230030', 'huma.nadeem30@gmail.com'),
('Arsalan Khan', '03111230031', 'arsalan.khan31@gmail.com'),
('Rabia Anwar', '03111230032', 'rabia.anwar32@gmail.com'),
('Taimoor Saleem', '03111230033', 'taimoor.saleem33@gmail.com'),
('Shazia Aslam', '03111230034', 'shazia.aslam34@gmail.com'),
('Jawad Malik', '03111230035', 'jawad.malik35@gmail.com'),
('Lubna Hashmi', '03111230036', 'lubna.hashmi36@gmail.com'),
('Kamran Qazi', '03111230037', 'kamran.qazi37@gmail.com'),
('Mahnoor Baig', '03111230038', 'mahnoor.baig38@gmail.com'),
('Faisal Irfan', '03111230039', 'faisal.irfan39@gmail.com'),
('Sumbal Kazmi', '03111230040', 'sumbal.kazmi40@gmail.com'),
('Asif Mehmood', '03111230041', 'asif.mehmood41@gmail.com'),
('Zoya Siddiqui', '03111230042', 'zoya.siddiqui42@gmail.com'),
('Rehan Abbasi', '03111230043', 'rehan.abbasi43@gmail.com'),
('Laiba Khan', '03111230044', 'laiba.khan44@gmail.com'),
('Shahbaz Rauf', '03111230045', 'shahbaz.rauf45@gmail.com'),
('Anam Tariq', '03111230046', 'anam.tariq46@gmail.com'),
('Adnan Khalid', '03111230047', 'adnan.khalid47@gmail.com'),
('Hira Noman', '03111230048', 'hira.noman48@gmail.com'),
('Naveed Iqbal', '03111230049', 'naveed.iqbal49@gmail.com'),
('Rida Farooq', '03111230050', 'rida.farooq50@gmail.com');

-- Classrooms
INSERT INTO Classrooms (ClassName, Section) VALUES
('Grade 1', 'A'), ('Grade 1', 'B'), ('Grade 1', 'C'), ('Grade 1', 'D'), ('Grade 1', 'E'),
('Grade 1', 'F'), ('Grade 1', 'G'), ('Grade 1', 'H'), ('Grade 1', 'I'), ('Grade 1', 'J'),

('Grade 2', 'A'), ('Grade 2', 'B'), ('Grade 2', 'C'), ('Grade 2', 'D'), ('Grade 2', 'E'),
('Grade 2', 'F'), ('Grade 2', 'G'), ('Grade 2', 'H'), ('Grade 2', 'I'), ('Grade 2', 'J'),

('Grade 3', 'A'), ('Grade 3', 'B'), ('Grade 3', 'C'), ('Grade 3', 'D'), ('Grade 3', 'E'),
('Grade 3', 'F'), ('Grade 3', 'G'), ('Grade 3', 'H'), ('Grade 3', 'I'), ('Grade 3', 'J'),

('Grade 4', 'A'), ('Grade 4', 'B'), ('Grade 4', 'C'), ('Grade 4', 'D'), ('Grade 4', 'E'),
('Grade 4', 'F'), ('Grade 4', 'G'), ('Grade 4', 'H'), ('Grade 4', 'I'), ('Grade 4', 'J'),

('Grade 5', 'A'), ('Grade 5', 'B'), ('Grade 5', 'C'), ('Grade 5', 'D'), ('Grade 5', 'E'),
('Grade 5', 'F'), ('Grade 5', 'G'), ('Grade 5', 'H'), ('Grade 5', 'I'), ('Grade 5', 'J'),

('Grade 6', 'A'), ('Grade 6', 'B'), ('Grade 6', 'C'), ('Grade 6', 'D'), ('Grade 6', 'E'),
('Grade 6', 'F'), ('Grade 6', 'G'), ('Grade 6', 'H'), ('Grade 6', 'I'), ('Grade 6', 'J'),

('Grade 7', 'A'), ('Grade 7', 'B'), ('Grade 7', 'C'), ('Grade 7', 'D'), ('Grade 7', 'E'),
('Grade 7', 'F'), ('Grade 7', 'G'), ('Grade 7', 'H'), ('Grade 7', 'I'), ('Grade 7', 'J'),

('Grade 8', 'A'), ('Grade 8', 'B'), ('Grade 8', 'C'), ('Grade 8', 'D'), ('Grade 8', 'E'),
('Grade 8', 'F'), ('Grade 8', 'G'), ('Grade 8', 'H'), ('Grade 8', 'I'), ('Grade 8', 'J'),

('Grade 9', 'A'), ('Grade 9', 'B'), ('Grade 9', 'C'), ('Grade 9', 'D'), ('Grade 9', 'E'),
('Grade 9', 'F'), ('Grade 9', 'G'), ('Grade 9', 'H'), ('Grade 9', 'I'), ('Grade 9', 'J'),

('Grade 10', 'A'), ('Grade 10', 'B'), ('Grade 10', 'C'), ('Grade 10', 'D'), ('Grade 10', 'E'),
('Grade 10', 'F'), ('Grade 10', 'G'), ('Grade 10', 'H'), ('Grade 10', 'I'), ('Grade 10', 'J');

-- student 
INSERT INTO Students (Name, Gender, DOB, ClassID, ParentID) VALUES
('Umer', 'Male', '2010-03-12', 1, 1),
('Fatima Zahra', 'Female', '2011-07-25', 2, 2),
('Usman Ghani', 'Male', '2012-01-18', 3, 3),
('Ayesha Siddiqi', 'Female', '2010-09-02', 4, 4),
('Hamza Ali', 'Male', '2011-06-10', 5, 5),
('Zara Khan', 'Female', '2012-08-16', 1, 6),
('Ahmed Nawaz', 'Male', '2013-05-21', 2, 7),
('Laiba Qureshi', 'Female', '2011-11-14', 3, 8),
('Bilal Saeed', 'Male', '2010-12-29', 4, 9),
('Hina Tariq', 'Female', '2012-03-05', 5, 10),
('Salman Javed', 'Male', '2013-01-22', 1, 1),
('Mariam Yousaf', 'Female', '2011-04-08', 2, 2),
('Tariq Mehmood', 'Male', '2010-07-19', 3, 3),
('Iqra Batool', 'Female', '2012-06-24', 4, 4),
('Noman Sheikh', 'Male', '2011-08-11', 5, 5),
('Sumaira Irfan', 'Female', '2010-05-16', 1, 6),
('Asad Bashir', 'Male', '2013-02-03', 2, 7),
('Areeba Fayyaz', 'Female', '2011-10-09', 3, 8),
('Faisal Shah', 'Male', '2010-03-26', 4, 9),
('Noor Ul Ain', 'Female', '2012-09-13', 5, 10),
('Imran Khan', 'Male', '2011-12-30', 1, 1),
('Hafsa Saleem', 'Female', '2012-01-07', 2, 2),
('Saad Iqbal', 'Male', '2010-04-14', 3, 3),
('Sana Jamil', 'Female', '2011-06-20', 4, 4),
('Danish Hussain', 'Male', '2012-11-23', 5, 5),
('Nida Waheed', 'Female', '2010-08-27', 1, 6),
('Zeeshan Malik', 'Male', '2013-03-19', 2, 7),
('Bushra Rani', 'Female', '2011-02-10', 3, 8),
('Waleed Yasin', 'Male', '2012-12-03', 4, 9),
('Kiran Javed', 'Female', '2010-10-30', 5, 10),
('Haroon Aslam', 'Male', '2011-01-17', 1, 1),
('Farah Nadeem', 'Female', '2012-07-05', 2, 2),
('Shahzaib Raza', 'Male', '2010-06-09', 3, 3),
('Nimra Hashmi', 'Female', '2011-08-29', 4, 4),
('Owais Bhatti', 'Male', '2012-05-15', 5, 5),
('Mehwish Zubair', 'Female', '2010-09-06', 1, 6),
('Adnan Rafiq', 'Male', '2013-01-28', 2, 7),
('Sehrish Younas', 'Female', '2011-10-19', 3, 8),
('Shayan Akhtar', 'Male', '2010-11-08', 4, 9),
('Sidra Munir', 'Female', '2012-03-30', 5, 10),
('Yasir Hayat', 'Male', '2011-07-11', 1, 1),
('Nashit Adeel', 'Male', '2012-02-18', 2, 2),
('Mahnoor Khan', 'Female', '2010-05-01', 3, 3),
('Hassan Niazi', 'Male', '2011-11-25', 4, 4),
('Rabia Anwar', 'Female', '2012-06-02', 5, 5),
('Moiz Shafiq', 'Male', '2010-08-08', 1, 6),
('Aleena Tariq', 'Female', '2013-04-14', 2, 7),
('Umar Jaleel', 'Male', '2011-09-27', 3, 8),
('Tehmina Mazhar', 'Female', '2010-02-06', 4, 9),
('Ibrahim Qazi', 'Male', '2012-10-31', 5, 10);


-- Subjects
INSERT INTO Subjects (SubjectName, TeacherID) VALUES
('Mathematics', 1),
('English', 2),
('Science', 3),
('Biology', 4),
('Chemistry', 5),
('Physics', 6),
('Arts', 7),
('Urdu', 8),
('Pak Study', 9),
('Islamyat', 10),
('Computer', 11),
('Islamyat', 12);


-- Exams
INSERT INTO Exams (ExamType, ExamDate) VALUES
('Midterm', '2025-03-15'),
('Final', '2025-06-20');

-- Grades
INSERT INTO Grades (StudentID, SubjectID, ExamID, Marks) VALUES
(1, 1, 1, 82),
(1, 1, 2, 80),
(1, 2, 1, 84),
(1, 2, 2, 71),
(1, 3, 1, 91),
(1, 3, 2, 99),
(1, 4, 1, 89),
(1, 4, 2, 96),
(1, 5, 1, 70),
(1, 5, 2, 74),
(2, 1, 1, 82),
(2, 1, 2, 62),
(2, 2, 1, 100),
(2, 2, 2, 100),
(2, 3, 1, 92),
(2, 3, 2, 62),
(2, 4, 1, 82),
(2, 4, 2, 66),
(2, 5, 1, 91),
(2, 5, 2, 89),
(3, 1, 1, 84),
(3, 1, 2, 96),
(3, 2, 1, 60),
(3, 2, 2, 90),
(3, 3, 1, 66),
(3, 3, 2, 92),
(3, 4, 1, 84),
(3, 4, 2, 65),
(3, 5, 1, 84),
(3, 5, 2, 84),
(4, 1, 1, 62),
(4, 1, 2, 90),
(4, 2, 1, 80),
(4, 2, 2, 83),
(4, 3, 1, 61),
(4, 3, 2, 77),
(4, 4, 1, 78),
(4, 4, 2, 60),
(4, 5, 1, 75),
(4, 5, 2, 97),
(5, 1, 1, 60),
(5, 1, 2, 93),
(5, 2, 1, 71),
(5, 2, 2, 100),
(5, 3, 1, 61),
(5, 3, 2, 85),
(5, 4, 1, 87),
(5, 4, 2, 90),
(5, 5, 1, 71),
(5, 5, 2, 94),
(6, 1, 1, 86),
(6, 1, 2, 69),
(6, 2, 1, 91),
(6, 2, 2, 62),
(6, 3, 1, 97),
(6, 3, 2, 64),
(6, 4, 1, 76),
(6, 4, 2, 60),
(6, 5, 1, 77),
(6, 5, 2, 83),
(7, 1, 1, 82),
(7, 1, 2, 94),
(7, 2, 1, 93),
(7, 2, 2, 75),
(7, 3, 1, 88),
(7, 3, 2, 78),
(7, 4, 1, 75),
(7, 4, 2, 82),
(7, 5, 1, 83),
(7, 5, 2, 80),
(8, 1, 1, 72),
(8, 1, 2, 93),
(8, 2, 1, 84),
(8, 2, 2, 67),
(8, 3, 1, 85),
(8, 3, 2, 79),
(8, 4, 1, 87),
(8, 4, 2, 76),
(8, 5, 1, 90),
(8, 5, 2, 70),
(9, 1, 1, 100),
(9, 1, 2, 63),
(9, 2, 1, 61),
(9, 2, 2, 95),
(9, 3, 1, 95),
(9, 3, 2, 79),
(9, 4, 1, 80),
(9, 4, 2, 90),
(9, 5, 1, 70),
(9, 5, 2, 91),
(10, 1, 1, 84),
(10, 1, 2, 90),
(10, 2, 1, 81),
(10, 2, 2, 95),
(10, 3, 1, 77),
(10, 3, 2, 95),
(10, 4, 1, 70),
(10, 4, 2, 79),
(10, 5, 1, 74),
(10, 5, 2, 100),
(11, 1, 1, 65),
(11, 1, 2, 68),
(11, 2, 1, 85),
(11, 2, 2, 81),
(11, 3, 1, 95),
(11, 3, 2, 76),
(11, 4, 1, 69),
(11, 4, 2, 77),
(11, 5, 1, 92),
(11, 5, 2, 77),
(12, 1, 1, 60),
(12, 1, 2, 88),
(12, 2, 1, 80),
(12, 2, 2, 89),
(12, 3, 1, 87),
(12, 3, 2, 82),
(12, 4, 1, 94),
(12, 4, 2, 60),
(12, 5, 1, 66),
(12, 5, 2, 94),
(13, 1, 1, 70),
(13, 1, 2, 91),
(13, 2, 1, 70),
(13, 2, 2, 99),
(13, 3, 1, 82),
(13, 3, 2, 92),
(13, 4, 1, 94),
(13, 4, 2, 90),
(13, 5, 1, 75),
(13, 5, 2, 68),
(14, 1, 1, 79),
(14, 1, 2, 83),
(14, 2, 1, 95),
(14, 2, 2, 70),
(14, 3, 1, 80),
(14, 3, 2, 70),
(14, 4, 1, 62),
(14, 4, 2, 88),
(14, 5, 1, 92),
(14, 5, 2, 94),
(15, 1, 1, 63),
(15, 1, 2, 68),
(15, 2, 1, 93),
(15, 2, 2, 82),
(15, 3, 1, 80),
(15, 3, 2, 74),
(15, 4, 1, 84),
(15, 4, 2, 81),
(15, 5, 1, 82),
(15, 5, 2, 83),
(16, 1, 1, 89),
(16, 1, 2, 67),
(16, 2, 1, 81),
(16, 2, 2, 97),
(16, 3, 1, 78),
(16, 3, 2, 60),
(16, 4, 1, 97),
(16, 4, 2, 79),
(16, 5, 1, 78),
(16, 5, 2, 97),
(17, 1, 1, 78),
(17, 1, 2, 89),
(17, 2, 1, 77),
(17, 2, 2, 93),
(17, 3, 1, 77),
(17, 3, 2, 73),
(17, 4, 1, 95),
(17, 4, 2, 93),
(17, 5, 1, 68),
(17, 5, 2, 88),
(18, 1, 1, 85),
(18, 1, 2, 96),
(18, 2, 1, 66),
(18, 2, 2, 96),
(18, 3, 1, 80),
(18, 3, 2, 67),
(18, 4, 1, 95),
(18, 4, 2, 91),
(18, 5, 1, 61),
(18, 5, 2, 78),
(19, 1, 1, 64),
(19, 1, 2, 85),
(19, 2, 1, 87),
(19, 2, 2, 73),
(19, 3, 1, 97),
(19, 3, 2, 86),
(19, 4, 1, 63),
(19, 4, 2, 86),
(19, 5, 1, 69),
(19, 5, 2, 69),
(20, 1, 1, 99),
(20, 1, 2, 74),
(20, 2, 1, 87),
(20, 2, 2, 64),
(20, 3, 1, 94),
(20, 3, 2, 92),
(20, 4, 1, 86),
(20, 4, 2, 93),
(20, 5, 1, 70),
(20, 5, 2, 83),
(21, 1, 1, 90),
(21, 1, 2, 93),
(21, 2, 1, 97),
(21, 2, 2, 67),
(21, 3, 1, 98),
(21, 3, 2, 72),
(21, 4, 1, 86),
(21, 4, 2, 98),
(21, 5, 1, 69),
(21, 5, 2, 94),
(22, 1, 1, 92),
(22, 1, 2, 84),
(22, 2, 1, 81),
(22, 2, 2, 71),
(22, 3, 1, 86),
(22, 3, 2, 94),
(22, 4, 1, 66),
(22, 4, 2, 67),
(22, 5, 1, 94),
(22, 5, 2, 86),
(23, 1, 1, 83),
(23, 1, 2, 60),
(23, 2, 1, 76),
(23, 2, 2, 69),
(23, 3, 1, 88),
(23, 3, 2, 97),
(23, 4, 1, 83),
(23, 4, 2, 82),
(23, 5, 1, 87),
(23, 5, 2, 85),
(24, 1, 1, 77),
(24, 1, 2, 62),
(24, 2, 1, 92),
(24, 2, 2, 74),
(24, 3, 1, 65),
(24, 3, 2, 62),
(24, 4, 1, 70),
(24, 4, 2, 88),
(24, 5, 1, 85),
(24, 5, 2, 98),
(25, 1, 1, 94),
(25, 1, 2, 75),
(25, 2, 1, 82),
(25, 2, 2, 66),
(25, 3, 1, 95),
(25, 3, 2, 72),
(25, 4, 1, 90),
(25, 4, 2, 85),
(25, 5, 1, 100),
(25, 5, 2, 97),
(26, 1, 1, 95),
(26, 1, 2, 61),
(26, 2, 1, 96),
(26, 2, 2, 86),
(26, 3, 1, 72),
(26, 3, 2, 82),
(26, 4, 1, 77),
(26, 4, 2, 85),
(26, 5, 1, 61),
(26, 5, 2, 67),
(27, 1, 1, 75),
(27, 1, 2, 67),
(27, 2, 1, 79),
(27, 2, 2, 75),
(27, 3, 1, 87),
(27, 3, 2, 80),
(27, 4, 1, 73),
(27, 4, 2, 87),
(27, 5, 1, 66),
(27, 5, 2, 75),
(28, 1, 1, 72),
(28, 1, 2, 98),
(28, 2, 1, 93),
(28, 2, 2, 62),
(28, 3, 1, 71),
(28, 3, 2, 85),
(28, 4, 1, 93),
(28, 4, 2, 70),
(28, 5, 1, 86),
(28, 5, 2, 67),
(29, 1, 1, 78),
(29, 1, 2, 72),
(29, 2, 1, 60),
(29, 2, 2, 66),
(29, 3, 1, 70),
(29, 3, 2, 65),
(29, 4, 1, 99),
(29, 4, 2, 87),
(29, 5, 1, 96),
(29, 5, 2, 100),
(30, 1, 1, 78),
(30, 1, 2, 92),
(30, 2, 1, 93),
(30, 2, 2, 73),
(30, 3, 1, 88),
(30, 3, 2, 67),
(30, 4, 1, 70),
(30, 4, 2, 97),
(30, 5, 1, 73),
(30, 5, 2, 93),
(31, 1, 1, 91),
(31, 1, 2, 98),
(31, 2, 1, 67),
(31, 2, 2, 83),
(31, 3, 1, 68),
(31, 3, 2, 68),
(31, 4, 1, 97),
(31, 4, 2, 100),
(31, 5, 1, 89),
(31, 5, 2, 89),
(32, 1, 1, 87),
(32, 1, 2, 72),
(32, 2, 1, 71),
(32, 2, 2, 99),
(32, 3, 1, 66),
(32, 3, 2, 79),
(32, 4, 1, 89),
(32, 4, 2, 98),
(32, 5, 1, 67),
(32, 5, 2, 88),
(33, 1, 1, 78),
(33, 1, 2, 62),
(33, 2, 1, 71),
(33, 2, 2, 98),
(33, 3, 1, 63),
(33, 3, 2, 65),
(33, 4, 1, 79),
(33, 4, 2, 77),
(33, 5, 1, 73),
(33, 5, 2, 68),
(34, 1, 1, 66),
(34, 1, 2, 97),
(34, 2, 1, 79),
(34, 2, 2, 70),
(34, 3, 1, 75),
(34, 3, 2, 63),
(34, 4, 1, 92),
(34, 4, 2, 60),
(34, 5, 1, 63),
(34, 5, 2, 65),
(35, 1, 1, 88),
(35, 1, 2, 92),
(35, 2, 1, 64),
(35, 2, 2, 67),
(35, 3, 1, 79),
(35, 3, 2, 89),
(35, 4, 1, 76),
(35, 4, 2, 71),
(35, 5, 1, 89),
(35, 5, 2, 78),
(36, 1, 1, 70),
(36, 1, 2, 69),
(36, 2, 1, 90),
(36, 2, 2, 91),
(36, 3, 1, 73),
(36, 3, 2, 76),
(36, 4, 1, 92),
(36, 4, 2, 85),
(36, 5, 1, 71),
(36, 5, 2, 66),
(37, 1, 1, 100),
(37, 1, 2, 60),
(37, 2, 1, 82),
(37, 2, 2, 93),
(37, 3, 1, 97),
(37, 3, 2, 66),
(37, 4, 1, 90),
(37, 4, 2, 78),
(37, 5, 1, 62),
(37, 5, 2, 78),
(38, 1, 1, 62),
(38, 1, 2, 60),
(38, 2, 1, 85),
(38, 2, 2, 79),
(38, 3, 1, 63),
(38, 3, 2, 92),
(38, 4, 1, 97),
(38, 4, 2, 61),
(38, 5, 1, 90),
(38, 5, 2, 61),
(39, 1, 1, 97),
(39, 1, 2, 65),
(39, 2, 1, 61),
(39, 2, 2, 96),
(39, 3, 1, 82),
(39, 3, 2, 74),
(39, 4, 1, 91),
(39, 4, 2, 92),
(39, 5, 1, 79),
(39, 5, 2, 61),
(40, 1, 1, 72),
(40, 1, 2, 94),
(40, 2, 1, 84),
(40, 2, 2, 61),
(40, 3, 1, 71),
(40, 3, 2, 72),
(40, 4, 1, 94),
(40, 4, 2, 79),
(40, 5, 1, 79),
(40, 5, 2, 73),
(41, 1, 1, 87),
(41, 1, 2, 94),
(41, 2, 1, 97),
(41, 2, 2, 96),
(41, 3, 1, 93),
(41, 3, 2, 98),
(41, 4, 1, 85),
(41, 4, 2, 97),
(41, 5, 1, 76),
(41, 5, 2, 63),
(42, 1, 1, 82),
(42, 1, 2, 80),
(42, 2, 1, 69),
(42, 2, 2, 86),
(42, 3, 1, 85),
(42, 3, 2, 96),
(42, 4, 1, 100),
(42, 4, 2, 86),
(42, 5, 1, 63),
(42, 5, 2, 96),
(43, 1, 1, 79),
(43, 1, 2, 87),
(43, 2, 1, 72),
(43, 2, 2, 79),
(43, 3, 1, 92),
(43, 3, 2, 82),
(43, 4, 1, 90),
(43, 4, 2, 66),
(43, 5, 1, 82),
(43, 5, 2, 82),
(44, 1, 1, 65),
(44, 1, 2, 76),
(44, 2, 1, 74),
(44, 2, 2, 70),
(44, 3, 1, 82),
(44, 3, 2, 68),
(44, 4, 1, 61),
(44, 4, 2, 69),
(44, 5, 1, 60),
(44, 5, 2, 66),
(45, 1, 1, 69),
(45, 1, 2, 86),
(45, 2, 1, 78),
(45, 2, 2, 73),
(45, 3, 1, 63),
(45, 3, 2, 83),
(45, 4, 1, 98),
(45, 4, 2, 73),
(45, 5, 1, 72),
(45, 5, 2, 100),
(46, 1, 1, 67),
(46, 1, 2, 75),
(46, 2, 1, 90),
(46, 2, 2, 72),
(46, 3, 1, 86),
(46, 3, 2, 81),
(46, 4, 1, 71),
(46, 4, 2, 93),
(46, 5, 1, 100),
(46, 5, 2, 97),
(47, 1, 1, 87),
(47, 1, 2, 68),
(47, 2, 1, 78),
(47, 2, 2, 94),
(47, 3, 1, 93),
(47, 3, 2, 81),
(47, 4, 1, 85),
(47, 4, 2, 78),
(47, 5, 1, 92),
(47, 5, 2, 61),
(48, 1, 1, 75),
(48, 1, 2, 81),
(48, 2, 1, 96),
(48, 2, 2, 69),
(48, 3, 1, 85),
(48, 3, 2, 96),
(48, 4, 1, 88),
(48, 4, 2, 98),
(48, 5, 1, 82),
(48, 5, 2, 66),
(49, 1, 1, 95),
(49, 1, 2, 71),
(49, 2, 1, 82),
(49, 2, 2, 91),
(49, 3, 1, 84),
(49, 3, 2, 73),
(49, 4, 1, 74),
(49, 4, 2, 77),
(49, 5, 1, 92),
(49, 5, 2, 85),
(50, 1, 1, 82),
(50, 1, 2, 85),
(50, 2, 1, 95),
(50, 2, 2, 61),
(50, 3, 1, 60),
(50, 3, 2, 64),
(50, 4, 1, 75),
(50, 4, 2, 83),
(50, 5, 1, 70),
(50, 5, 2, 68);

-- Assignments
INSERT INTO Assignments (Title, SubjectID, AssignedDate, DueDate) VALUES
('Homework for Subject 1', 1, '2025-04-01', '2025-04-08'),
('Essay  for Subject 2', 2, '2025-04-03', '2025-04-10'),
('quiz for Subject 3', 3, '2025-04-05', '2025-04-12'),
('Worksheet for Subject 4', 4, '2025-04-07', '2025-04-14'),
('homework for Subject 5', 5, '2025-04-09', '2025-04-16');

-- Fees
INSERT INTO Fees (StudentID, Amount, Status, DueDate) VALUES
(1, 5000.00, 'Unpaid', '2025-04-01'),
(2, 5000.00, 'Unpaid', '2025-04-01'),
(3, 5000.00, 'Unpaid', '2025-04-01'),
(4, 5000.00, 'Unpaid', '2025-04-01'),
(5, 5000.00, 'Unpaid', '2025-04-01'),
(6, 5000.00, 'Unpaid', '2025-04-01'),
(7, 5000.00, 'Paid', '2025-04-01'),
(8, 5000.00, 'Paid', '2025-04-01'),
(9, 5000.00, 'Unpaid', '2025-04-01'),
(10, 5000.00, 'Paid', '2025-04-01'),
(11, 5000.00, 'Unpaid', '2025-04-01'),
(12, 5000.00, 'Unpaid', '2025-04-01'),
(13, 5000.00, 'Paid', '2025-04-01'),
(14, 5000.00, 'Unpaid', '2025-04-01'),
(15, 5000.00, 'Paid', '2025-04-01'),
(16, 5000.00, 'Unpaid', '2025-04-01'),
(17, 5000.00, 'Paid', '2025-04-01'),
(18, 5000.00, 'Unpaid', '2025-04-01'),
(19, 5000.00, 'Unpaid', '2025-04-01'),
(20, 5000.00, 'Paid', '2025-04-01'),
(21, 5000.00, 'Unpaid', '2025-04-01'),
(22, 5000.00, 'Unpaid', '2025-04-01'),
(23, 5000.00, 'Unpaid', '2025-04-01'),
(24, 5000.00, 'Unpaid', '2025-04-01'),
(25, 5000.00, 'Paid', '2025-04-01'),
(26, 5000.00, 'Paid', '2025-04-01'),
(27, 5000.00, 'Paid', '2025-04-01'),
(28, 5000.00, 'Paid', '2025-04-01'),
(29, 5000.00, 'Paid', '2025-04-01'),
(30, 5000.00, 'Unpaid', '2025-04-01'),
(31, 5000.00, 'Paid', '2025-04-01'),
(32, 5000.00, 'Unpaid', '2025-04-01'),
(33, 5000.00, 'Unpaid', '2025-04-01'),
(34, 5000.00, 'Unpaid', '2025-04-01'),
(35, 5000.00, 'Paid', '2025-04-01'),
(36, 5000.00, 'Unpaid', '2025-04-01'),
(37, 5000.00, 'Unpaid', '2025-04-01'),
(38, 5000.00, 'Unpaid', '2025-04-01'),
(39, 5000.00, 'Paid', '2025-04-01'),
(40, 5000.00, 'Unpaid', '2025-04-01'),
(41, 5000.00, 'Paid', '2025-04-01'),
(42, 5000.00, 'Unpaid', '2025-04-01'),
(43, 5000.00, 'Paid', '2025-04-01'),
(44, 5000.00, 'Paid', '2025-04-01'),
(45, 5000.00, 'Unpaid', '2025-04-01'),
(46, 5000.00, 'Unpaid', '2025-04-01'),
(47, 5000.00, 'Paid', '2025-04-01'),
(48, 5000.00, 'Unpaid', '2025-04-01'),
(49, 5000.00, 'Paid', '2025-04-01'),
(50, 5000.00, 'Unpaid', '2025-04-01');

-- -----------------------
-- BASIC QUERIES TO TEST
-- -----------------------
                          -- View all students with their class and parent--
SELECT s.StudentID, s.Name AS StudentName, c.ClassName, c.Section, p.Name AS ParentName
FROM Students s
JOIN Classrooms c ON s.ClassID = c.ClassID
JOIN Parents p ON s.ParentID = p.ParentID;

                                     -- View each student's grades--
SELECT st.Name AS StudentName, su.SubjectName, ex.ExamType, gr.Marks
FROM Grades gr
JOIN Students st ON gr.StudentID = st.StudentID
JOIN Subjects su ON gr.SubjectID = su.SubjectID
JOIN Exams ex ON gr.ExamID = ex.ExamID;

                                              -- View unpaid fees--
SELECT f.FeeID, s.Name AS StudentName, f.Amount, f.Status, f.DueDate
FROM Fees f
JOIN Students s ON f.StudentID = s.StudentID
WHERE f.Status = 'Unpaid';

                                                -- View paid fees --
SELECT f.FeeID, s.Name AS StudentName, f.Amount, f.Status, f.DueDate
FROM Fees f
JOIN Students s ON f.StudentID = s.StudentID
WHERE f.Status = 'paid';

                                          -- full display --
-- View all Parents
SELECT * FROM Parents;

-- View all Teachers
SELECT * FROM Teachers;

-- View all Classrooms
SELECT * FROM Classrooms;

-- View all Students
SELECT * FROM Students;

-- View Students with Parent and Class info
SELECT 
    s.StudentID, s.Name AS StudentName, s.Gender, s.DOB,c.ClassName, c.Section,
    p.Name AS ParentName, p.Contact, p.Email
FROM Students s
JOIN Classrooms c ON s.ClassID = c.ClassID
JOIN Parents p ON s.ParentID = p.ParentID;

-- View all Subjects
SELECT su.SubjectID, su.SubjectName, t.Name AS TeacherName
FROM Subjects su
JOIN Teachers t ON su.TeacherID = t.TeacherID;

-- View all Exams
SELECT * FROM Exams;

-- View all Grades with Student, Subject and Exam
SELECT 
    st.Name AS StudentName, 
    su.SubjectName, 
    ex.ExamType, 
    gr.Marks
FROM Grades gr
JOIN Students st ON gr.StudentID = st.StudentID
JOIN Subjects su ON gr.SubjectID = su.SubjectID
JOIN Exams ex ON gr.ExamID = ex.ExamID;

-- View all Assignments
SELECT 
    a.AssignmentID, a.Title, s.SubjectName, a.AssignedDate, a.DueDate
FROM Assignments a
JOIN Subjects s ON a.SubjectID = s.SubjectID;


                          -- View all Fees with Student info --
SELECT 
    f.FeeID, st.Name AS StudentName, f.Amount, f.Status, f.DueDate
FROM Fees f
JOIN Students st ON f.StudentID = st.StudentID;
                                     -- full project display --
SELECT 
    st.StudentID,
    st.Name AS StudentName,
    st.Gender,
    st.DOB,
    
    c.ClassName,
    c.Section,
    
    p.Name AS ParentName,
    p.Contact AS ParentContact,
    p.Email AS ParentEmail,
    
    sub.SubjectName,
    t.Name AS TeacherName,
    t.Email AS TeacherEmail,
    
    ex.ExamType,
    ex.ExamDate,
    gr.Marks,
    
    a.Title AS AssignmentTitle,
    a.AssignedDate,
    a.DueDate,
    
    f.Amount AS FeeAmount,
    f.Status AS FeeStatus,
    f.DueDate AS FeeDueDate

FROM Students st

LEFT JOIN Classrooms c ON st.ClassID = c.ClassID
LEFT JOIN Parents p ON st.ParentID = p.ParentID
LEFT JOIN Grades gr ON st.StudentID = gr.StudentID
LEFT JOIN Subjects sub ON gr.SubjectID = sub.SubjectID
LEFT JOIN Teachers t ON sub.TeacherID = t.TeacherID
LEFT JOIN Exams ex ON gr.ExamID = ex.ExamID
LEFT JOIN Assignments a ON sub.SubjectID = a.SubjectID
LEFT JOIN Fees f ON st.StudentID = f.StudentID;
     
     -- specific student 
     SELECT *
FROM Students
WHERE ID = 2;