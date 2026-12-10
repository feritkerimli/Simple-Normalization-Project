-- Create database
CREATE DATABASE normalization;

-- Raw data schema
CREATE SCHEMA raw_data;

CREATE TABLE normalization.raw_data.enrollments(
	student_id varchar(10),
	student_name varchar(30),
	student_email varchar(40),
	phones varchar(50),
	course_code varchar(10),
	course_title varchar(30),
	credits int,
	dept_name varchar(20),
	dept_building varchar(10),
	instructor varchar(20),
	semester varchar(15),
	grade int
)


INSERT INTO normalization.raw_data.enrollments
VALUES
	('S101', 'Aysel Məmmədova', 'aysel@uni.edu', '050-111-2233, 055-444-5566', 'CS101',   'Proqramlaşdırmaya giriş', 4, 'Kompüter elmləri', 'A korpusu', 'R. Həsənov',   'Payız 2026', 91),
	('S101', 'Aysel Məmmədova', 'aysel@uni.edu', '050-111-2233, 055-444-5566', 'MATH201', 'Xətti cəbr',              3, 'Riyaziyyat',       'C korpusu', 'L. Əliyeva',   'Payız 2026', 78),
	('S102', 'Tural Kərimov',   'tural@uni.edu', '070-222-3344',               'CS101',   'Proqramlaşdırmaya giriş', 4, 'Kompüter elmləri', 'A korpusu', 'R. Həsənov',   'Payız 2026', 65),
	('S102', 'Tural Kərimov',   'tural@uni.edu', '070-222-3344',               'CS205',   'Verilənlər bazası',       3, 'Kompüter elmləri', 'A korpusu', 'N. İsmayılov', 'Payız 2026', 88),
	('S103', 'Leyla Hüseynova', 'leyla@uni.edu', '051-333-4455, 077-666-7788', 'MATH201', 'Xətti cəbr',              3, 'Riyaziyyat',       'C korpusu', 'L. Əliyeva',   'Payız 2026', 95),
	('S103', 'Leyla Hüseynova', 'leyla@uni.edu', '051-333-4455, 077-666-7788', 'ECON110', 'Mikroiqtisadiyyat',       3, 'İqtisadiyyat',     'B korpusu', 'F. Quliyev',   'Yaz 2026',   82);


SELECT * FROM normalization.raw_data.enrollments;

-- nf1 schema
CREATE SCHEMA nf1;

CREATE TABLE normalization.nf1.enrollments(
	student_id varchar(10),
	student_name varchar(30),
	student_email varchar(40),
	phone varchar(20),
	course_code varchar(10),
	course_title varchar(30),
	credits int,
	dept_name varchar(20),
	dept_building varchar(10),
	instructor varchar(20),
	semester varchar(15),
	grade int,
	PRIMARY KEY (student_id, course_code, semester, phone)
);
-- DROP TABLE normalization.nf1.enrollments
INSERT INTO normalization.nf1.enrollments
SELECT student_id,
       student_name,
       student_email,
       trim(unnest(string_to_array(phones, ','))),
       course_code,
       course_title,
       credits,
       dept_name,
       dept_building,
       instructor,
       semester,
       grade
FROM normalization.raw_data.enrollments;

SELECT * FROM normalization.nf1.enrollments;

-- nf2 schema
CREATE SCHEMA nf2;

CREATE TABLE normalization.nf2.students(
	id varchar(10) PRIMARY KEY,
	student_name varchar(30),
	student_email varchar(30)
);
CREATE TABLE normalization.nf2.student_phones(
	id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	student_id varchar(30),
	phone varchar(20)
);


CREATE TABLE normalization.nf2.courses(
	id varchar(10) PRIMARY KEY,
	course_title varchar(30),
	credits int,
	dept_name varchar(30),
	dept_building varchar(20),
	instructor varchar(20)
);

CREATE TABLE normalization.nf2.enrollments(
	id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	semester varchar(20),
	student_id varchar(10),
	course_id varchar(10),
	grade int
)


-- adding values to nf2 schema

-- STUDENTS
INSERT INTO normalization.nf2.students
SELECT DISTINCT student_id, student_name, student_email
FROM normalization.nf1.enrollments

SELECT * FROM normalization.nf2.students

-- STUDENT PHONES
INSERT INTO normalization.nf2.student_phones(student_id,phone)
SELECT DISTINCT student_id, phone
FROM normalization.nf1.enrollments;

SELECT * FROM normalization.nf2.student_phones



-- COURSES
INSERT INTO normalization.nf2.courses
SELECT DISTINCT course_code, course_title, credits, dept_name, dept_building, instructor
FROM normalization.nf1.enrollments 

SELECT * FROM normalization.nf2.courses;

