-- 1
SELECT
*
FROM employees;

-- 2
SELECT
	emp_id
FROM salaries
WHERE
	salary <= 60000000;


-- 3

SELECT
	emp_id
FROM salaries
WHERE
	salary BETWEEN 60000000 AND 70000000 
GROUP BY emp_id;	


-- 4
SELECT
*
FROM employees
WHERE
 emp_id IN (10005,10010)
;

-- 5
SELECT
employees.emp_id
,employees.title_code
FROM title_emps
WHERE
`name` LIKE '%사%'
;

-- 6
SELECT
*
FROM employees
ORDER BY `name` ASC  
; 

-- 7
SELECT
emp_id
,AVG(salary)
FROM salaries
;


-- 8



-- 9


SELECT
 employees.emp_id
 ,employees.`name`
 ,employees.gender
FROM employees
WHERE
   salaries.salary IN (
	SELECT
	 salaries.salary 
	FROM salaries
	WHERE 
	
		
	)




-- 10
SELECT
	employees.emp_id
	,employees.`name`
FROM employees
WHERE
	employees.emp_id IN (
	SELECT
		title_emps.emp_id
	FROM title_emps
	WHERE
	title_emps.title_code='t005'
	);
