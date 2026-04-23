-- SELECT 문
--  DML 중 하나로, 저장되어 있는 데이터를
--  조회하기위해 사용하는 쿼리

-- 조화한 데이터 중 특정 컬럼만 출력
-- `으로 감싸면, 컬럼으로써 인식시킨다 라는 의미

SELECT
 `name`
 ,gender
 ,emp_id
FROM employees;

-- 테이블 전체 컬럼 조회 : *(Asterisk)

SELECT *
FROM employees;

-- WHERE 절 : 특정 컬럼의 값이 일치한 데이터만 조회

SELECT *
FROM employees
WHERE emp_id = 10009;

SELECT *
from employees
WHERE `name`= '조은혜';


SELECT *
FROM employees
WHERE birth >= '1990-01-01';

SELECT *
FROM employees
WHERE fire_at IS NULL;

-- 출생년도가 1990년인 사원을 조회해주세요
SELECT
*
FROM employees
WHERE
     birth >= '1990-01-01'
 AND birth <= '1990-12-31'
 ;
 
--  이름이 '김철수' 또는 '정유리'인 사원을 조회해주세요
SELECT
	*
FROM employees
WHERE
     `name` = '조은혜'
  OR  `name` ='정유리'
;

-- 1990년 출생이거나, 이름이 '정유리'인 사원을 출력해 주세요.
SELECT	
	*
FROM employees
WHERE
   (		
		birth >= '1990-01-01' 
  AND birth <= '1990-12-31'
   )
	OR	`name` = '정유리'
	;
   
-- BETWEEN 연산자 : 지정한 범위 내의 데이터를 조회
--  굳이 퀄럼을 
SELECT	
	*
FROM employees
WHERE	
  birth BETWEEN '1990-01-01' AND '1990-12-31'  
; 

-- 사원번호가 10005, 10010인 사원을 조회해 주세요
-- IN 연산자: 다수의 지정한 값과 일치하는 데이터 조회
-- OR로도 가능하지만 IN으로하면 좀 더 간단해질 수도 있다
SELECT
*
FROM employees
WHERE
 emp_id IN (10005,10010)
;
   
SELECT
*
FROM employees
WHERE
emp_id = 10005
OR emp_id = 10010
;

-- LIKE절 : 문자열의 내용을 조회
-- % : 글자수와 상관없이 조회할 경우 사용
-- 이름이 우로 끝나는 사람을 조회
SELECT
*
FROM employees
WHERE
`name` LIKE '%우' 	
;
-- 이름에 우가 들어간사람을 조회
SELECT
*
FROM enployees
WHERE
'name' LIKE '%우%'
;

-- 이름이 우로 시작하는사람을 조회
SELECT
*
FROM employees
WHERE
`name` LIKE '우%'
;

--  _(언더바)의 개수만큼 글자수를 허용해서 조회
-- 중간에 우가 들어간 사람을 조회
-- ex) __우_ : 4개의 글자에서 3번째에 우가들어간 사람을 찾는다는 뜻 
SELECT
*
FROM employees
WHERE
 `name` LIKE '_우_'
 ;
 
-- ORDER BY 절 : 데이터를 정렬
-- 오름차순 : ASC  기본이 오름차순이라 생략가능 
-- 내림차순 : DESC
SELECT
*
FROM employees
ORDER BY `name`
; 

-- 중복 데이터가 있을 때 : 이름을 정렬한 후 생일을 재정렬하는법(콤마로 기준 설정)
--  이름은 오름차순 정렬하고 생일은 내림차순으로 정렬해 주세요
SELECT
*
FROM employees
ORDER BY `name`, birth DESC
; 

-- LIMIT 키워드, OFFSET 키워드
-- 출력 개수를 제한
SELECT
*
FROM employees
ORDER BY emp_id
LIMIT 10
;

-- 조회 결과에서 21번째부터 10개를 조회
SELECT
*
FROM employees
ORDER BY emp_id
LIMIT 10 OFFSET 20
;

-- LIMIT에서 부터를 먼저 적고 조회개수를 뒤에 적는다
SELECT
*
FROM employees
ORDER BY emp_id
LIMIT 20,10
;

-- 집계함수
-- SUM(컬럼): 해당컬럼의 합계를 출력
-- MAX(컬럼): 해당컬럼의 값 중 최대값을 출력
-- MIN(컬럼): 해당컬럼의 값 중 최소값을 출력
-- AVG(컬럼): 해당컬럼의 값의 평균을 출력
-- AS(알리아스)= 이 컬럼의 이름을 이렇게 바꾸겠다라는 뜻
-- (알리아스 생략가능)  
SELECT
	SUM(salary) AS sum_sal
	,MAX(salary)
	,MIN(salary)
	,AVG(salary)
FROM salaries
WHERE
 end_at IS NULL
;

-- COUNT(컬럼|| *) : 검색결과의 총 레코드 수를 출력
--  * : 총 레코드 수를 반환
SELECT
	COUNT(*)
FROM employees
;
--  컬럼명 : 검색 결과 중, 해당 컬럼의 값이 NULL이 아닌 레코드의 총 수를 출력 
(EX 퇴사한 사람)

SELECT
	COUNT(fire_at)
FROM employees
;

-- 현재 받고 있는 급여 중 가장 많이 받는급여와 가장적게 받는 급여를 출력
SELECT
	MAX(salary)
	,MIN(salary)
FROM salaries
WHERE 
	end_at IS NULL
;

-- DISTINCT 키워드: 검색결과에서 중복되는 레코드 없이 조회
SELECT DISTINCT
	emp_id
FROM salaries
;

-- GROUP BY 절,HAVING 절
-- 그룹으로 묶어서 조회 
-- 직책별 사원수	
SELECT
-- SELECT절에 작성하는 컬럼은
-- GROUP BY절에서 사용한 컬럼과
--  집계함수만 작성(표준 문법)
 title_code
 ,COUNT(*) AS cnt
FROM title_emps
WHERE
end_at IS NULL
GROUP BY title_code
;

-- 직책코드에 `02`가 포함된 직책별 사원수
SELECT
	title_code
	,COUNT(*) AS cnt
FROM title_emps
WHERE 
	end_at IS NULL
GROUP BY title_code
	HAVING title_code LIKE '%02%'
;

-- 직책별 사원수중 10000명 이상인 직책의 사원수를 출력
SELECT
	title_code
	,COUNT(*) AS cnt
FROM title_emps
WHERE 
	end_at IS NULL
GROUP BY title_code
	HAVING cnt>=10000
;


