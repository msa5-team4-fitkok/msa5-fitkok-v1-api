-- 핏콕(FitKok) 테이블 생성 스크립트
-- 기준: ERD 설계서 0.2 (msa5-fitkok-v1-docs/docs/04-database-erd-design.html)
-- MySQL 8.0.16 이상 (CHECK 제약 사용). 실행하면 기존 테이블과 데이터를 지우고 다시 만듭니다.
-- users와 stores는 서로를 참조하므로 users의 직영점 외래키는 stores 생성 후에 추가합니다.

-- =========================================================
-- 기존 테이블 삭제 (생성의 역순)
-- users와 stores가 서로를 참조하므로 외래키 검사를 잠시 끕니다.
-- =========================================================
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `inquiries`;
DROP TABLE IF EXISTS `reviews`;
DROP TABLE IF EXISTS `payments`;
DROP TABLE IF EXISTS `order_item`;
DROP TABLE IF EXISTS `orders`;
DROP TABLE IF EXISTS `subscription_skips`;
DROP TABLE IF EXISTS `subscription_schedule_items`;
DROP TABLE IF EXISTS `subscription_schedules`;
DROP TABLE IF EXISTS `subscriptions`;
DROP TABLE IF EXISTS `carts_item`;
DROP TABLE IF EXISTS `carts`;
DROP TABLE IF EXISTS `supply_requests`;
DROP TABLE IF EXISTS `store_menu_soldouts`;
DROP TABLE IF EXISTS `store_stocks`;
DROP TABLE IF EXISTS `menu_ingredients`;
DROP TABLE IF EXISTS `ingredients`;
DROP TABLE IF EXISTS `menu_disease_tags`;
DROP TABLE IF EXISTS `disease_tags`;
DROP TABLE IF EXISTS `menus`;
DROP TABLE IF EXISTS `stores`;
DROP TABLE IF EXISTS `users`;

SET FOREIGN_KEY_CHECKS = 1;

