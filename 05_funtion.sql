-- 내장함수

-- 데이터 타입 변환함수

SELECT CAST(1234 AS CHAR(4));
SELECT CONVERT(1234, CHAR(4));
--  cast=convert
-- 바캐릭터 같은 경우 용량이커서 느리다

-- 제어 흐름 함수
SELECT
 	'name'
 	,gender
 	,if(gender = 'M','남자','여자') AS ko_gender
 FROM	employees
 ;
 
--  IFNULL(수식1,수식2)
-- 수식1이 NULL이면 수식2를 반환, 아니면 수식1을 반환
SELECT
	IFNULL(fire_at, '재직중')
FROM employees
;	

-- NULLIF(수식1,수식2)
-- 수식1과수식2를 비교, 같으면 NULL을반환, 다르면 수식1을 반환
SELECT
	NULLIF(gender,'M')
	FROM employees
	;

-- 	CASE ~ WHEN ~ ELSE ~END
--  다중분기 위해 사용
SELECT
	CASE gender
	   WHEN 'M' THEN '남자'
	   WHEN 'Z' THEN '선택안함'
	   ELSE '여자'
	END AS ko_gender
FROM employees	
;		

-- ------
-- 문자열함수
-- -------
-- 문자열 연결
SELECT CONCAT('안녕',' ','하세요.')
-- 중간에 띄어서 넣으면 띄어쓰기 됨
SELECT CONCAT(`name`, gender) FROM employees;

-- 구분자로 문자열 연결
SELECT CONCAT_WS(',',','하세요'.');
SELECT CONCAT_WS(',',`name`,gender)FROM employees;

-- 숫자에 자릿수(,)표시하여소수점 자리수까지 표현
-- (콤마가 들어가면 숫자가 아닌 문자열임)
SELECT FORM(salary, 1) FROM salaris; 

-- 문자열의 왼쪽부터 길이만큼 잘라 반환
SELECT LEFT('123456',2);
SELECT RIGHT('123456',2);

-- left는 12, right는56

-- 영어를 대/소문자로 변경
select upper('asdEs'),lower('asdEs');

-- 문자열의 좌/우에 문자열 길이만큼 채울 문자열을 삽입
SELECT LPAD(emp_id,10,'0')FROM employees;
SELECT RPAD(emp_id,10,'0')FROM employees;

-- 좌우공백 제거 trim은 양쪽 ㅣltrim은 왼쪽 공백제거
SELECT TRIM(' sdsd ');
SELECT LTRIM(' sdsd '), RTRIM(' sdsd ');

-- 'abcdab' 오른쪽ab지우기, 왼쪽ab지우기,양쪽ab지우기
SELECT TRIM(LEADING 'ab' FROM 'abcdab');
SELECT TRIM(TRAILING 'ab' FROM 'abcdab');
SELECT TRIM(BOTH 'ab' FROM 'abcdab');

-- 문자열 시작위치에서 길이만큼 잘라서 반환
-- 세번째부터 두번째까지 잘라서 반환 = cd
SELECT SUBSTRING('abcdef', 3, 2);

-- 왼쪽부터 구분자가 횟수번째 만큼 나오면 그 이후 버림
-- 횟수가 음수면 오른쪽부터
SELECT SUBSTRING_INDEX('meerkat_HTML_CSS.html'
,'.',1) AS txt;

-- ---------
-- 수학함수(리턴이 숫자라는것)
-- ------
-- 올림, 반올림, 버림
SELECT CEILING(1.4),ROUND(1.5), FLOOR(1.6);

-- 소수점기준으로 특정 자리까지 구하고 나머지는 버림
-- 정수로 자르려면 0으로 하면 됨
SELECT TRUNCATE(1.123,2);
 
-- ------
-- 날짜 및 시간 관련 함수
-- 현재 날짜 시간 반환(yyyy-mm-dd  ff:mi:ss)
SELECT NOW(); 

-- 데이터 타입의 값을 `YYYY-MM-DD` 양식으로 변환
-- NOW을 DATE로 감쌈
SELECT DATE(NOW());

-- 날짜1에 단위기간에 따라 더한 날짜를 반환
-- 달: MONTH 일: DAY 시: HOUR 분: MINUTE 초: SECOND 다 가능
SELECT ADDDATE(NOW(), INTERVAL 1 YEAR);

-- ---------
-- 집계함수
-- ---------

-- ------
-- 순위함수 (속도가 좀 느림)
-- ------
-- REAK() OVER(ORDER BY 컬럼 ASC/DESC)
-- 지정한 컬럼을 기준으로 순위를 매겨 반환
-- 동일한 값이 있는경우 동일한 순위를 부여
SELECT
	emp_id
	,salary
	,ROW_NUMBER() OVER(ORDER BY salary DESC) AS sal_rank
FROM salaries
LIMIT 10;

SELECT
	emp_id
	,salary
	,ROW_NUMBER() OVER(ORDER BY salary DESC) AS `row_num`
FROM salaries
WHERE
	end_at IS null
LIMIT 10
; 













