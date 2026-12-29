CREATE TABLE `users` (
	`user_id`			BIGINT				PRIMARY KEY	AUTO_INCREMENT,
	`email`				VARCHAR(100)		NOT NULL,
	`password`			VARCHAR(100)		NOT NULL,
	`nickname`			VARCHAR(20)			NOT NULL,
	`provider`			VARCHAR(10)			NOT NULL,
	`role`				VARCHAR(10)			NOT NULL,
	`profile`			VARCHAR(100)		NULL,
	`refresh_token`	VARCHAR(500)		NULL,
	`is_withdraw`		BOOLEAN				NULL,
	`withdrawn_at`		DATETIME				NULL,
	`user_name`			VARCHAR(30)			NOT NULL,
	`birth`				DATE					NOT NULL,
	`phone`				CHAR(13)				NOT NULL,
	`gender`				CHAR(1)				NOT NULL	COMMENT 'M , F',
	`addr1`				VARCHAR(50)			NULL,
	`addr2`				VARCHAR(50)			NULL,
	`addr_number`		CHAR(6)				NULL,
	`hired_at`			DATETIME				NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`created_at`		DATETIME				NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`		DATETIME				NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`deleted_at`		DATETIME				NULL
);

CREATE TABLE `stores` (
	`store_id`				BIGINT			PRIMARY KEY	AUTO_INCREMENT,
	`user_id`				BIGINT			NOT NULL,
	`category`				VARCHAR(100)	NOT NULL,
	`name`					VARCHAR(100)	NOT NULL,
	`phone`					CHAR(13)			NOT NULL,
	`min_order_amount`	BIGINT			NULL,
	`status`					VARCHAR(20)		NULL	COMMENT '영업중,영업완료',
	`created_at`			DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`deleted_at`			DATETIME			NULL
);


CREATE TABLE `posts` (
	`post_id`				BIGINT			PRIMARY KEY	AUTO_INCREMENT,
	`user_id`				BIGINT			NOT NULL,
	`title`					VARCHAR(100)	NOT NULL,
	`content`				VARCHAR(300)	NOT NULL,
	`created_at`			DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`deleted_at`			DATETIME			NULL
);


CREATE TABLE `menus` (
	`menu_id`				BIGINT			PRIMARY KEY	AUTO_INCREMENT,
	`store_id`				BIGINT			NOT NULL,
	`name`					VARCHAR(100)	NOT NULL,
	`price`					BIGINT			NOT NULL,
	`is_sild_out`			BOOLEAN			NOT NULL,
	`note`					VARCHAR(200)	NULL,
	`image`					VARCHAR(200)	NULL,
	`created_at`			DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`updated_at`			DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`deleted_at`			DATETIME			NULL
);

CREATE TABLE `orders` (
	`order_id`				BIGINT			PRIMARY KEY	AUTO_INCREMENT,
	`store_id`				BIGINT			NOT NULL,
	`user_id`				BIGINT			NOT NULL,
	`order_status`			VARCHAR(20)		NOT NULL	COMMENT '준비중,조리중,배송중',
	`total_price`			BIGINT			NOT NULL,
	`order_type`			VARCHAR(10)		NOT NULL	COMMENT '정기/일반',
	`order_addr1`			VARCHAR(50)		NOT NULL,
	`order_addr2`			VARCHAR(50)		NOT NULL,
	`order_number`			CHAR(6)			NOT NULL,
	`order_at`				DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`order_updated_at`	DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`order_deleted_at`	DATETIME			NULL
);

CREATE TABLE `order_item` (
	`order_item_id`		BIGINT			PRIMARY KEY	AUTO_INCREMENT,
	`order_id`				BIGINT			NOT NULL,
	`menu_id`				BIGINT			NOT NULL,
	`menu_name`				VARCHAR(100)	NOT NULL,
	`menu_quantity`		INT				NOT NULL,
	`menu_price`			INT				NOT NULL
);


CREATE TABLE `carts` (
	`cart_id`				BIGINT			PRIMARY KEY	AUTO_INCREMENT,
	`user_id`				BIGINT			NOT NULL,
	`store_id`				BIGINT			NOT NULL,
	`cart_created_at`		DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`cart_updated_at`		DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP,
	`cart_deleted_at`		DATETIME			NULL
);

CREATE TABLE `carts_item` (
	`cart_dtail_id`		BIGINT			PRIMARY KEY	AUTO_INCREMENT,
	`menu_id`				BIGINT			NOT NULL,
	`cart_id`				BIGINT			NOT NULL,
	`quantity`				INT				NOT NULL
);

CREATE TABLE `payments` (
	`payment_id`			BIGINT			PRIMARY KEY	AUTO_INCREMENT,
	`order_id`				BIGINT			NOT NULL,
	`payment_price`		INT				NOT NULL,
	`payment_method`		VARCHAR(20)		NOT NULL,
	`payment_status`		VARCHAR(20)		NOT NULL,
	`payment_at`			DATETIME			NOT NULL	DEFAULT CURRENT_TIMESTAMP
);



ALTER TABLE stores  ADD CONSTRAINT fk_stores_user  FOREIGN KEY (user_id)  REFERENCES users  (user_id);

ALTER TABLE posts   ADD CONSTRAINT fk_posts_user   FOREIGN KEY (user_id)  REFERENCES users  (user_id);

ALTER TABLE menus   ADD CONSTRAINT fk_menus_store  FOREIGN KEY (store_id) REFERENCES stores (store_id);

ALTER TABLE orders  ADD CONSTRAINT fk_orders_store FOREIGN KEY (store_id) REFERENCES stores (store_id),
						  ADD CONSTRAINT fk_orders_user  FOREIGN KEY (user_id)  REFERENCES users  (user_id);
						  
ALTER TABLE order_item  ADD CONSTRAINT fk_order_item_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
						  		ADD CONSTRAINT fk_order_item_menu  FOREIGN KEY (menu_id)  REFERENCES menus  (menu_id);						  
						  		
ALTER TABLE carts   ADD CONSTRAINT fk_carts_user   FOREIGN KEY (user_id)   REFERENCES users  (user_id),
						  ADD CONSTRAINT fk_carts_store  FOREIGN KEY (store_id)  REFERENCES stores (store_id);						  		

ALTER TABLE carts_item  ADD CONSTRAINT fk_carts_item_menu   FOREIGN KEY (menu_id)   REFERENCES menus (menu_id),
						  		ADD CONSTRAINT fk_carts_item_cart   FOREIGN KEY (cart_id)   REFERENCES carts (cart_id);						  								  
						  
ALTER TABLE payments    ADD CONSTRAINT fk_payments_order  	FOREIGN KEY (order_id) 	REFERENCES orders (order_id);						  


