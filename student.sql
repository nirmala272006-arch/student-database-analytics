
DROP TABLE IF EXISTS Grades;
DROP TABLE IF EXISTS Attendance;
DROP TABLE IF EXISTS Students;
CREATE TABLE Students (
  student_id INTEGER PRIMARY KEY,
  name TEXT,
  department TEXT,
  gender TEXT,
  age INTEGER
);

CREATE TABLE Attendance (
  attendance_id INTEGER PRIMARY KEY,
  student_id INTEGER,
  total_classes INTEGER,
  attended_classes INTEGER,
  attendance_percent FLOAT,
  FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

CREATE TABLE Grades (
  grade_id INTEGER PRIMARY KEY,
  student_id INTEGER,
  subject TEXT,
  marks FLOAT,
  FOREIGN KEY (student_id) REFERENCES Students(student_id)
);
INSERT INTO Students VALUES 
(1, 'Amit', 'CS', 'Male', 20),
(2, 'Neha', 'IT', 'Female', 19),
(3, 'Ravi', 'CS', 'Male', 21),
(4, 'Sneha', 'ECE', 'Female', 20),
(5, 'Karan', 'IT', 'Male', 22);

INSERT INTO Attendance VALUES
(1, 1, 100, 85, 85.0),
(2, 2, 100, 60, 60.0),
(3, 3, 100, 92, 92.0),
(4, 4, 100, 70, 70.0),
(5, 5, 100, 40, 40.0);

INSERT INTO Grades VALUES
(1, 1, 'DBMS', 75),
(2, 2, 'DBMS', 45),
(3, 3, 'DBMS', 90),
(4, 4, 'DBMS', 55),
(5, 5, 'DBMS', 30);
-- Average marks
SELECT s.name, AVG(g.marks) AS avg_marks
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id;

-- Attendance %
SELECT s.name, a.attendance_percent
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id;                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   