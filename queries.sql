-- Task 3: Multi-Table Operations & Joins

-- Exercise 1
SELECT e.emp_no,
CONCAT(e.first_name,' ',e.last_name) AS employee,
d.dept_name
FROM employees e
JOIN dept_emp de ON e.emp_no=de.emp_no
JOIN departments d ON de.dept_no=d.dept_no
WHERE de.to_date='9999-01-01'
LIMIT 5;

-- Exercise 2
SELECT e.emp_no,
CONCAT(e.first_name,' ',e.last_name) AS employee,
CONCAT(m.first_name,' ',m.last_name) AS manager
FROM employees e
LEFT JOIN dept_manager dm
ON e.emp_no=dm.emp_no
LEFT JOIN employees m
ON dm.emp_no=m.emp_no
LIMIT 5;

-- Exercise 3
SELECT emp_no,status
FROM active_employees
UNION ALL
SELECT emp_no,status
FROM former_employees;

-- Exercise 4
SELECT emp_no,
first_name,
(
SELECT salary
FROM salaries s
WHERE s.emp_no=e.emp_no
ORDER BY to_date DESC
LIMIT 1
) AS current_salary
FROM employees e
LIMIT 5;

-- Exercise 5
SELECT DISTINCT title
FROM titles
ORDER BY title;

-- Exercise 6
SELECT d.dept_name,
SUM(CASE WHEN e.gender='F' THEN 1 ELSE 0 END) AS female_count,
SUM(CASE WHEN e.gender='M' THEN 1 ELSE 0 END) AS male_count
FROM employees e
JOIN dept_emp de
ON e.emp_no=de.emp_no
JOIN departments d
ON de.dept_no=d.dept_no
GROUP BY d.dept_name
HAVING COUNT(*)>1000;