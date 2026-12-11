-- DEPARTMENTS
INSERT INTO departments (dept_name, dept_building)
VALUES
	('Kompüter elmləri', 'A korpusu'),   
	('Riyaziyyat',       'C korpusu'),   
	('İqtisadiyyat',     'B korpusu'),   
	('Fizika',           'D korpusu');   

-- INSTRUCTORS
INSERT INTO instructors (dept_id, instructor_name)
VALUES
	(1, 'Rəşad Həsənov'),      
	(1, 'Nigar İsmayılova'),   
	(2, 'Leyla Əliyeva'),      
	(2, 'Elvin Məmmədli'),     
	(3, 'Fuad Quliyev'),       
	(3, 'Səbinə Rzayeva'),     
	(4, 'Orxan Babayev');      

-- STUDENTS (S116 doesn't enroll any course)
INSERT INTO students (id, student_name, student_email)
VALUES
	('S101', 'Aysel Məmmədova',  'aysel.mammadova@uni.edu'),
	('S102', 'Tural Kərimov',    'tural.karimov@uni.edu'),
	('S103', 'Leyla Hüseynova',  'leyla.huseynova@uni.edu'),
	('S104', 'Anar Quliyev',     'anar.quliyev@uni.edu'),
	('S105', 'Nərmin Əhmədova',  'narmin.ahmadova@uni.edu'),
	('S106', 'Kamran Abbasov',   'kamran.abbasov@uni.edu'),
	('S107', 'Aynur Səfərova',   'aynur.safarova@uni.edu'),
	('S108', 'Rauf Nəbiyev',     'rauf.nabiyev@uni.edu'),
	('S109', 'Günay İbrahimova', 'gunay.ibrahimova@uni.edu'),
	('S110', 'Elçin Hacıyev',    'elchin.haciyev@uni.edu'),
	('S111', 'Sevinc Musayeva',  'sevinc.musayeva@uni.edu'),
	('S112', 'Ali Cəfərov',      'ali.cafarov@uni.edu'),
	('S113', 'Ülviyyə Rəhimova', 'ulviyya.rahimova@uni.edu'),
	('S114', 'Murad Əsgərov',    'murad.asgarov@uni.edu'),
	('S115', 'Zəhra Novruzova',  'zahra.novruzova@uni.edu'),
	('S116', 'Arzu Vəliyeva',    'arzu.valiyeva@uni.edu');

-- PHONES
INSERT INTO student_phones (student_id, phone)
VALUES
	('S101', '050-111-2233'), ('S101', '055-444-5566'),
	('S102', '070-222-3344'),
	('S103', '051-333-4455'), ('S103', '077-666-7788'),
	('S104', '050-234-5678'),
	('S105', '055-876-5432'), ('S105', '070-321-6547'),
	('S106', '051-765-4321'),
	('S107', '077-123-9876'),
	('S108', '050-987-1234'),
	('S109', '055-246-8135'), ('S109', '050-135-7924'),
	('S110', '070-864-2097'),
	('S111', '051-579-3146'),
	('S112', '077-318-6420'),
	('S113', '050-642-9753'),
	('S114', '055-753-1086'),
	('S115', '070-159-4826'),
	('S116', '051-482-7395');

-- COURSES (PHYS250 IS EMPTY)
INSERT INTO courses (id, course_title, credits, dept_id, instructor_id)
VALUES
	('CS101',   'Proqramlaşdırmaya giriş', 4, 1, 1),
	('CS205',   'Verilənlər bazası',       3, 1, 2),
	('CS210',   'Məlumat strukturları',    4, 1, 1),
	('CS310',   'Veb proqramlaşdırma',     3, 1, 2),
	('MATH101', 'Riyazi analiz I',         5, 2, 3),
	('MATH201', 'Xətti cəbr',              3, 2, 3),
	('MATH220', 'Ehtimal nəzəriyyəsi',     3, 2, 4),
	('ECON110', 'Mikroiqtisadiyyat',       3, 3, 5),
	('ECON120', 'Makroiqtisadiyyat',       3, 3, 6),
	('PHYS101', 'Ümumi fizika',            4, 4, 7),
	('PHYS250', 'Kvant mexanikası',        5, 4, 7);

-- ENROLLMENTS
INSERT INTO enrollments (semester, student_id, course_id, grade)
VALUES
	('Yaz 2026', 'S101', 'MATH101', 84),
	('Yaz 2026', 'S101', 'PHYS101', 79),
	('Yaz 2026', 'S102', 'MATH101', 61),
	('Yaz 2026', 'S102', 'ECON110', 58),
	('Yaz 2026', 'S103', 'ECON110', 82),
	('Yaz 2026', 'S103', 'MATH101', 90),
	('Yaz 2026', 'S108', 'MATH101', 70),
	('Yaz 2026', 'S110', 'MATH101', 55),
	('Yaz 2026', 'S111', 'CS101',   86),
	('Yaz 2026', 'S112', 'CS101',   48),   
	('Yaz 2026', 'S113', 'MATH101', 77),
	('Yaz 2026', 'S114', 'ECON110', 73),
	('Yaz 2026', 'S115', 'PHYS101', 68),
	('Payız 2026', 'S101', 'CS101',   91),
	('Payız 2026', 'S101', 'MATH201', 78),
	('Payız 2026', 'S101', 'CS205',   85),
	('Payız 2026', 'S101', 'ECON110', 88),
	('Payız 2026', 'S102', 'CS101',   65),
	('Payız 2026', 'S102', 'CS205',   88),
	('Payız 2026', 'S102', 'MATH220', 72),
	('Payız 2026', 'S103', 'MATH201', 95),
	('Payız 2026', 'S103', 'ECON120', 84),
	('Payız 2026', 'S104', 'CS101',   74),
	('Payız 2026', 'S104', 'CS210',   81),
	('Payız 2026', 'S104', 'MATH201', 69),
	('Payız 2026', 'S104', 'ECON110', 77),
	('Payız 2026', 'S105', 'ECON110', 90),
	('Payız 2026', 'S105', 'ECON120', 86),
	('Payız 2026', 'S105', 'MATH220', 79),
	('Payız 2026', 'S106', 'CS210',   58),
	('Payız 2026', 'S106', 'CS310',   66),
	('Payız 2026', 'S107', 'PHYS101', 83),
	('Payız 2026', 'S107', 'MATH201', 88),
	('Payız 2026', 'S107', 'CS101',   92),
	('Payız 2026', 'S108', 'CS205',   71),
	('Payız 2026', 'S108', 'ECON120', 75),
	('Payız 2026', 'S109', 'CS101',   97),
	('Payız 2026', 'S109', 'CS210',   94),
	('Payız 2026', 'S109', 'CS310',   89),
	('Payız 2026', 'S109', 'MATH220', 91),
	('Payız 2026', 'S109', 'PHYS101', 87),
	('Payız 2026', 'S110', 'ECON120', 62),
	('Payız 2026', 'S110', 'ECON110', 55),
	('Payız 2026', 'S111', 'MATH201', 80),
	('Payız 2026', 'S111', 'PHYS101', 76),
	('Payız 2026', 'S112', 'CS205',   68),
	('Payız 2026', 'S112', 'CS101',   59),
	('Payız 2026', 'S113', 'ECON110', 93),
	('Payız 2026', 'S113', 'MATH220', 88),
	('Payız 2026', 'S114', 'PHYS101', 64),
	('Payız 2026', 'S114', 'CS210',   70),
	('Payız 2026', 'S115', 'ECON120', 81),
	('Payız 2026', 'S115', 'MATH201', 77);
