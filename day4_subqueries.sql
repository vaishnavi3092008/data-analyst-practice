USE practice;

-- Subquery: students above average marks
SELECT AVG(marks) FROM students;

SELECT name, marks
FROM students
WHERE marks > (SELECT AVG(marks) FROM students);

-- Subquery with IN / NOT IN
SELECT name FROM students
WHERE id IN (SELECT student_id FROM courses);

SELECT name FROM students
WHERE id NOT IN (SELECT student_id FROM courses);

-- NULL handling
SELECT * FROM students WHERE marks IS NULL;
SELECT * FROM students WHERE marks IS NOT NULL;
SELECT name, IFNULL(marks, 0) AS marks FROM students;

-- Below average and highest marks
SELECT name, marks FROM students
WHERE marks < (SELECT AVG(marks) FROM students);

SELECT name, marks FROM students
WHERE marks = (SELECT MAX(marks) FROM students);