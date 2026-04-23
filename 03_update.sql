-- update문
-- DML 중 하나로 저장되어있는 기존 데이터를 수정하기위해 사용하는 쿼리
-- UPEATE 테이블명
-- SET	
-- 	컬럼1=값1
-- 	,컬럼2 = 값2
-- 		[...]
-- 	[WHERE]
-- UPDATE절을 할때 WHERE을 절대로 빼먹으면 안됨 
-- 조건을 적지않을 경우 모든 레코드가 수정
-- 실수를 방지하기위해 WHERE절을 먼저 작성하고 SET절을 작성하는 것을 추천

UPDATE employees
SET
	`name` = '둘리'
WHERE 
	emp_id = 100005
;

SELECT
*
FROM employees
WHERE 
emp_id = 100005
;

-- 1000005번 사원의 생일을 '2020-01-01', 이름을 '마이콜로'변경해 주세요

UPDATE employees
SET 
 birth='2020-01-01'
 ,`name`='마이콜' 
WHERE
 emp_id = 100005
;

SELECT *
FROM employees
WHERE 
	emp_id = 100005;

