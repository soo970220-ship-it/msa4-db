-- 1
SELECT
*
FROM titles;

-- 2
SELECT
	emp_id
FROM salaries
WHERE
    end_at IS null
   AND 
	 salary <= 60000000;


-- 3 

SELECT
	emp_id, salary
FROM  salaries sal
WHERE 
 sal.salary BETWEEN 60000000 AND 70000000
 AND end_at IS null;	


-- 4
SELECT
*
FROM employees
WHERE
 emp_id IN (10005,10010)
;

-- 5
SELECT
	title
	,title_code
FROM titles
WHERE
	title LIKE '%사%'
;

-- 6
SELECT
*
FROM employees
ORDER BY `name` ASC  
; 

-- 7
SELECT
emp_id,
AVG(salary) AS avg_sal
FROM salaries
GROUP BY emp_id
;


-- 8

SELECT
   emp_id,AVG(salary) avg_sal
FROM salaries
GROUP BY emp_id
  HAVING avg_sal BETWEEN 30000000 AND 50000000;

-- 9

SELECT
 	emp.emp_id 
 	,emp.`name`
 	,emp.gender
 FROM employees emp
 WHERE
   emp.emp_id IN
		(SELECT sal.emp_id
  			FROM salaries sal
  			GROUP BY sal.emp_id
			HAVING ave(sal.salary) >=70000000)
			AND ;



-- 10
SELECT emp.emp_id, emp.`name`
FROM employees emp
WHERE 
	emp.emp_id IN(
		SELECT tit.emp_id
		FROM title_emps tit
  		WHERE tit.title_code ='t005')
		;

