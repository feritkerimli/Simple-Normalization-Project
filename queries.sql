-- Q1: Bütün tələbələri ada görə sıralayın (A → Z).
SELECT id, student_name, student_email
FROM students
ORDER BY student_name ASC;


-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT id, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, id;


-- Q3: Adı "A" hərfi ilə başlayan tələbələri tapın (LIKE).
SELECT id, student_name
FROM students
WHERE student_name LIKE 'A%'
ORDER BY student_name;


-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin (JOIN).
SELECT s.student_name,
       c.course_title,
       e.semester,
       e.grade
FROM enrollments e
JOIN students s ON s.id = e.student_id
JOIN courses  c ON c.id = e.course_id
ORDER BY s.student_name, e.semester, c.course_title;


-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
SELECT c.id AS course_code,
       c.course_title,
       i.instructor_name,
       d.dept_name
FROM courses c
JOIN instructors i ON i.id = c.instructor_id
JOIN departments d ON d.id = c.dept_id
ORDER BY d.dept_name, c.id;


-- Q6: Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla (LEFT JOIN + GROUP BY).
SELECT c.id AS course_code,
       c.course_title,
       COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.course_title
ORDER BY student_count DESC, c.id;


-- Q7: Hər kursun orta qiymətini göstərin, yalnız ən azı 3 tələbəsi olan kurslar üçün (HAVING).
SELECT c.id AS course_code,
       c.course_title,
       ROUND(AVG(e.grade), 2) AS avg_grade,
       COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.course_title
HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY avg_grade DESC;


-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT s.id, s.student_name,
       COUNT(*) AS course_count
FROM enrollments e
JOIN students s ON s.id = e.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.id, s.student_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC;


-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tapın (alt sorğu).
SELECT s.id, s.student_name,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM students s
JOIN enrollments e ON e.student_id = s.id
GROUP BY s.id, s.student_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;


-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
SELECT s.id, s.student_name,
       SUM(c.credits) AS total_credits
FROM enrollments e
JOIN students s ON s.id = e.student_id
JOIN courses  c ON c.id = e.course_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.id, s.student_name
ORDER BY total_credits DESC, s.student_name;


-- Q11: UPDATE — qiymət səhv daxil edilib: S110-un Payız 2026-dakı ECON110 qiymətini 55-dən 65-ə dəyişin.
UPDATE enrollments
SET grade = 65
WHERE student_id = 'S110'
  AND course_id  = 'ECON110'
  AND semester   = 'Payız 2026'
RETURNING *;


-- Q12: DELETE — tələbə kursdan çıxır: S112 Payız 2026-da CS205 kursundan çıxır.
DELETE FROM enrollments
WHERE student_id = 'S112'
  AND course_id  = 'CS205'
  AND semester   = 'Payız 2026'
RETURNING *;