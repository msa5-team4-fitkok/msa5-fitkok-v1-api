-- 핏콕(FitKok) 더미데이터
-- db/schema/261229-create-init.sql을 먼저 실행한 뒤, 빈 테이블에 실행하세요.
-- 모든 계정의 비밀번호: test1234! (BCrypt 해시)
-- 계정: 1~3 본사(SUPER), 4~8 직영점, 9~13 배달원, 14~30 사용자 (4번부터 role은 NORMAL)
-- 주문·결제 데이터는 2026-12-31 09:30 시점을 기준으로 만들었습니다.

-- users
INSERT INTO `users` (`user_id`, `email`, `password`, `nickname`, `provider`, `role`, `profile`, `refresh_token`, `is_withdraw`, `withdrawn_at`, `user_name`, `birth`, `phone`, `gender`, `addr1`, `addr2`, `addr_number`, `latitude`, `longitude`, `selected_store_id`, `store_id`, `hired_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'admin01@fitkok.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '본사관리자1', 'NONE', 'SUPER', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile13.jpg', NULL, FALSE, NULL, '김태호', '1991-11-22', '010-1131-2217', 'M', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-01 09:20:00', '2026-11-01 09:20:00', '2026-11-01 09:20:00', NULL),
(2, 'admin02@fitkok.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '본사관리자2', 'NONE', 'SUPER', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile2.jpg', NULL, FALSE, NULL, '이정민', '2003-05-07', '010-1262-2434', 'F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-01 09:35:00', '2026-11-01 09:35:00', '2026-11-01 09:35:00', NULL),
(3, 'admin03@fitkok.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '본사관리자3', 'NONE', 'SUPER', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile12.jpg', NULL, FALSE, NULL, '박성훈', '1976-07-28', '010-1393-2651', 'M', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-02 12:14:00', '2026-11-02 12:14:00', '2026-11-02 12:14:00', NULL),
(4, 'store01@fitkok.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '핏콕범어점', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile6.jpg', NULL, FALSE, NULL, '핏콕 범어점', NULL, '010-1524-2868', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-02 18:51:00', '2026-11-02 18:51:00', '2026-11-02 18:51:00', NULL),
(5, 'store02@fitkok.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '핏콕삼덕점', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile19.jpg', NULL, FALSE, NULL, '핏콕 삼덕점', NULL, '010-1655-3085', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-03 16:35:00', '2026-11-03 16:35:00', '2026-11-03 16:35:00', NULL),
(6, 'store03@fitkok.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '핏콕침산점', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile20.jpg', NULL, FALSE, NULL, '핏콕 침산점', NULL, '010-1786-3302', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-03 15:50:00', '2026-11-03 15:50:00', '2026-11-03 15:50:00', NULL),
(7, 'store04@fitkok.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '핏콕상인점', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile6.jpg', NULL, FALSE, NULL, '핏콕 상인점', NULL, '010-1917-3519', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-04 13:37:00', '2026-11-04 13:37:00', '2026-11-04 13:37:00', NULL),
(8, 'store05@fitkok.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '핏콕신암점', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile8.jpg', NULL, FALSE, NULL, '핏콕 신암점', NULL, '010-2048-3736', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-04 16:39:00', '2026-11-04 16:39:00', '2026-11-04 16:39:00', NULL),
(9, 'user09@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '민첩배달', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile5.jpg', NULL, FALSE, NULL, '최동욱', '1996-03-11', '010-2179-3953', 'M', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-05 09:34:00', '2026-11-05 09:34:00', '2026-11-05 09:34:00', NULL),
(10, 'user10@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '새벽바람', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile22.jpg', NULL, FALSE, NULL, '정해인', '1986-05-28', '010-2310-4170', 'F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-05 12:26:00', '2026-11-05 12:26:00', '2026-11-05 12:26:00', NULL),
(11, 'user11@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '골목대장', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile24.jpg', NULL, FALSE, NULL, '강민석', '2000-02-10', '010-2441-4387', 'M', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-06 09:17:00', '2026-11-06 09:17:00', '2026-11-06 09:17:00', NULL),
(12, 'user12@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '달서라이더', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile10.jpg', NULL, FALSE, NULL, '윤재호', '2002-04-22', '010-2572-4604', 'M', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-06 16:28:00', '2026-11-06 16:28:00', '2026-11-06 16:28:00', NULL),
(13, 'user13@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '동구번개', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile30.jpg', NULL, FALSE, NULL, '장미란', '1983-08-23', '010-2703-4821', 'F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-07 15:38:00', '2026-11-07 15:38:00', '2026-11-07 15:38:00', NULL),
(14, 'user14@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '건강밥상', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile5.jpg', NULL, FALSE, NULL, '김민준', '1975-11-09', '010-2834-5038', 'M', '대구광역시 수성구 달구벌대로 2445', '101동 604호', '42020', 35.8568585, 128.6252823, NULL, NULL, '2026-11-07 15:46:00', '2026-11-07 15:46:00', '2026-11-07 15:46:00', NULL),
(15, 'user15@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '저당생활', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile20.jpg', NULL, FALSE, NULL, '이서연', '1999-12-13', '010-2965-5255', 'F', '대구광역시 중구 달구벌대로 2120', '102동 1102호', '41940', 35.8634018, 128.6024697, NULL, NULL, '2026-11-08 14:45:00', '2026-11-08 14:45:00', '2026-11-08 14:45:00', NULL),
(16, 'user16@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '단백질러', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile1.jpg', NULL, FALSE, NULL, '박도윤', '1980-05-17', '010-3096-5472', 'M', '대구광역시 북구 침산로 142', '103동 802호', '41600', 35.8924873, 128.5862742, NULL, NULL, '2026-11-08 12:36:00', '2026-11-08 12:36:00', '2026-11-08 12:36:00', NULL),
(17, 'user17@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '샐러드퀸', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile16.jpg', NULL, FALSE, NULL, '최서윤', '1989-08-10', '010-3227-5689', 'F', '대구광역시 달서구 월배로 236', '104동 304호', '42790', 35.8133831, 128.5389257, NULL, NULL, '2026-11-09 12:35:00', '2026-11-09 12:35:00', '2026-11-09 12:35:00', NULL),
(18, 'user18@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '헬스시우', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile26.jpg', NULL, FALSE, NULL, '정시우', '1975-11-24', '010-3358-5906', 'M', '대구광역시 동구 아양로 59', '101동 1301호', '41200', 35.879645, 128.6206987, NULL, NULL, '2026-11-09 18:56:00', '2026-11-09 18:56:00', '2026-11-09 18:56:00', NULL),
(19, 'user19@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '하은별', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile20.jpg', NULL, FALSE, NULL, '강하은', '1979-09-13', '010-3489-6123', 'F', '대구광역시 수성구 달구벌대로 2450', '102동 602호', '42020', 35.8582193, 128.6272666, NULL, NULL, '2026-11-10 16:58:00', '2026-11-10 16:58:00', '2026-11-10 16:58:00', NULL),
(20, 'user20@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '주원짱', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile9.jpg', NULL, FALSE, NULL, '조주원', '1984-02-04', '010-3620-6340', 'M', '대구광역시 중구 달구벌대로 2125', '103동 203호', '41940', 35.863796, 128.601547, NULL, NULL, '2026-11-10 09:46:00', '2026-11-10 09:46:00', '2026-11-10 09:46:00', NULL),
(21, 'user21@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '지우개', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile6.jpg', NULL, FALSE, NULL, '윤지우', '1983-01-18', '010-3751-6557', 'F', '대구광역시 북구 침산로 147', '104동 1002호', '41600', 35.8862462, 128.5905168, NULL, NULL, '2026-11-11 15:08:00', '2026-11-11 15:08:00', '2026-11-11 15:08:00', NULL),
(22, 'user22@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '지호랑', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile1.jpg', NULL, FALSE, NULL, '장지호', '1993-03-05', '010-3882-6774', 'M', '대구광역시 달서구 월배로 241', '101동 201호', '42790', 35.8145885, 128.5367696, NULL, NULL, '2026-11-11 11:23:00', '2026-11-11 11:23:00', '2026-11-11 11:23:00', NULL),
(23, 'user23@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '서현', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile7.jpg', NULL, FALSE, NULL, '임서현', '1994-03-27', '010-4013-6991', 'F', '대구광역시 동구 아양로 64', '102동 1502호', '41200', 35.8878939, 128.6289662, NULL, NULL, '2026-11-12 16:27:00', '2026-11-12 16:27:00', '2026-11-12 16:27:00', NULL),
(24, 'user24@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '준서킹', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile29.jpg', NULL, FALSE, NULL, '한준서', '1981-06-23', '010-4144-7208', 'M', '대구광역시 수성구 달구벌대로 2455', '103동 403호', '42020', 35.864423, 128.6245627, NULL, NULL, '2026-11-12 11:21:00', '2026-11-12 11:21:00', '2026-11-12 11:21:00', NULL),
(25, 'user25@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '민트초코', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile9.jpg', NULL, FALSE, NULL, '오민서', '1999-11-23', '010-4275-7425', 'F', '대구광역시 중구 달구벌대로 2130', '104동 303호', '41940', 35.8612275, 128.60259, NULL, NULL, '2026-11-13 12:45:00', '2026-11-13 12:45:00', '2026-11-13 12:45:00', NULL),
(26, 'user26@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '예준', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile9.jpg', NULL, FALSE, NULL, '서예준', '2001-03-08', '010-4406-7642', 'M', '대구광역시 북구 침산로 152', '101동 1502호', '41600', 35.8939736, 128.5824418, NULL, NULL, '2026-11-13 10:31:00', '2026-11-13 10:31:00', '2026-11-13 10:31:00', NULL),
(27, 'user27@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '하윤', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile19.jpg', NULL, FALSE, NULL, '신하윤', '1987-06-27', '010-4537-7859', 'F', '대구광역시 달서구 월배로 246', '102동 502호', '42790', 35.8234009, 128.53465, NULL, NULL, '2026-11-14 18:15:00', '2026-11-14 18:15:00', '2026-11-14 18:15:00', NULL),
(28, 'user28@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '도현', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile10.jpg', NULL, FALSE, NULL, '권도현', '2002-08-28', '010-4668-8076', 'M', '대구광역시 동구 아양로 69', '103동 204호', '41200', 35.8855674, 128.6262934, NULL, NULL, '2026-11-14 10:04:00', '2026-11-14 10:04:00', '2026-11-14 10:04:00', NULL),
(29, 'user29@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '지유', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile18.jpg', NULL, FALSE, NULL, '황지유', '1975-11-16', '010-4799-8293', 'F', '대구광역시 수성구 달구벌대로 2460', '104동 1102호', '42020', 35.8564056, 128.6274721, NULL, NULL, '2026-11-15 12:39:00', '2026-11-15 12:39:00', '2026-11-15 12:39:00', NULL),
(30, 'user30@example.com', '$2a$10$pIo1hHIUBfY1XdN718gZbOfULEYu0jO1.vgQPxmUr4XhKZaz16qSS', '현우', 'NONE', 'NORMAL', 'https://minio.api.meerkat.p-e.kr/msa5-team4/users/profiles/profile24.jpg', NULL, FALSE, NULL, '안현우', '1996-07-10', '010-4930-8510', 'M', '대구광역시 중구 달구벌대로 2135', '101동 1201호', '41940', 35.86056, 128.5993704, NULL, NULL, '2026-11-15 13:16:00', '2026-11-15 13:16:00', '2026-11-15 13:16:00', NULL);

-- stores
INSERT INTO `stores` (`store_id`, `user_id`, `name`, `dong`, `addr1`, `addr2`, `latitude`, `longitude`, `phone`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 4, '핏콕 범어점', '범어동', '대구광역시 수성구 달구벌대로 2435', '1층', 35.8592, 128.6251, '053-700-1000', '운영중', '2026-11-15 10:00:00', '2026-11-15 10:00:00', NULL),
(2, 5, '핏콕 삼덕점', '삼덕동', '대구광역시 중구 달구벌대로 2109', '1층', 35.8662, 128.6045, '053-711-1123', '운영중', '2026-11-15 10:00:00', '2026-11-15 10:00:00', NULL),
(3, 6, '핏콕 침산점', '침산동', '대구광역시 북구 침산로 130', '1층', 35.8902, 128.5868, '053-722-1246', '운영중', '2026-11-15 10:00:00', '2026-11-15 10:00:00', NULL),
(4, 7, '핏콕 상인점', '상인동', '대구광역시 달서구 월배로 223', '1층', 35.8184, 128.5379, '053-733-1369', '운영중', '2026-11-15 10:00:00', '2026-11-15 10:00:00', NULL),
(5, 8, '핏콕 신암점', '신암동', '대구광역시 동구 아양로 45', '1층', 35.8836, 128.6243, '053-744-1492', '운영중', '2026-11-15 10:00:00', '2026-11-15 10:00:00', NULL);

-- users의 직영점 연결 (stores 입력 후)
UPDATE `users` SET `store_id` = 1 WHERE `user_id` = 9;
UPDATE `users` SET `store_id` = 2 WHERE `user_id` = 10;
UPDATE `users` SET `store_id` = 3 WHERE `user_id` = 11;
UPDATE `users` SET `store_id` = 4 WHERE `user_id` = 12;
UPDATE `users` SET `store_id` = 5 WHERE `user_id` = 13;
UPDATE `users` SET `selected_store_id` = 1 WHERE `user_id` IN (14, 19, 24, 29);
UPDATE `users` SET `selected_store_id` = 2 WHERE `user_id` IN (15, 20, 25, 30);
UPDATE `users` SET `selected_store_id` = 3 WHERE `user_id` IN (16, 21, 26);
UPDATE `users` SET `selected_store_id` = 4 WHERE `user_id` IN (17, 22, 27);
UPDATE `users` SET `selected_store_id` = 5 WHERE `user_id` IN (18, 23, 28);

-- menus
INSERT INTO `menus` (`menu_id`, `category_no`, `name`, `price`, `note`, `main_ingredient`, `image`, `calories`, `sugar`, `protein`, `fat`, `is_sold_out`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, '곤약 비빔밥', 8500, '곤약밥으로 당을 줄인 비빔밥', '곤약, 계란, 시금치', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu1.jpg', 380, 4.2, 18, 9.5, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(2, 1, '두부면 야채볶음', 8900, '밀가루 대신 두부면', '두부면, 브로콜리', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu2.jpg', 350, 3.8, 22, 12, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(3, 1, '현미 버섯 덮밥', 8200, '현미밥과 버섯', '현미, 버섯', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu3.jpg', 420, 5.1, 15, 8, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(4, 1, '저당 닭갈비', 9500, '설탕 없이 양념한 닭갈비', '닭가슴살, 양배추', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu4.jpg', 430, 4.5, 35, 11, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(5, 1, '저당 메밀 샐러드', 8700, '메밀면 샐러드', '메밀면, 채소', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu5.jpg', 390, 3.5, 16, 7.5, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(6, 2, '닭가슴살 샐러드', 8900, '수비드 닭가슴살 샐러드', '닭가슴살, 채소', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu6.jpg', 320, 6, 34, 8, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(7, 2, '소고기 현미 도시락', 11900, '우둔살 구이와 현미밥', '소고기, 현미', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu7.jpg', 560, 5.5, 42, 16, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(8, 2, '연어 포케', 12500, '생연어와 현미 포케', '연어, 현미', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu8.jpg', 520, 7.2, 33, 18, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(9, 2, '닭가슴살 스테이크', 9900, '구운 닭가슴살과 채소', '닭가슴살, 브로콜리', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu9.jpg', 450, 4, 45, 10, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(10, 2, '계란 두부 덮밥', 7900, '계란과 두부 덮밥', '계란, 두부', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu10.jpg', 440, 5.8, 28, 14, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(11, 3, '아보카도 연어 샐러드', 12900, '불포화지방 위주 샐러드', '연어, 아보카도', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu11.jpg', 480, 4.8, 28, 30, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(12, 3, '저지방 닭죽', 7500, '기름기를 뺀 닭죽', '닭가슴살, 현미', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu12.jpg', 340, 2, 24, 4, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(13, 3, '버섯 두부 스테이크', 9200, '식물성 스테이크', '두부, 버섯', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu13.jpg', 380, 5, 25, 9, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(14, 3, '흰살생선 구이 도시락', 10900, '대구살 구이', '대구, 현미', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu14.jpg', 420, 3.2, 36, 6, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(15, 3, '올리브 채소 파스타', 9800, '올리브유 파스타', '통밀면, 채소', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu15.jpg', 510, 6.5, 17, 19, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(16, 4, '칼로리컷 곤약 국수', 6900, '300kcal 이하 국수', '곤약, 채소', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu16.jpg', 210, 4, 9, 3, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(17, 4, '닭가슴살 월남쌈', 9400, '라이스페이퍼 월남쌈', '닭가슴살, 채소', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu17.jpg', 360, 8, 27, 7, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(18, 4, '토마토 해산물 스튜', 10500, '토마토 베이스 스튜', '새우, 토마토', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu18.jpg', 330, 9.5, 26, 8.5, TRUE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(19, 4, '고구마 닭가슴살 도시락', 8800, '고구마와 닭가슴살', '고구마, 닭가슴살', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu19.jpg', 430, 11, 32, 6, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL),
(20, 4, '그릭요거트 과일볼', 6800, '가벼운 아침 메뉴', '그릭요거트, 과일', 'https://minio.api.meerkat.p-e.kr/msa5-team4/menus/menu20.jpg', 290, 14, 17, 8, FALSE, '2026-11-16 09:00:00', '2026-11-16 09:00:00', NULL);

-- disease_tags
INSERT INTO `disease_tags` (`disease_tag_id`, `name`) VALUES
(1, '당뇨'),
(2, '고혈압'),
(3, '고지혈증'),
(4, '비만'),
(5, '신장질환');

-- menu_disease_tags
INSERT INTO `menu_disease_tags` (`menu_id`, `disease_tag_id`) VALUES
(1, 1),
(1, 4),
(2, 1),
(2, 4),
(3, 3),
(4, 1),
(5, 1),
(5, 3),
(6, 3),
(6, 4),
(9, 1),
(11, 1),
(11, 2),
(12, 1),
(12, 2),
(12, 3),
(12, 4),
(13, 1),
(13, 2),
(13, 3),
(13, 4),
(14, 1),
(14, 2),
(14, 3),
(15, 2),
(16, 1),
(16, 3),
(16, 4),
(17, 3),
(17, 4),
(18, 3),
(18, 4),
(19, 3),
(20, 3),
(20, 4);

-- store_menu_soldouts
INSERT INTO `store_menu_soldouts` (`store_id`, `menu_id`, `created_at`) VALUES
(1, 8, '2026-12-30 20:00:00'),
(2, 11, '2026-12-30 20:00:00'),
(3, 20, '2026-12-30 20:00:00');

-- supply_requests
INSERT INTO `supply_requests` (`supply_request_id`, `store_id`, `content`, `status`, `reject_reason`, `processed_at`, `created_at`, `updated_at`) VALUES
(1, 1, '닭가슴살 20kg, 브로콜리 10kg', '확인', NULL, '2026-12-20 10:00:00', '2026-12-19 17:00:00', '2026-12-20 10:00:00'),
(2, 2, '현미 30kg', '확인', NULL, '2026-12-23 09:30:00', '2026-12-22 16:00:00', '2026-12-23 09:30:00'),
(3, 3, '아보카도 500개', '반려', '요청 수량이 너무 많습니다. 다시 요청해 주세요.', '2026-12-27 11:00:00', '2026-12-26 18:00:00', '2026-12-27 11:00:00'),
(4, 4, '연어 10kg', '요청', NULL, NULL, '2026-12-30 19:00:00', '2026-12-30 19:00:00'),
(5, 5, '두부 15kg', '취소', NULL, NULL, '2026-12-28 15:00:00', '2026-12-28 15:00:00');

-- carts
INSERT INTO `carts` (`cart_id`, `user_id`, `cart_created_at`, `cart_updated_at`, `cart_deleted_at`) VALUES
(1, 14, '2026-12-30 12:00:00', '2026-12-30 12:00:00', NULL),
(2, 16, '2026-12-30 12:00:00', '2026-12-30 12:00:00', NULL),
(3, 19, '2026-12-30 12:00:00', '2026-12-30 12:00:00', NULL),
(4, 22, '2026-12-30 12:00:00', '2026-12-30 12:00:00', NULL),
(5, 27, '2026-12-30 12:00:00', '2026-12-30 12:00:00', NULL);

-- carts_item
INSERT INTO `carts_item` (`cart_detail_id`, `menu_id`, `cart_id`, `quantity`) VALUES
(1, 1, 1, 1),
(2, 2, 1, 2),
(3, 4, 2, 3),
(4, 5, 2, 3),
(5, 7, 3, 1),
(6, 8, 3, 3),
(7, 10, 4, 3),
(8, 11, 4, 3),
(9, 13, 5, 1),
(10, 14, 5, 1);

-- subscriptions
INSERT INTO `subscriptions` (`subscription_id`, `user_id`, `start_date`, `status`, `addr1`, `addr2`, `addr_number`, `latitude`, `longitude`, `phone`, `request_note`, `payment_method`, `cancel_reason`, `canceled_at`, `created_at`, `updated_at`) VALUES
(1, 15, '2026-12-21', '진행중', '대구광역시 중구 달구벌대로 2120', '102동 1102호', '41940', 35.8634018, 128.6024697, '010-2965-5255', NULL, '카드', NULL, NULL, '2026-12-18 15:00:00', '2026-12-18 15:00:00'),
(2, 17, '2026-12-22', '진행중', '대구광역시 달서구 월배로 236', '104동 304호', '42790', 35.8133831, 128.5389257, '010-3227-5689', NULL, '카드', NULL, NULL, '2026-12-19 15:00:00', '2026-12-19 15:00:00'),
(3, 20, '2026-12-23', '진행중', '대구광역시 중구 달구벌대로 2125', '103동 203호', '41940', 35.863796, 128.601547, '010-3620-6340', NULL, '계좌이체', NULL, NULL, '2026-12-20 15:00:00', '2026-12-20 15:00:00'),
(4, 23, '2026-12-28', '진행중', '대구광역시 동구 아양로 64', '102동 1502호', '41200', 35.8878939, 128.6289662, '010-4013-6991', NULL, '카드', NULL, NULL, '2026-12-25 15:00:00', '2026-12-25 15:00:00'),
(5, 26, '2026-12-21', '해지', '대구광역시 북구 침산로 152', '101동 1502호', '41600', 35.8939736, 128.5824418, '010-4406-7642', NULL, '카드', '식단을 바꾸려고 합니다.', '2026-12-26 20:00:00', '2026-12-18 15:00:00', '2026-12-26 20:00:00');

-- subscription_schedules
INSERT INTO `subscription_schedules` (`schedule_id`, `subscription_id`, `day_of_week`, `meal_type`) VALUES
(1, 1, 1, '점심'),
(2, 1, 3, '점심'),
(3, 1, 5, '점심'),
(4, 2, 2, '아침'),
(5, 2, 4, '아침'),
(6, 3, 3, '저녁'),
(7, 3, 6, '저녁'),
(8, 4, 1, '저녁'),
(9, 4, 4, '저녁'),
(10, 5, 1, '아침'),
(11, 5, 5, '아침');

-- subscription_schedule_items
INSERT INTO `subscription_schedule_items` (`schedule_id`, `menu_id`, `quantity`) VALUES
(1, 1, 1),
(2, 6, 1),
(3, 9, 1),
(4, 12, 1),
(5, 20, 2),
(6, 7, 1),
(6, 16, 1),
(7, 14, 1),
(8, 4, 2),
(9, 19, 2),
(10, 10, 1),
(11, 2, 1);

-- subscription_skips
INSERT INTO `subscription_skips` (`subscription_id`, `skip_date`, `meal_type`, `created_at`) VALUES
(1, '2026-12-30', '점심', '2026-12-28 21:00:00');

-- orders
INSERT INTO `orders` (`order_id`, `store_id`, `user_id`, `subscription_id`, `order_status`, `order_type`, `delivery_date`, `meal_type`, `total_price`, `order_addr1`, `order_addr2`, `order_number`, `latitude`, `longitude`, `phone`, `request_note`, `cancel_reason`, `rider_id`, `assigned_at`, `delivered_at`, `delivery_photo`, `delivery_memo`, `order_at`, `order_updated_at`, `order_deleted_at`) VALUES
(1, 2, 15, 1, '배송완료', '정기', '2026-12-21', '점심', 8500, '대구광역시 중구 달구벌대로 2120', '102동 1102호', '41940', 35.8634018, 128.6024697, '010-2965-5255', NULL, NULL, 10, '2026-12-21 09:20:00', '2026-12-21 11:40:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order1.jpg', '현관 앞에 두었습니다.', '2026-12-21 09:00:00', '2026-12-21 11:40:00', NULL),
(2, 2, 15, 1, '배송완료', '정기', '2026-12-23', '점심', 8900, '대구광역시 중구 달구벌대로 2120', '102동 1102호', '41940', 35.8634018, 128.6024697, '010-2965-5255', NULL, NULL, 10, '2026-12-23 09:20:00', '2026-12-23 11:40:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order2.jpg', '현관 앞에 두었습니다.', '2026-12-23 09:00:00', '2026-12-23 11:40:00', NULL),
(3, 2, 15, 1, '배송완료', '정기', '2026-12-25', '점심', 9900, '대구광역시 중구 달구벌대로 2120', '102동 1102호', '41940', 35.8634018, 128.6024697, '010-2965-5255', NULL, NULL, 10, '2026-12-25 09:20:00', '2026-12-25 11:40:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order3.jpg', '현관 앞에 두었습니다.', '2026-12-25 09:00:00', '2026-12-25 11:40:00', NULL),
(4, 2, 15, 1, '배송완료', '정기', '2026-12-28', '점심', 8500, '대구광역시 중구 달구벌대로 2120', '102동 1102호', '41940', 35.8634018, 128.6024697, '010-2965-5255', '문 앞에 놓아 주세요.', NULL, 10, '2026-12-28 09:20:00', '2026-12-28 11:40:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order4.jpg', '현관 앞에 두었습니다.', '2026-12-28 09:00:00', '2026-12-28 11:40:00', NULL),
(5, 4, 17, 2, '배송완료', '정기', '2026-12-22', '아침', 7500, '대구광역시 달서구 월배로 236', '104동 304호', '42790', 35.8133831, 128.5389257, '010-3227-5689', NULL, NULL, 12, '2026-12-22 06:20:00', '2026-12-22 07:30:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order5.jpg', '현관 앞에 두었습니다.', '2026-12-22 06:00:00', '2026-12-22 07:30:00', NULL),
(6, 4, 17, 2, '배송완료', '정기', '2026-12-24', '아침', 13600, '대구광역시 달서구 월배로 236', '104동 304호', '42790', 35.8133831, 128.5389257, '010-3227-5689', NULL, NULL, 12, '2026-12-24 06:20:00', '2026-12-24 07:30:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order6.jpg', '현관 앞에 두었습니다.', '2026-12-24 06:00:00', '2026-12-24 07:30:00', NULL),
(7, 4, 17, 2, '배송완료', '정기', '2026-12-29', '아침', 7500, '대구광역시 달서구 월배로 236', '104동 304호', '42790', 35.8133831, 128.5389257, '010-3227-5689', NULL, NULL, 12, '2026-12-29 06:20:00', '2026-12-29 07:30:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order7.jpg', '현관 앞에 두었습니다.', '2026-12-29 06:00:00', '2026-12-29 07:30:00', NULL),
(8, 4, 17, 2, '배송완료', '정기', '2026-12-31', '아침', 13600, '대구광역시 달서구 월배로 236', '104동 304호', '42790', 35.8133831, 128.5389257, '010-3227-5689', '문 앞에 놓아 주세요.', NULL, 12, '2026-12-31 06:20:00', '2026-12-31 07:30:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order8.jpg', '현관 앞에 두었습니다.', '2026-12-31 06:00:00', '2026-12-31 07:30:00', NULL),
(9, 2, 20, 3, '배송완료', '정기', '2026-12-23', '저녁', 18800, '대구광역시 중구 달구벌대로 2125', '103동 203호', '41940', 35.863796, 128.601547, '010-3620-6340', NULL, NULL, 10, '2026-12-23 14:20:00', '2026-12-23 18:10:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order9.jpg', '현관 앞에 두었습니다.', '2026-12-23 14:00:00', '2026-12-23 18:10:00', NULL),
(10, 2, 20, 3, '배송완료', '정기', '2026-12-26', '저녁', 10900, '대구광역시 중구 달구벌대로 2125', '103동 203호', '41940', 35.863796, 128.601547, '010-3620-6340', NULL, NULL, 10, '2026-12-26 14:20:00', '2026-12-26 18:10:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order10.jpg', '현관 앞에 두었습니다.', '2026-12-26 14:00:00', '2026-12-26 18:10:00', NULL),
(11, 2, 20, 3, '배송완료', '정기', '2026-12-30', '저녁', 18800, '대구광역시 중구 달구벌대로 2125', '103동 203호', '41940', 35.863796, 128.601547, '010-3620-6340', NULL, NULL, 10, '2026-12-30 14:20:00', '2026-12-30 18:10:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order11.jpg', '현관 앞에 두었습니다.', '2026-12-30 14:00:00', '2026-12-30 18:10:00', NULL),
(12, 5, 23, 4, '배송완료', '정기', '2026-12-28', '저녁', 19000, '대구광역시 동구 아양로 64', '102동 1502호', '41200', 35.8878939, 128.6289662, '010-4013-6991', '문 앞에 놓아 주세요.', NULL, 13, '2026-12-28 14:20:00', '2026-12-28 18:10:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order12.jpg', '현관 앞에 두었습니다.', '2026-12-28 14:00:00', '2026-12-28 18:10:00', NULL),
(13, 3, 26, 5, '배송완료', '정기', '2026-12-21', '아침', 7900, '대구광역시 북구 침산로 152', '101동 1502호', '41600', 35.8939736, 128.5824418, '010-4406-7642', NULL, NULL, 11, '2026-12-21 06:20:00', '2026-12-21 07:30:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order13.jpg', '현관 앞에 두었습니다.', '2026-12-21 06:00:00', '2026-12-21 07:30:00', NULL),
(14, 3, 26, 5, '배송완료', '정기', '2026-12-25', '아침', 8900, '대구광역시 북구 침산로 152', '101동 1502호', '41600', 35.8939736, 128.5824418, '010-4406-7642', NULL, NULL, 11, '2026-12-25 06:20:00', '2026-12-25 07:30:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order14.jpg', '현관 앞에 두었습니다.', '2026-12-25 06:00:00', '2026-12-25 07:30:00', NULL),
(15, 1, 14, NULL, '배송완료', '일반', '2026-12-22', '아침', 21000, '대구광역시 수성구 달구벌대로 2445', '101동 604호', '42020', 35.8568585, 128.6252823, '010-2834-5038', NULL, NULL, 9, '2026-12-22 06:20:00', '2026-12-22 07:30:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order15.jpg', '현관 앞에 두었습니다.', '2026-12-21 10:00:00', '2026-12-22 07:30:00', NULL),
(16, 3, 16, NULL, '배송완료', '일반', '2026-12-23', '점심', 27700, '대구광역시 북구 침산로 142', '103동 802호', '41600', 35.8924873, 128.5862742, '010-3096-5472', '문 앞에 놓아 주세요.', NULL, 11, '2026-12-23 09:20:00', '2026-12-23 11:40:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order16.jpg', '현관 앞에 두었습니다.', '2026-12-22 11:07:00', '2026-12-23 11:40:00', NULL),
(17, 5, 18, NULL, '배송완료', '일반', '2026-12-24', '저녁', 16100, '대구광역시 동구 아양로 59', '101동 1301호', '41200', 35.879645, 128.6206987, '010-3358-5906', NULL, NULL, 13, '2026-12-24 14:20:00', '2026-12-24 18:10:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order17.jpg', '현관 앞에 두었습니다.', '2026-12-23 12:14:00', '2026-12-24 18:10:00', NULL),
(18, 1, 19, NULL, '배송완료', '일반', '2026-12-25', '아침', 31900, '대구광역시 수성구 달구벌대로 2450', '102동 602호', '42020', 35.8582193, 128.6272666, '010-3489-6123', NULL, NULL, 9, '2026-12-25 06:20:00', '2026-12-25 07:30:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order18.jpg', '현관 앞에 두었습니다.', '2026-12-24 13:21:00', '2026-12-25 07:30:00', NULL),
(19, 3, 21, NULL, '배송완료', '일반', '2026-12-26', '점심', 16200, '대구광역시 북구 침산로 147', '104동 1002호', '41600', 35.8862462, 128.5905168, '010-3751-6557', NULL, NULL, 11, '2026-12-26 09:20:00', '2026-12-26 11:40:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order19.jpg', '현관 앞에 두었습니다.', '2026-12-25 14:28:00', '2026-12-26 11:40:00', NULL),
(20, 4, 22, NULL, '배송완료', '일반', '2026-12-27', '저녁', 27000, '대구광역시 달서구 월배로 241', '101동 201호', '42790', 35.8145885, 128.5367696, '010-3882-6774', '문 앞에 놓아 주세요.', NULL, 12, '2026-12-27 14:20:00', '2026-12-27 18:10:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order20.jpg', '현관 앞에 두었습니다.', '2026-12-26 15:35:00', '2026-12-27 18:10:00', NULL),
(21, 1, 24, NULL, '배송완료', '일반', '2026-12-28', '아침', 22800, '대구광역시 수성구 달구벌대로 2455', '103동 403호', '42020', 35.864423, 128.6245627, '010-4144-7208', NULL, NULL, 9, '2026-12-28 06:20:00', '2026-12-28 07:30:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order21.jpg', '현관 앞에 두었습니다.', '2026-12-27 16:42:00', '2026-12-28 07:30:00', NULL),
(22, 2, 25, NULL, '배송완료', '일반', '2026-12-29', '점심', 34800, '대구광역시 중구 달구벌대로 2130', '104동 303호', '41940', 35.8612275, 128.60259, '010-4275-7425', NULL, NULL, 10, '2026-12-29 09:20:00', '2026-12-29 11:40:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order22.jpg', '현관 앞에 두었습니다.', '2026-12-28 17:49:00', '2026-12-29 11:40:00', NULL),
(23, 4, 27, NULL, '배송완료', '일반', '2026-12-22', '저녁', 16800, '대구광역시 달서구 월배로 246', '102동 502호', '42790', 35.8234009, 128.53465, '010-4537-7859', NULL, NULL, 12, '2026-12-22 14:20:00', '2026-12-22 18:10:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order23.jpg', '현관 앞에 두었습니다.', '2026-12-21 18:56:00', '2026-12-22 18:10:00', NULL),
(24, 5, 28, NULL, '배송완료', '일반', '2026-12-23', '아침', 25200, '대구광역시 동구 아양로 69', '103동 204호', '41200', 35.8855674, 128.6262934, '010-4668-8076', '문 앞에 놓아 주세요.', NULL, 13, '2026-12-23 06:20:00', '2026-12-23 07:30:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order24.jpg', '현관 앞에 두었습니다.', '2026-12-22 19:03:00', '2026-12-23 07:30:00', NULL),
(25, 1, 29, NULL, '배송완료', '일반', '2026-12-24', '점심', 21400, '대구광역시 수성구 달구벌대로 2460', '104동 1102호', '42020', 35.8564056, 128.6274721, '010-4799-8293', NULL, NULL, 9, '2026-12-24 09:20:00', '2026-12-24 11:40:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order25.jpg', '현관 앞에 두었습니다.', '2026-12-23 10:10:00', '2026-12-24 11:40:00', NULL),
(26, 2, 30, NULL, '배송완료', '일반', '2026-12-25', '저녁', 23900, '대구광역시 중구 달구벌대로 2135', '101동 1201호', '41940', 35.86056, 128.5993704, '010-4930-8510', NULL, NULL, 10, '2026-12-25 14:20:00', '2026-12-25 18:10:00', 'https://minio.api.meerkat.p-e.kr/msa5-team4/orders/delivery/order26.jpg', '현관 앞에 두었습니다.', '2026-12-24 11:17:00', '2026-12-25 18:10:00', NULL),
(27, 1, 14, NULL, '주문접수', '일반', '2026-12-31', '저녁', 17800, '대구광역시 수성구 달구벌대로 2445', '101동 604호', '42020', 35.8568585, 128.6252823, '010-2834-5038', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-30 12:24:00', '2026-12-30 12:24:00', NULL),
(28, 5, 18, NULL, '주문접수', '일반', '2027-01-01', '점심', 16000, '대구광역시 동구 아양로 59', '101동 1301호', '41200', 35.879645, 128.6206987, '010-3358-5906', '문 앞에 놓아 주세요.', NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-30 13:31:00', '2026-12-30 13:31:00', NULL),
(29, 4, 22, NULL, '주문접수', '일반', '2027-01-02', '아침', 15000, '대구광역시 달서구 월배로 241', '101동 201호', '42790', 35.8145885, 128.5367696, '010-3882-6774', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-30 14:38:00', '2026-12-30 14:38:00', NULL),
(30, 2, 25, NULL, '취소', '일반', '2026-12-29', '점심', 9900, '대구광역시 중구 달구벌대로 2130', '104동 303호', '41940', 35.8612275, 128.60259, '010-4275-7425', NULL, '일정이 바뀌었습니다.', NULL, NULL, NULL, NULL, NULL, '2026-12-28 15:45:00', '2026-12-28 22:00:00', NULL);

-- order_item
INSERT INTO `order_item` (`order_item_id`, `order_id`, `menu_id`, `menu_name`, `menu_quantity`, `menu_price`) VALUES
(1, 1, 1, '곤약 비빔밥', 1, 8500),
(2, 2, 6, '닭가슴살 샐러드', 1, 8900),
(3, 3, 9, '닭가슴살 스테이크', 1, 9900),
(4, 4, 1, '곤약 비빔밥', 1, 8500),
(5, 5, 12, '저지방 닭죽', 1, 7500),
(6, 6, 20, '그릭요거트 과일볼', 2, 6800),
(7, 7, 12, '저지방 닭죽', 1, 7500),
(8, 8, 20, '그릭요거트 과일볼', 2, 6800),
(9, 9, 7, '소고기 현미 도시락', 1, 11900),
(10, 9, 16, '칼로리컷 곤약 국수', 1, 6900),
(11, 10, 14, '흰살생선 구이 도시락', 1, 10900),
(12, 11, 7, '소고기 현미 도시락', 1, 11900),
(13, 11, 16, '칼로리컷 곤약 국수', 1, 6900),
(14, 12, 4, '저당 닭갈비', 2, 9500),
(15, 13, 10, '계란 두부 덮밥', 1, 7900),
(16, 14, 2, '두부면 야채볶음', 1, 8900),
(17, 15, 1, '곤약 비빔밥', 1, 8500),
(18, 15, 8, '연어 포케', 1, 12500),
(19, 16, 2, '두부면 야채볶음', 2, 8900),
(20, 16, 9, '닭가슴살 스테이크', 1, 9900),
(21, 17, 3, '현미 버섯 덮밥', 1, 8200),
(22, 17, 10, '계란 두부 덮밥', 1, 7900),
(23, 18, 4, '저당 닭갈비', 2, 9500),
(24, 18, 11, '아보카도 연어 샐러드', 1, 12900),
(25, 19, 5, '저당 메밀 샐러드', 1, 8700),
(26, 19, 12, '저지방 닭죽', 1, 7500),
(27, 20, 6, '닭가슴살 샐러드', 2, 8900),
(28, 20, 13, '버섯 두부 스테이크', 1, 9200),
(29, 21, 7, '소고기 현미 도시락', 1, 11900),
(30, 21, 14, '흰살생선 구이 도시락', 1, 10900),
(31, 22, 8, '연어 포케', 2, 12500),
(32, 22, 15, '올리브 채소 파스타', 1, 9800),
(33, 23, 9, '닭가슴살 스테이크', 1, 9900),
(34, 23, 16, '칼로리컷 곤약 국수', 1, 6900),
(35, 24, 10, '계란 두부 덮밥', 2, 7900),
(36, 24, 17, '닭가슴살 월남쌈', 1, 9400),
(37, 25, 11, '아보카도 연어 샐러드', 1, 12900),
(38, 25, 1, '곤약 비빔밥', 1, 8500),
(39, 26, 12, '저지방 닭죽', 2, 7500),
(40, 26, 2, '두부면 야채볶음', 1, 8900),
(41, 27, 6, '닭가슴살 샐러드', 2, 8900),
(42, 28, 13, '버섯 두부 스테이크', 1, 9200),
(43, 28, 20, '그릭요거트 과일볼', 1, 6800),
(44, 29, 12, '저지방 닭죽', 2, 7500),
(45, 30, 9, '닭가슴살 스테이크', 1, 9900);

-- payments
INSERT INTO `payments` (`payment_id`, `order_id`, `subscription_id`, `week_start_date`, `payment_price`, `canceled_price`, `payment_method`, `payment_status`, `payment_at`, `canceled_at`) VALUES
(1, NULL, 1, '2026-12-21', 27300, 0, '카드', '결제완료', '2026-12-18 15:00:00', NULL),
(2, NULL, 1, '2026-12-28', 27300, 8900, '카드', '결제완료', '2026-12-25 15:00:00', '2026-12-28 21:00:00'),
(3, NULL, 2, '2026-12-21', 21100, 0, '카드', '결제완료', '2026-12-19 15:00:00', NULL),
(4, NULL, 2, '2026-12-28', 21100, 0, '카드', '결제완료', '2026-12-25 15:00:00', NULL),
(5, NULL, 3, '2026-12-21', 29700, 0, '계좌이체', '결제완료', '2026-12-20 15:00:00', NULL),
(6, NULL, 3, '2026-12-28', 29700, 0, '계좌이체', '결제완료', '2026-12-25 15:00:00', NULL),
(7, NULL, 4, '2026-12-28', 36600, 0, '카드', '결제완료', '2026-12-25 15:00:00', NULL),
(8, NULL, 5, '2026-12-21', 16800, 0, '카드', '결제완료', '2026-12-18 15:00:00', NULL),
(9, 15, NULL, NULL, 21000, 0, '카드', '결제완료', '2026-12-21 10:00:00', NULL),
(10, 16, NULL, NULL, 27700, 0, '카드', '결제완료', '2026-12-22 11:07:00', NULL),
(11, 17, NULL, NULL, 16100, 0, '계좌이체', '결제완료', '2026-12-23 12:14:00', NULL),
(12, 18, NULL, NULL, 31900, 0, '카드', '결제완료', '2026-12-24 13:21:00', NULL),
(13, 19, NULL, NULL, 16200, 0, '카드', '결제완료', '2026-12-25 14:28:00', NULL),
(14, 20, NULL, NULL, 27000, 0, '계좌이체', '결제완료', '2026-12-26 15:35:00', NULL),
(15, 21, NULL, NULL, 22800, 0, '카드', '결제완료', '2026-12-27 16:42:00', NULL),
(16, 22, NULL, NULL, 34800, 0, '카드', '결제완료', '2026-12-28 17:49:00', NULL),
(17, 23, NULL, NULL, 16800, 0, '계좌이체', '결제완료', '2026-12-21 18:56:00', NULL),
(18, 24, NULL, NULL, 25200, 0, '카드', '결제완료', '2026-12-22 19:03:00', NULL),
(19, 25, NULL, NULL, 21400, 0, '카드', '결제완료', '2026-12-23 10:10:00', NULL),
(20, 26, NULL, NULL, 23900, 0, '계좌이체', '결제완료', '2026-12-24 11:17:00', NULL),
(21, 27, NULL, NULL, 17800, 0, '카드', '결제완료', '2026-12-30 12:24:00', NULL),
(22, 28, NULL, NULL, 16000, 0, '카드', '결제완료', '2026-12-30 13:31:00', NULL),
(23, 29, NULL, NULL, 15000, 0, '계좌이체', '결제완료', '2026-12-30 14:38:00', NULL),
(24, 30, NULL, NULL, 9900, 9900, '카드', '취소', '2026-12-28 15:45:00', '2026-12-28 22:00:00');

-- payment_item (정기배송 결제 시점의 회차별 메뉴와 단가)
INSERT INTO `payment_item` (`payment_item_id`, `payment_id`, `delivery_date`, `meal_type`, `menu_id`, `menu_name`, `menu_quantity`, `menu_price`, `canceled_at`) VALUES
(1, 1, '2026-12-21', '점심', 1, '곤약 비빔밥', 1, 8500, NULL),
(2, 1, '2026-12-23', '점심', 6, '닭가슴살 샐러드', 1, 8900, NULL),
(3, 1, '2026-12-25', '점심', 9, '닭가슴살 스테이크', 1, 9900, NULL),
(4, 2, '2026-12-28', '점심', 1, '곤약 비빔밥', 1, 8500, NULL),
(5, 2, '2026-12-30', '점심', 6, '닭가슴살 샐러드', 1, 8900, '2026-12-28 21:00:00'),
(6, 2, '2027-01-01', '점심', 9, '닭가슴살 스테이크', 1, 9900, NULL),
(7, 3, '2026-12-22', '아침', 12, '저지방 닭죽', 1, 7500, NULL),
(8, 3, '2026-12-24', '아침', 20, '그릭요거트 과일볼', 2, 6800, NULL),
(9, 4, '2026-12-29', '아침', 12, '저지방 닭죽', 1, 7500, NULL),
(10, 4, '2026-12-31', '아침', 20, '그릭요거트 과일볼', 2, 6800, NULL),
(11, 5, '2026-12-23', '저녁', 7, '소고기 현미 도시락', 1, 11900, NULL),
(12, 5, '2026-12-23', '저녁', 16, '칼로리컷 곤약 국수', 1, 6900, NULL),
(13, 5, '2026-12-26', '저녁', 14, '흰살생선 구이 도시락', 1, 10900, NULL),
(14, 6, '2026-12-30', '저녁', 7, '소고기 현미 도시락', 1, 11900, NULL),
(15, 6, '2026-12-30', '저녁', 16, '칼로리컷 곤약 국수', 1, 6900, NULL),
(16, 6, '2027-01-02', '저녁', 14, '흰살생선 구이 도시락', 1, 10900, NULL),
(17, 7, '2026-12-28', '저녁', 4, '저당 닭갈비', 2, 9500, NULL),
(18, 7, '2026-12-31', '저녁', 19, '고구마 닭가슴살 도시락', 2, 8800, NULL),
(19, 8, '2026-12-21', '아침', 10, '계란 두부 덮밥', 1, 7900, NULL),
(20, 8, '2026-12-25', '아침', 2, '두부면 야채볶음', 1, 8900, NULL);

-- reviews
INSERT INTO `reviews` (`review_id`, `user_id`, `store_id`, `order_item_id`, `content`, `rating`, `image`, `reply`, `replied_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 15, 2, 1, '간이 세지 않고 든든했어요.', 5, 'https://minio.api.meerkat.p-e.kr/msa5-team4/reviews/review1.jpg', '이용해 주셔서 감사합니다.', '2026-12-22 10:00:00', '2026-12-21 20:00:00', '2026-12-21 20:00:00', NULL),
(2, 15, 2, 2, '신선했어요. 양이 조금 더 많으면 좋겠습니다.', 4, NULL, NULL, NULL, '2026-12-23 20:00:00', '2026-12-23 20:00:00', NULL),
(3, 15, 2, 3, '다이어트 중인데 잘 먹고 있어요.', 5, NULL, '이용해 주셔서 감사합니다.', '2026-12-26 10:00:00', '2026-12-25 20:00:00', '2026-12-25 20:00:00', NULL),
(4, 15, 2, 4, '맛은 괜찮았는데 조금 식어 있었어요.', 3, NULL, NULL, NULL, '2026-12-28 20:00:00', '2026-12-28 20:00:00', NULL),
(5, 17, 4, 5, '소스를 따로 담아 주실 수 있나요?', NULL, 'https://minio.api.meerkat.p-e.kr/msa5-team4/reviews/review5.jpg', '이용해 주셔서 감사합니다.', '2026-12-23 10:00:00', '2026-12-22 20:00:00', '2026-12-22 20:00:00', NULL),
(6, 17, 4, 6, '간이 세지 않고 든든했어요.', 5, NULL, NULL, NULL, '2026-12-24 20:00:00', '2026-12-24 20:00:00', NULL),
(7, 17, 4, 7, '신선했어요. 양이 조금 더 많으면 좋겠습니다.', 4, NULL, '이용해 주셔서 감사합니다.', '2026-12-30 10:00:00', '2026-12-29 20:00:00', '2026-12-29 20:00:00', NULL),
(8, 17, 4, 8, '다이어트 중인데 잘 먹고 있어요.', 5, NULL, NULL, NULL, '2026-12-31 20:00:00', '2026-12-31 20:00:00', NULL),
(9, 20, 2, 9, '맛은 괜찮았는데 조금 식어 있었어요.', 3, 'https://minio.api.meerkat.p-e.kr/msa5-team4/reviews/review9.jpg', '이용해 주셔서 감사합니다.', '2026-12-24 10:00:00', '2026-12-23 20:00:00', '2026-12-23 20:00:00', NULL),
(10, 20, 2, 11, '소스를 따로 담아 주실 수 있나요?', NULL, NULL, NULL, NULL, '2026-12-26 20:00:00', '2026-12-26 20:00:00', NULL),
(11, 20, 2, 12, '간이 세지 않고 든든했어요.', 5, NULL, '이용해 주셔서 감사합니다.', '2026-12-31 10:00:00', '2026-12-30 20:00:00', '2026-12-30 20:00:00', NULL),
(12, 23, 5, 14, '신선했어요. 양이 조금 더 많으면 좋겠습니다.', 4, NULL, NULL, NULL, '2026-12-28 20:00:00', '2026-12-28 20:00:00', NULL);

-- inquiries
INSERT INTO `inquiries` (`inquiry_id`, `user_id`, `order_id`, `inquiry_type`, `title`, `content`, `status`, `answer`, `answered_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 15, 1, '배송', '배송 시간 문의', '점심 배송은 보통 몇 시에 도착하나요?', '답변완료', '점심 주문은 정오 전 도착을 목표로 배송합니다.', '2026-12-30 11:00:00', '2026-12-30 09:00:00', '2026-12-30 11:00:00', NULL),
(2, 15, 2, '주문', '포장 상태 문의', '보온팩이 조금 열려 있었습니다.', '답변완료', '불편을 드려 죄송합니다. 직영점에 전달하겠습니다.', '2026-12-30 11:00:00', '2026-12-30 09:00:00', '2026-12-30 11:00:00', NULL),
(3, 17, NULL, '정기배송', '요일 변경 문의', '정기배송 요일은 어떻게 바꾸나요?', '접수', NULL, NULL, '2026-12-30 09:00:00', '2026-12-30 09:00:00', NULL),
(4, 21, NULL, '결제', '영수증 문의', '결제 영수증을 받을 수 있나요?', '접수', NULL, NULL, '2026-12-30 09:00:00', '2026-12-30 09:00:00', NULL);
