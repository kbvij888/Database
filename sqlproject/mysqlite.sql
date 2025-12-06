-- Creating table

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    department TEXT,
    year INTEGER
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY AUTOINCREMENT,
    course_name TEXT NOT NULL
);

CREATE TABLE marks (
    mark_id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER,
    course_id INTEGER,
    marks INTEGER,
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(course_id) REFERENCES courses(course_id)
);

-- -- Insert Data

INSERT INTO students (name, department, year) VALUES
('Vijay', 'IT', 3),
('Arun', 'CSE', 2),
('Priya', 'ECE', 4);

INSERT INTO courses (course_name) VALUES
('Python'),
('DBMS'),
('Networking');

INSERT INTO marks (student_id, course_id, marks) VALUES
(1, 1, 85),
(2, 2, 78),
(2, 3, 90),
(1, 3, 88);

ALTER TABLE students
ADD College TEXT;

-- Retrieving Data

SELECT *
FROM students;

SELECT *
FROM marks;

SELECT *
FROM courses;

-- Deleting Records

-- Delete Row 

DELETE FROM students;

DELETE
FROM students 
WHERE name = 'Selvam';


DROP TABLE students;

-- -- Updating Values

UPDATE students
SET department = 'EEE'
WHERE name = 'Vijay'

-- -- Operations

SELECT students.name, courses.courses_name, marks.marks
FROM (marks 
JOIN students ON marks.student_id = students.student_id) AS T
JOIN courses  ON T.course_id = courses.course_id;

