USE practice;
SELECT name, marks,
  CASE
    WHEN marks >= 85 THEN 'Distinction'
    WHEN marks >= 70 THEN 'Pass'
    WHEN marks IS NULL THEN 'No marks'
    ELSE 'Fail'
  END AS result
FROM students;
SELECT
  CASE
    WHEN marks >= 85 THEN 'Distinction'
    WHEN marks >= 70 THEN 'Pass'
    WHEN marks IS NULL THEN 'No marks'
    ELSE 'Fail'
  END AS result,
  COUNT(*) AS total_students
FROM students
GROUP BY result;
SELECT name,
  UPPER(name) AS name_upper,
  LENGTH(name) AS name_length,
  LEFT(name, 3) AS first_3_letters,
  CONCAT(name, ' - ', city) AS name_city
FROM students;
SELECT CURDATE() AS today,
  YEAR(CURDATE()) AS this_year,
  MONTHNAME(CURDATE()) AS this_month,
  DATEDIFF('2026-12-31', CURDATE()) AS days_left_in_year;