-- ENROLLMENTS
INSERT INTO normalization.nf2.enrollments(semester, student_id, course_id, grade)
SELECT DISTINCTe.semester, s.id student_id, c.id course_id,e.grade
FROM normalization.nf1.enrollments e
LEFT JOIN normalization.nf2.students s 
ON e.student_id = s.id
LEFT JOIN normalization.nf2.courses c
ON e.course_code = c.id


SELECT * FROM normalization.nf2.enrollments;




-- nf3

CREATE SCHEMA nf3

DROP TABLE IF EXISTS normalization.nf3.enrollments;
DROP TABLE IF EXISTS normalization.nf3.courses;
DROP TABLE IF EXISTS normalization.nf3.student_phones;
DROP TABLE IF EXISTS normalization.nf3.students;
DROP TABLE IF EXISTS normalization.nf3.instructors;
DROP TABLE IF EXISTS normalization.nf3.departments;

CREATE TABLE normalization.nf3.departments(
	id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	dept_name varchar(20) NOT NULL UNIQUE,
	dept_building varchar(20) NOT NULL
);

CREATE TABLE normalization.nf3.instructors(
	id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	dept_id int NOT NULL,
	instructor_name varchar(20) NOT NULL,
	FOREIGN KEY (dept_id) REFERENCES normalization.nf3.departments(id)
);

CREATE TABLE normalization.nf3.students(
	id varchar(10) PRIMARY KEY,
	student_name varchar(30) NOT NULL,
	student_email varchar(30) NOT NULL UNIQUE
);

CREATE TABLE normalization.nf3.student_phones(
	id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	student_id varchar(30) NOT NULL,
	phone varchar(20) NOT NULL,
	UNIQUE (student_id, phone),
	FOREIGN KEY (student_id) REFERENCES normalization.nf3.students(id)
);

CREATE TABLE normalization.nf3.courses(
	id varchar(10) PRIMARY KEY,
	course_title varchar(30) NOT NULL,
	credits int NOT NULL CHECK (credits BETWEEN 1 AND 6),
	dept_id int NOT NULL,
	instructor_id int NOT NULL,
	FOREIGN KEY (dept_id) REFERENCES normalization.nf3.departments(id),
	FOREIGN KEY (instructor_id) REFERENCES normalization.nf3.instructors(id)
);

CREATE TABLE normalization.nf3.enrollments(
	id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	semester varchar(20) NOT NULL,
	student_id varchar(10) NOT NULL,
	course_id varchar(10) NOT NULL,
	grade int CHECK (grade BETWEEN 0 AND 100),
	UNIQUE (student_id, course_id, semester),
	FOREIGN KEY (student_id) REFERENCES normalization.nf3.students(id),
	FOREIGN KEY (course_id) REFERENCES normalization.nf3.courses(id)
);

-- Inserting values into nf3 tables

-- DEPARTMENTS
INSERT INTO normalization.nf3.departments(dept_name,dept_building)
SELECT DISTINCT dept_name, dept_building 
FROM normalization.nf2.courses;

SELECT * FROM normalization.nf3.departments;

-- INSTRUCTORS
INSERT INTO normalization.nf3.instructors(dept_id,instructor_name)
SELECT DISTINCT d.id as dept_id, c.instructor instructor_name
FROM normalization.nf2.courses c
LEFT JOIN normalization.nf3.departments d 
ON c.dept_name = d.dept_name;

SELECT * FROM normalization.nf3.instructors;

-- STUDENTS
INSERT INTO normalization.nf3.students
SELECT * FROM normalization.nf2.students

SELECT * FROM normalization.nf3.students;

-- STUDENT PHONES
INSERT INTO normalization.nf3.student_phones(student_id,phone)
SELECT student_id, phone FROM normalization.nf2.student_phones;

SELECT * FROM normalization.nf3.student_phones;

-- COURSES
INSERT INTO normalization.nf3.courses
SELECT DISTINCT c.id, c.course_title, c.credits, d.id dept_id, i.id instructor_id 
FROM normalization.nf2.courses c
LEFT JOIN normalization.nf3.departments d 
ON c.dept_name = d.dept_name
LEFT JOIN normalization.nf3.instructors i
ON c.instructor = i.instructor_name;

SELECT * FROM normalization.nf3.courses;

-- ENROLLMENTS
INSERT INTO normalization.nf3.enrollments
(semester, student_id, course_id, grade)
SELECT DISTINCT
	e.semester, s.id student_id, c.id course_id, e.grade
FROM normalization.nf2.enrollments e
LEFT JOIN normalization.nf3.students s 
ON e.student_id = s.id
LEFT JOIN normalization.nf3.courses c
ON e.course_id = c.id

SELECT * FROM normalization.nf3.enrollments