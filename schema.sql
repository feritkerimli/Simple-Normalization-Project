DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;


CREATE TABLE departments(
	id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	dept_name varchar(20) NOT NULL UNIQUE,
	dept_building varchar(20) NOT NULL
);

CREATE TABLE instructors(
	id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	dept_id int NOT NULL,
	instructor_name varchar(20) NOT NULL,
	FOREIGN KEY (dept_id) REFERENCES departments(id)
);

CREATE TABLE students(
	id varchar(10) PRIMARY KEY,
	student_name varchar(30) NOT NULL,
	student_email varchar(30) NOT NULL UNIQUE
);

CREATE TABLE student_phones(
	id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	student_id varchar(30) NOT NULL,
	phone varchar(20) NOT NULL,
	UNIQUE (student_id, phone),
	FOREIGN KEY (student_id) REFERENCES students(id)
);

CREATE TABLE courses(
	id varchar(10) PRIMARY KEY,
	course_title varchar(30) NOT NULL,
	credits int NOT NULL CHECK (credits BETWEEN 1 AND 6),
	dept_id int NOT NULL,
	instructor_id int NOT NULL,
	FOREIGN KEY (dept_id) REFERENCES departments(id),
	FOREIGN KEY (instructor_id) REFERENCES instructors(id)
);

CREATE TABLE enrollments(
	id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	semester varchar(20) NOT NULL,
	student_id varchar(10) NOT NULL,
	course_id varchar(10) NOT NULL,
	grade int CHECK (grade BETWEEN 0 AND 100),
	UNIQUE (student_id, course_id, semester),
	FOREIGN KEY (student_id) REFERENCES students(id),
	FOREIGN KEY (course_id) REFERENCES courses(id)
);