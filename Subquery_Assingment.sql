CREATE DATABASE COLLEGE_PRACTICE;
USE COLLEGE_PRACTICE;
CREATE TABLE Studentss (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    City VARCHAR(50)
);
CREATE TABLE Exam_Resultss (
    Result_ID INT PRIMARY KEY,
    Student_ID INT,
    Subject VARCHAR(50),
    Marks INT,
    FOREIGN KEY (Student_ID) REFERENCES Studentss(Student_ID)
);
INSERT INTO Studentss VALUES
(1, 'Fathima', 'Kochi'),
(2, 'Muhammad', 'Calicut'),
(3, 'Aiswarya', 'Kochi'),
(4, 'Nihal', 'Kannur'),
(5, 'Shahana', 'Calicut'),
(6, 'Adil', 'Kochi'),
(7, 'Hiba', 'Thrissur'),
(8, 'Rizwan', 'Kannur'),
(9, 'Amal', 'Thrissur'),
(10, 'Sreya', 'Calicut');

INSERT INTO Exam_Resultss VALUES
(101, 1, 'Python', 85),
(102, 1, 'SQL', 75),
(103, 2, 'Python', 90),
(104, 2, 'SQL', 88),
(105, 3, 'Python', 65),
(106, 3, 'SQL', 70),
(107, 4, 'Python', 78),
(108, 4, 'SQL', 82),
(109, 5, 'Python', 55),
(110, 5, 'SQL', 60),
(111, 6, 'Python', 95),
(112, 6, 'SQL', 92),
(113, 7, 'Python', 72),
(114, 7, 'SQL', 68),
(115, 8, 'Python', 80),
(116, 8, 'SQL', 85),
(117, 9, 'Python', 45),
(118, 9, 'SQL', 50),
(119, 10, 'Python', 88),
(120, 10, 'SQL', 78);
select *from Exam_Resultss;
select *from studentss;
#Q1. Display the details of students who scored more than the average marks in Python.
select *from studentss where student_id in(select student_id from Exam_Resultss where subject="python" and marks>(select avg(marks) from Exam_Resultss where subject="python"));
#Q2. Display the student who scored the highest marks in SQL.
select *from studentss where student_id in(select student_id from Exam_Resultss where subject="sql" and marks=(select max(marks) from Exam_Resultss where subject="sql"));
#Q3. Display the exam results of students who scored more than Nihal in Python.
select *from studentss where student_name="nihal";
select *from exam_resultss where student_id="4" and subject="python";
select *from exam_resultss where marks>"78" and subject="python"; 
#Q4. Display the details of students who belong to the same city as Muhammad.
select *from studentss where city=(select city from studentss where student_name="muhammad");
#Q5. Display the students who scored exactly the highest marks in Python.
select max(marks) from exam_resultss where subject="python";
select *from Exam_resultss where marks="95";
select *from studentss where student_id=6;
#Q7. Display the names of students who scored more than 80 marks in at least one subject.
select *from exam_resultss where marks>80 ;
select *from studentss where student_id in (select student_id from exam_resultss where marks>any (select marks from exam_resultss where marks=80));

#Q8. Display the names of students who have not scored more than 50 marks in any subject.
select *from studentss where student_id in (select student_id from exam_resultss where marks<any (select marks from exam_resultss where marks=50));

#Q9. Display the exam results where students scored more than ANY of the marks obtained in SQL.
select *from exam_resultss where marks> any(select marks from exam_resultss where subject="sql");

#Q10. Display the exam results where students scored more than ALL of the marks obtained in SQL.
select *from exam_resultss where marks> all(select marks from exam_resultss where subject="sql");

#Q11. Display the details of students who have written the SQL examination.
select *from studentss where student_id in (select student_id from Exam_resultss where subject="sql");
#Q12. Display the details of students who have not scored more than 70 marks in Python.
select *from studentss where student_id not in(select student_id from exam_resultss where subject="python" and marks>70);
#Q13. Display the exam results where students scored less than ANY of the marks obtained in Python.
select * from exam_results where marks < any (select marks from exam_results where subject="python" );
#Q14. Display the exam results where students scored less than ALL of the marks obtained in Python.
select * from exam_results where marks < all (select marks from exam_results where subject="python" );