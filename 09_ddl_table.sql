CREATE DATABASE mydb;
USE mydb;

-- --------
-- 테이블 생성
-- --------

--  모든 테이블의 기본사항 
--  PK 작성일 수정일 삭제일
-- PK(id) BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT
-- (UNSIGNED : 양수만쓴다는 뜻)

CREATE TABLE USERS(
  id				BIGINT  UNSIGNED PRIMARY KEY AUTO_INCREMENT
 , `name`  		VARCHAR(50) NOT null 
 ,	gender 		CHAR(1) NOT NULL COMMENT "M: 남자, F: 여자"
 , created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP()
 , update_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP()
 , delete_at 	DATETIME  
 );

-- -------------
-- 테이블 수정
-- -------------
-- 컬럼추가(수정해야할 곳, 추가할것이다,추가할것, 추가할 조건;)
ALTER TABLE users ADD COLUMN age INT UNSIGNED NOT NULL;
-- 컬럼 데이터 타입의 수정
-- ALTER TABLE [테이블명] MODIFY COLUMN[컬럼명 타입 제약조건];
ALTER TABLE users MODIFY COLUMN age BIGINT NOT NULL;
-- 컬럼삭제
ALTER TABLE users DROP COLUMN age ; 

-- 게시글 테이블
-- pk, 유저번호, 제목, 내용, 작성일, 수정일, 삭제일
CREATE TABLE posts(
	id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT
	,user_id BIGINT UNSIGNED NOT NULL
	,title VARCHAR(50) NOT NULL
	,content VARCHAR(1000) NOT NULL
	,created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP()
	,updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP()
	,deleted_at DATETIME
);

-- 제약조건(constraint) 추가/삭제
ALTER TABLE posts
ADD CONSTRAINT fk_posts_user_id
FOREIGN KEY (user_id) REFERENCES users(id);

ALTER TABLE posts DROP CONSTRAINT fk_posts_user_id;

-- ------------- 
--  AUTO_INCEREAMENT 값 변경
-- ----------------
ALTER TABLE users AUTO_INCREMENT = 1;
INSERT INTO users(`name`, gender ) VALUES('hong','F');

-- -------------------
-- 테이블의 모든 데이터를 깨끗하게 제거하는 문
-- --------------------
TRUNCATE TABLE users;

-- ------------------
-- 테이블 삭제
-- -------------------
-- fk 설정되어있을시 삭제x 하위테이블먼저 지우고 해야함
DROP TABLE posts;
DROP TABLE users;

-- 한번에 삭제시 하위테이블을 앞쪽으로(먼저 지워야할 테이블)
DROP TABLE posts, users;


