-- INSERT문
-- DML중 하나로 신규 데이터를 저장하기 위해 사용하는 쿼리
-- INSERT INTO 테이블명[(컬럼1,컬럼2..)]
-- VALUES(값1, 값2...);
INSERT INTO employees(
`name`
,birth
,gender
,hire_at
,fire_at
,sup_id
,created_at
,updated_at
,emp_id
)
VALUES(
	'장수린'
	,'1997-02-20'
	,'M'
	, NOW()
	, null
	, null
	, NOW()
	, NOW()
	, 100001
);
-- 
SELECT
*
FROM employees
ORDER BY emp_id DESC
LIMIT 10;

INSERT INTO title_emps(

,emp_id
)