-- =========================================================
-- 회원·직영점
-- =========================================================
CREATE TABLE `users` (
	`user_id`				BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '회원 번호',
	`email`					VARCHAR(100)	NOT NULL	COMMENT '로그인 ID',
	`password`				VARCHAR(100)	NOT NULL	COMMENT 'BCrypt 해시',
	`nickname`				VARCHAR(20)		NOT NULL	COMMENT '닉네임',
	`provider`				VARCHAR(10)		NOT NULL	COMMENT '가입 경로',
	`role`					VARCHAR(10)		NOT NULL	COMMENT '역할',
	`profile`				VARCHAR(255)	NULL		COMMENT '프로필 이미지 주소',
	`refresh_token`			VARCHAR(500)	NULL		COMMENT '리프레시 토큰',
	`is_withdraw`			BOOLEAN			NULL		COMMENT '탈퇴 상태',
	`withdrawn_at`			DATETIME		NULL		COMMENT '탈퇴 일시',
	`user_name`				VARCHAR(30)		NOT NULL	COMMENT '이름',
	`birth`					DATE			NULL		COMMENT '생년월일. 직영점 계정은 비움',
	`phone`					CHAR(13)		NOT NULL	COMMENT '전화번호',
	`gender`				CHAR(1)			NULL		COMMENT 'M, F. 직영점 계정은 비움',
	`addr1`					VARCHAR(50)		NULL		COMMENT '주소',
	`addr2`					VARCHAR(50)		NULL		COMMENT '상세 주소',
	`addr_number`			CHAR(6)			NULL		COMMENT '우편번호',
	`latitude`				DECIMAL(10,7)	NULL		COMMENT '등록한 위치의 위도',
	`longitude`				DECIMAL(10,7)	NULL		COMMENT '등록한 위치의 경도',
	`selected_store_id`		BIGINT			NULL		COMMENT '사용자가 고른 직영점',
	`store_id`				BIGINT			NULL		COMMENT '배달원의 소속 직영점',
	`hired_at`				DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`created_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`deleted_at`			DATETIME		NULL,
	PRIMARY KEY (`user_id`),
	UNIQUE KEY `uk_users_email` (`email`),
	UNIQUE KEY `uk_users_nickname` (`nickname`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `stores` (
	`store_id`				BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '직영점 번호',
	`user_id`				BIGINT			NOT NULL	COMMENT '직영점 로그인 계정',
	`name`					VARCHAR(100)	NOT NULL	COMMENT '직영점명',
	`dong`					VARCHAR(30)		NOT NULL	COMMENT '동. 동마다 1곳',
	`addr1`					VARCHAR(50)		NOT NULL	COMMENT '주소',
	`addr2`					VARCHAR(50)		NULL		COMMENT '상세 주소',
	`latitude`				DECIMAL(10,7)	NOT NULL	COMMENT '위도',
	`longitude`				DECIMAL(10,7)	NOT NULL	COMMENT '경도',
	`phone`					CHAR(13)		NOT NULL	COMMENT '전화번호',
	`status`				VARCHAR(20)		NOT NULL	COMMENT '운영중, 중지',
	`created_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`deleted_at`			DATETIME		NULL,
	PRIMARY KEY (`store_id`),
	UNIQUE KEY `uk_stores_user` (`user_id`),
	UNIQUE KEY `uk_stores_dong` (`dong`),
	CONSTRAINT `fk_stores_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) DEFAULT CHARSET = utf8mb4;

ALTER TABLE `users`
	ADD CONSTRAINT `fk_users_selected_store`	FOREIGN KEY (`selected_store_id`)	REFERENCES `stores` (`store_id`),
	ADD CONSTRAINT `fk_users_store`				FOREIGN KEY (`store_id`)			REFERENCES `stores` (`store_id`);

-- =========================================================
-- 메뉴
-- =========================================================
CREATE TABLE `menus` (
	`menu_id`				BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '메뉴 번호',
	`category_no`			TINYINT			NOT NULL	COMMENT '1 저당, 2 단백질, 3 지방, 4 칼로리',
	`name`					VARCHAR(100)	NOT NULL	COMMENT '메뉴명',
	`price`					BIGINT			NOT NULL	COMMENT '1인분 가격(원)',
	`note`					VARCHAR(200)	NULL		COMMENT '설명',
	`main_ingredient`		VARCHAR(200)	NULL		COMMENT '주재료',
	`image`					VARCHAR(200)	NULL		COMMENT '이미지 주소',
	`calories`				INT				NOT NULL	COMMENT '열량(kcal)',
	`sugar`					DECIMAL(5,1)	NOT NULL	COMMENT '당류(g)',
	`protein`				DECIMAL(5,1)	NOT NULL	COMMENT '단백질(g)',
	`fat`					DECIMAL(5,1)	NOT NULL	COMMENT '지방(g)',
	`is_sold_out`			BOOLEAN			NOT NULL	COMMENT '본사 품절',
	`created_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`deleted_at`			DATETIME		NULL,
	PRIMARY KEY (`menu_id`),
	KEY `idx_menus_category_no` (`category_no`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `disease_tags` (
	`disease_tag_id`		BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '질환 항목 번호',
	`name`					VARCHAR(50)		NOT NULL	COMMENT '질환 항목명',
	PRIMARY KEY (`disease_tag_id`),
	UNIQUE KEY `uk_disease_tags_name` (`name`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `menu_disease_tags` (
	`menu_id`				BIGINT			NOT NULL,
	`disease_tag_id`		BIGINT			NOT NULL,
	PRIMARY KEY (`menu_id`, `disease_tag_id`),
	CONSTRAINT `fk_menu_disease_tags_menu`	FOREIGN KEY (`menu_id`)			REFERENCES `menus` (`menu_id`),
	CONSTRAINT `fk_menu_disease_tags_tag`	FOREIGN KEY (`disease_tag_id`)	REFERENCES `disease_tags` (`disease_tag_id`)
) DEFAULT CHARSET = utf8mb4;

-- =========================================================
-- 재료·재고
-- =========================================================
CREATE TABLE `ingredients` (
	`ingredient_id`			BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '재료 번호',
	`name`					VARCHAR(100)	NOT NULL	COMMENT '재료명',
	`unit`					VARCHAR(10)		NOT NULL	COMMENT 'kg, 개 등',
	`is_active`				BOOLEAN			NOT NULL	DEFAULT TRUE	COMMENT '사용 여부',
	`created_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`deleted_at`			DATETIME		NULL,
	PRIMARY KEY (`ingredient_id`),
	UNIQUE KEY `uk_ingredients_name` (`name`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `menu_ingredients` (
	`menu_id`				BIGINT			NOT NULL,
	`ingredient_id`			BIGINT			NOT NULL,
	`amount`				DECIMAL(10,3)	NOT NULL	COMMENT '1인분 사용량(재료의 단위)',
	PRIMARY KEY (`menu_id`, `ingredient_id`),
	CONSTRAINT `ck_menu_ingredients_amount`		CHECK (`amount` > 0),
	CONSTRAINT `fk_menu_ingredients_menu`		FOREIGN KEY (`menu_id`)			REFERENCES `menus` (`menu_id`),
	CONSTRAINT `fk_menu_ingredients_ingredient`	FOREIGN KEY (`ingredient_id`)	REFERENCES `ingredients` (`ingredient_id`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `store_stocks` (
	`store_id`				BIGINT			NOT NULL,
	`ingredient_id`			BIGINT			NOT NULL,
	`quantity`				DECIMAL(12,3)	NOT NULL	COMMENT '현재 재고량',
	`updated_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`store_id`, `ingredient_id`),
	CONSTRAINT `ck_store_stocks_quantity`	CHECK (`quantity` >= 0),
	CONSTRAINT `fk_store_stocks_store`		FOREIGN KEY (`store_id`)		REFERENCES `stores` (`store_id`),
	CONSTRAINT `fk_store_stocks_ingredient`	FOREIGN KEY (`ingredient_id`)	REFERENCES `ingredients` (`ingredient_id`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `store_menu_soldouts` (
	`store_id`				BIGINT			NOT NULL,
	`menu_id`				BIGINT			NOT NULL,
	`created_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP	COMMENT '품절 처리 일시',
	PRIMARY KEY (`store_id`, `menu_id`),
	CONSTRAINT `fk_store_menu_soldouts_store`	FOREIGN KEY (`store_id`)	REFERENCES `stores` (`store_id`),
	CONSTRAINT `fk_store_menu_soldouts_menu`	FOREIGN KEY (`menu_id`)		REFERENCES `menus` (`menu_id`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `supply_requests` (
	`supply_request_id`		BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '요청 번호',
	`store_id`				BIGINT			NOT NULL	COMMENT '요청한 직영점',
	`content`				VARCHAR(500)	NOT NULL	COMMENT '필요한 재료와 양',
	`status`				VARCHAR(10)		NOT NULL	COMMENT '요청, 확인, 반려, 취소',
	`reject_reason`			VARCHAR(200)	NULL		COMMENT '반려 사유',
	`processed_at`			DATETIME		NULL		COMMENT '확인·반려 일시',
	`created_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`supply_request_id`),
	CONSTRAINT `fk_supply_requests_store`	FOREIGN KEY (`store_id`)	REFERENCES `stores` (`store_id`)
) DEFAULT CHARSET = utf8mb4;

-- =========================================================
-- 장바구니
-- =========================================================
CREATE TABLE `carts` (
	`cart_id`				BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '장바구니 번호',
	`user_id`				BIGINT			NOT NULL	COMMENT '회원',
	`cart_created_at`		DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`cart_updated_at`		DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`cart_deleted_at`		DATETIME		NULL,
	PRIMARY KEY (`cart_id`),
	UNIQUE KEY `uk_carts_user` (`user_id`),
	CONSTRAINT `fk_carts_user`	FOREIGN KEY (`user_id`)	REFERENCES `users` (`user_id`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `carts_item` (
	`cart_detail_id`			BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '항목 번호',
	`menu_id`				BIGINT			NOT NULL	COMMENT '메뉴',
	`cart_id`				BIGINT			NOT NULL	COMMENT '장바구니',
	`quantity`				INT				NOT NULL	COMMENT '수량',
	PRIMARY KEY (`cart_detail_id`),
	UNIQUE KEY `uk_carts_item_cart_menu` (`cart_id`, `menu_id`),
	CONSTRAINT `ck_carts_item_quantity`	CHECK (`quantity` BETWEEN 1 AND 20),
	CONSTRAINT `fk_carts_item_menu`		FOREIGN KEY (`menu_id`)	REFERENCES `menus` (`menu_id`),
	CONSTRAINT `fk_carts_item_cart`		FOREIGN KEY (`cart_id`)	REFERENCES `carts` (`cart_id`)
) DEFAULT CHARSET = utf8mb4;

-- =========================================================
-- 정기배송
-- =========================================================
CREATE TABLE `subscriptions` (
	`subscription_id`		BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '정기배송 번호',
	`user_id`				BIGINT			NOT NULL	COMMENT '신청한 회원',
	`start_date`			DATE			NOT NULL	COMMENT '시작일',
	`status`				VARCHAR(10)		NOT NULL	COMMENT '진행중, 해지',
	`addr1`					VARCHAR(50)		NOT NULL	COMMENT '배송 주소',
	`addr2`					VARCHAR(50)		NOT NULL	COMMENT '상세 주소',
	`addr_number`			CHAR(6)			NOT NULL	COMMENT '우편번호',
	`latitude`				DECIMAL(10,7)	NOT NULL	COMMENT '배송지 위도',
	`longitude`				DECIMAL(10,7)	NOT NULL	COMMENT '배송지 경도',
	`phone`					CHAR(13)		NOT NULL	COMMENT '연락처',
	`request_note`			VARCHAR(200)	NULL		COMMENT '요청 사항',
	`payment_method`		VARCHAR(20)		NOT NULL	COMMENT '주간 결제 수단',
	`cancel_reason`			VARCHAR(200)	NULL		COMMENT '해지 사유',
	`canceled_at`			DATETIME		NULL		COMMENT '해지 일시',
	`created_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`subscription_id`),
	CONSTRAINT `fk_subscriptions_user`	FOREIGN KEY (`user_id`)	REFERENCES `users` (`user_id`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `subscription_schedules` (
	`schedule_id`			BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '일정 번호',
	`subscription_id`		BIGINT			NOT NULL	COMMENT '정기배송',
	`day_of_week`			TINYINT			NOT NULL	COMMENT '1 월 ~ 7 일',
	`meal_type`				VARCHAR(10)		NOT NULL	COMMENT '아침, 점심, 저녁',
	`effective_from`		DATE			NOT NULL	COMMENT '적용 시작일',
	`effective_to`			DATE			NULL		COMMENT '적용 종료일. 비어 있으면 계속 적용',
	PRIMARY KEY (`schedule_id`),
	UNIQUE KEY `uk_schedules_day_meal` (`subscription_id`, `day_of_week`, `meal_type`, `effective_from`),
	CONSTRAINT `ck_schedules_day_of_week`	CHECK (`day_of_week` BETWEEN 1 AND 7),
	CONSTRAINT `fk_schedules_subscription`	FOREIGN KEY (`subscription_id`)	REFERENCES `subscriptions` (`subscription_id`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `subscription_schedule_items` (
	`schedule_id`			BIGINT			NOT NULL,
	`menu_id`				BIGINT			NOT NULL,
	`quantity`				INT				NOT NULL	COMMENT '수량',
	PRIMARY KEY (`schedule_id`, `menu_id`),
	CONSTRAINT `ck_schedule_items_quantity`	CHECK (`quantity` BETWEEN 1 AND 20),
	CONSTRAINT `fk_schedule_items_schedule`	FOREIGN KEY (`schedule_id`)	REFERENCES `subscription_schedules` (`schedule_id`) ON DELETE CASCADE,
	CONSTRAINT `fk_schedule_items_menu`		FOREIGN KEY (`menu_id`)		REFERENCES `menus` (`menu_id`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `subscription_skips` (
	`schedule_id`			BIGINT			NOT NULL,
	`skip_date`				DATE			NOT NULL	COMMENT '건너뛸 배송일',
	`created_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP	COMMENT '신청 일시',
	PRIMARY KEY (`schedule_id`, `skip_date`),
	CONSTRAINT `fk_skips_schedule`	FOREIGN KEY (`schedule_id`)	REFERENCES `subscription_schedules` (`schedule_id`) ON DELETE CASCADE
) DEFAULT CHARSET = utf8mb4;

-- =========================================================
-- 주문·결제
-- =========================================================
CREATE TABLE `orders` (
	`order_id`				BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '주문 번호',
	`store_id`				BIGINT			NOT NULL	COMMENT '접수한 직영점',
	`user_id`				BIGINT			NOT NULL	COMMENT '주문한 회원',
	`subscription_id`		BIGINT			NULL		COMMENT '정기배송 주문이면 그 신청',
	`order_status`			VARCHAR(20)		NOT NULL	COMMENT '주문접수, 배송완료, 취소',
	`order_type`			VARCHAR(10)		NOT NULL	COMMENT '정기, 일반',
	`delivery_date`			DATE			NOT NULL	COMMENT '배송일',
	`meal_type`				VARCHAR(10)		NOT NULL	COMMENT '아침, 점심, 저녁',
	`total_price`			BIGINT			NOT NULL	COMMENT '결제 금액',
	`order_addr1`			VARCHAR(50)		NOT NULL	COMMENT '배송 주소',
	`order_addr2`			VARCHAR(50)		NOT NULL	COMMENT '상세 주소',
	`order_number`			CHAR(6)			NOT NULL	COMMENT '우편번호',
	`latitude`				DECIMAL(10,7)	NOT NULL	COMMENT '배송지 위도',
	`longitude`				DECIMAL(10,7)	NOT NULL	COMMENT '배송지 경도',
	`phone`					CHAR(13)		NOT NULL	COMMENT '연락처',
	`request_note`			VARCHAR(200)	NULL		COMMENT '요청 사항',
	`cancel_reason`			VARCHAR(200)	NULL		COMMENT '취소 사유',
	`rider_id`				BIGINT			NULL		COMMENT '배차한 배달원',
	`assigned_at`			DATETIME		NULL		COMMENT '배차 일시',
	`delivered_at`			DATETIME		NULL		COMMENT '배송 완료 일시',
	`delivery_photo`		VARCHAR(200)	NULL		COMMENT '전달 사진 주소',
	`delivery_memo`			VARCHAR(200)	NULL		COMMENT '전달 메모',
	`order_at`				DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`order_updated_at`		DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`order_deleted_at`		DATETIME		NULL,
	PRIMARY KEY (`order_id`),
	UNIQUE KEY `uk_orders_subscription_round` (`subscription_id`, `delivery_date`, `meal_type`),
	KEY `idx_orders_store_date` (`store_id`, `delivery_date`, `meal_type`),
	KEY `idx_orders_user_date` (`user_id`, `delivery_date`),
	KEY `idx_orders_rider_date` (`rider_id`, `delivery_date`),
	CONSTRAINT `fk_orders_store`			FOREIGN KEY (`store_id`)		REFERENCES `stores` (`store_id`),
	CONSTRAINT `fk_orders_user`				FOREIGN KEY (`user_id`)			REFERENCES `users` (`user_id`),
	CONSTRAINT `fk_orders_subscription`		FOREIGN KEY (`subscription_id`)	REFERENCES `subscriptions` (`subscription_id`),
	CONSTRAINT `fk_orders_rider`			FOREIGN KEY (`rider_id`)		REFERENCES `users` (`user_id`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `order_item` (
	`order_item_id`			BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '주문 항목 번호',
	`order_id`				BIGINT			NOT NULL	COMMENT '주문',
	`menu_id`				BIGINT			NOT NULL	COMMENT '메뉴',
	`menu_name`				VARCHAR(100)	NOT NULL	COMMENT '주문 당시 메뉴명',
	`menu_quantity`			INT				NOT NULL	COMMENT '수량',
	`menu_price`			BIGINT			NOT NULL	COMMENT '주문 당시 1인분 가격',
	PRIMARY KEY (`order_item_id`),
	CONSTRAINT `fk_order_item_order`	FOREIGN KEY (`order_id`)	REFERENCES `orders` (`order_id`),
	CONSTRAINT `fk_order_item_menu`		FOREIGN KEY (`menu_id`)		REFERENCES `menus` (`menu_id`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `payments` (
	`payment_id`			BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '결제 번호',
	`order_id`				BIGINT			NULL		COMMENT '일반 주문',
	`subscription_id`		BIGINT			NULL		COMMENT '정기배송 주간 결제',
	`week_start_date`		DATE			NULL		COMMENT '정기배송 결제 대상 주의 월요일',
	`payment_price`			BIGINT			NOT NULL	COMMENT '결제 금액',
	`canceled_price`		BIGINT			NOT NULL	DEFAULT 0	COMMENT '취소한 금액(누계)',
	`payment_method`		VARCHAR(20)		NOT NULL	COMMENT '카드, 계좌이체 등',
	`payment_status`		VARCHAR(20)		NOT NULL	COMMENT '결제완료, 취소',
	`payment_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`canceled_at`			DATETIME		NULL		COMMENT '마지막 취소 일시',
	PRIMARY KEY (`payment_id`),
	UNIQUE KEY `uk_payments_subscription_week` (`subscription_id`, `week_start_date`),
	CONSTRAINT `ck_payments_target`			CHECK ((`order_id` IS NULL) <> (`subscription_id` IS NULL)),
	CONSTRAINT `fk_payments_order`			FOREIGN KEY (`order_id`)		REFERENCES `orders` (`order_id`),
	CONSTRAINT `fk_payments_subscription`	FOREIGN KEY (`subscription_id`)	REFERENCES `subscriptions` (`subscription_id`)
) DEFAULT CHARSET = utf8mb4;

-- =========================================================
-- 리뷰·문의
-- =========================================================
CREATE TABLE `reviews` (
	`review_id`				BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '글 번호',
	`user_id`				BIGINT			NOT NULL	COMMENT '작성자',
	`store_id`				BIGINT			NOT NULL	COMMENT '글을 받는 직영점',
	`order_item_id`			BIGINT			NOT NULL	COMMENT '대상 주문 항목',
	`content`				VARCHAR(500)	NOT NULL	COMMENT '내용',
	`rating`				TINYINT			NULL		COMMENT '평점',
	`image`					VARCHAR(200)	NULL		COMMENT '사진 주소',
	`reply`					VARCHAR(500)	NULL		COMMENT '직영점 답글',
	`replied_at`			DATETIME		NULL		COMMENT '답글 일시',
	`created_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`deleted_at`			DATETIME		NULL,
	PRIMARY KEY (`review_id`),
	KEY `idx_reviews_store_created` (`store_id`, `created_at`),
	CONSTRAINT `ck_reviews_rating`		CHECK (`rating` BETWEEN 1 AND 5),
	CONSTRAINT `fk_reviews_user`		FOREIGN KEY (`user_id`)			REFERENCES `users` (`user_id`),
	CONSTRAINT `fk_reviews_store`		FOREIGN KEY (`store_id`)		REFERENCES `stores` (`store_id`),
	CONSTRAINT `fk_reviews_order_item`	FOREIGN KEY (`order_item_id`)	REFERENCES `order_item` (`order_item_id`)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE `inquiries` (
	`inquiry_id`			BIGINT			NOT NULL	AUTO_INCREMENT	COMMENT '문의 번호',
	`user_id`				BIGINT			NOT NULL	COMMENT '작성자',
	`order_id`				BIGINT			NULL		COMMENT '관련 주문',
	`inquiry_type`			VARCHAR(20)		NOT NULL	COMMENT '문의 유형',
	`title`					VARCHAR(100)	NOT NULL	COMMENT '제목',
	`content`				VARCHAR(1000)	NOT NULL	COMMENT '내용',
	`status`				VARCHAR(10)		NOT NULL	COMMENT '접수, 답변완료',
	`answer`				VARCHAR(1000)	NULL		COMMENT '본사 답변',
	`answered_at`			DATETIME		NULL		COMMENT '답변 일시',
	`created_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME		NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`deleted_at`			DATETIME		NULL,
	PRIMARY KEY (`inquiry_id`),
	KEY `idx_inquiries_user_created` (`user_id`, `created_at`),
	CONSTRAINT `fk_inquiries_user`	FOREIGN KEY (`user_id`)		REFERENCES `users` (`user_id`),
	CONSTRAINT `fk_inquiries_order`	FOREIGN KEY (`order_id`)	REFERENCES `orders` (`order_id`)
) DEFAULT CHARSET = utf8mb4;
