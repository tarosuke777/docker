-- Create "activity_log" table
CREATE TABLE `activity_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `activity_date` date NOT NULL,
  `target_type` varchar(32) NOT NULL,
  `target_id` int NOT NULL,
  `memo` text NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "artist" table
CREATE TABLE `artist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `version` int NOT NULL DEFAULT 0,
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_artist_name` (`name`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "author" table
CREATE TABLE `author` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `version` int NOT NULL DEFAULT 0,
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_author_name` (`name`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "book" table
CREATE TABLE `book` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NULL,
  `author_id` int NULL,
  `link` varchar(255) NULL,
  `note` text NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `version` int NOT NULL DEFAULT 0,
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `genre` int NOT NULL DEFAULT 99 COMMENT "ジャンルコード",
  `is_adult` bool NOT NULL DEFAULT 0 COMMENT "成人向けフラグ(1:真, 0:偽)",
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_book_name` (`name`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "casts" table
CREATE TABLE `casts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  `link` varchar(255) NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_casts_name` (`name`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "coding_log" table
CREATE TABLE `coding_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `solved_date` date NOT NULL,
  `problem_url` varchar(512) NOT NULL,
  `memo` text NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "company" table
CREATE TABLE `company` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `note` text NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  `job_application_history` text NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_company_name` (`name`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "diary" table
CREATE TABLE `diary` (
  `diary_id` int NOT NULL AUTO_INCREMENT,
  `diary_date` date NOT NULL,
  `todo_plan` text NULL,
  `todo_actual` text NULL,
  `fun_plan` int NULL,
  `fun_actual` int NULL,
  `comment_plan` text NULL,
  `comment_actual` text NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `version` int NOT NULL DEFAULT 0,
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`diary_id`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "google_calendar" table
CREATE TABLE `google_calendar` (
  `id` int NOT NULL AUTO_INCREMENT,
  `calendar_id` varchar(255) NOT NULL,
  `name` varchar(50) NULL,
  `color` varchar(7) NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_google_calendar_name` (`name`)
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "movie" table
CREATE TABLE `movie` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NULL,
  `note` text NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `version` int NOT NULL DEFAULT 0,
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `cast_id` int NULL,
  `link` varchar(255) NULL,
  `genre` int NOT NULL DEFAULT 99 COMMENT "ジャンルコード",
  `is_adult` bool NOT NULL DEFAULT 0 COMMENT "成人向けフラグ(1:真, 0:偽)",
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_movie_name` (`name`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "music" table
CREATE TABLE `music` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NULL,
  `artist_id` int NULL,
  `link` varchar(255) NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `version` int NOT NULL DEFAULT 0,
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_music_name` (`name`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "task" table
CREATE TABLE `task` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `note` text NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `version` int NOT NULL DEFAULT 0,
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `status` int NOT NULL DEFAULT 1 COMMENT "ステータス",
  `category` int NOT NULL DEFAULT 1 COMMENT "タブ分類 (1: 今すぐやるタスク, 2: 将来やりたいこと)",
  `importance` int NULL COMMENT "重要度 (1: 高, 2: 低)",
  `urgency` int NULL COMMENT "緊急度 (1: 高, 2: 低)",
  PRIMARY KEY (`id`),
  UNIQUE INDEX `id` (`id`),
  UNIQUE KEY `uq_task_name` (`name`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "training" table
CREATE TABLE `training` (
  `training_id` int NOT NULL AUTO_INCREMENT,
  `training_date` date NOT NULL,
  `training_menu_id` int NULL,
  `weight` int NULL,
  `reps` int NULL,
  `sets` int NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `version` int NOT NULL DEFAULT 0,
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`training_id`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "training_menu" table
CREATE TABLE `training_menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `target_area_id` int NULL,
  `link` varchar(255) NULL,
  `max_weight` int NULL,
  `max_reps` int NULL,
  `max_sets` int NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `version` int NOT NULL DEFAULT 0,
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_training_menu_name` (`name`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "book_reading_log" table
CREATE TABLE `book_reading_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `read_date` date NOT NULL,
  `book_id` int NOT NULL,
  `memo` text NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  INDEX `fk_book_reading_log_book` (`book_id`),
  CONSTRAINT `fk_book_reading_log_book` FOREIGN KEY (`book_id`) REFERENCES `book` (`id`) ON UPDATE RESTRICT ON DELETE CASCADE
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "business" table
CREATE TABLE `business` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `genre` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL,
  `overview` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT (current_timestamp()),
  `updated_at` timestamp NOT NULL DEFAULT (current_timestamp()),
  `created_by` int NOT NULL,
  `updated_by` int NOT NULL,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_business_name` (`name`)
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "business_model_canvas" table
CREATE TABLE `business_model_canvas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `business_id` int NOT NULL,
  `customer_segments` text NULL,
  `value_proposition` text NULL,
  `channels` text NULL,
  `customer_relationships` text NULL,
  `revenue_streams` text NULL,
  `key_resources` text NULL,
  `key_activities` text NULL,
  `key_partners` text NULL,
  `cost_structure` text NULL,
  `created_at` timestamp NOT NULL DEFAULT (current_timestamp()),
  `updated_at` timestamp NOT NULL DEFAULT (current_timestamp()),
  `created_by` int NOT NULL,
  `updated_by` int NOT NULL,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `business_id` (`business_id`),
  CONSTRAINT `fk_business_model_canvas_business` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON UPDATE RESTRICT ON DELETE CASCADE
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "game_videos" table
CREATE TABLE `game_videos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `name` varchar(255) NULL,
  `file_name` varchar(255) NOT NULL,
  `file_created_at` datetime(6) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "images" table
CREATE TABLE `images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `genre` varchar(50) NULL,
  `name` varchar(255) NULL,
  `file_name` varchar(255) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) COLLATE utf8mb4_uca1400_ai_ci;


-- Create "service_link" table
CREATE TABLE `service_link` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` text NULL,
  `url` varchar(512) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "user" table
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NULL,
  `password` varchar(100) NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `version` int NOT NULL DEFAULT 0,
  `role` int NOT NULL DEFAULT 2,
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_user_name` (`name`)
) CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- Create "webauthn_credentials" table
CREATE TABLE `webauthn_credentials` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `credential_id` varchar(512) NOT NULL,
  `public_key` blob NOT NULL,
  `count` bigint NOT NULL DEFAULT 0,
  `label` varchar(255) NULL,
  `attestation_object` blob NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_webauthn_credentials_user` (`user_id`),
  UNIQUE INDEX `uk_webauthn_credentials_credential_id` (`credential_id`),
  CONSTRAINT `fk_webauthn_credentials_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON UPDATE RESTRICT ON DELETE CASCADE
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "webauthn_sessions" table
CREATE TABLE IF NOT EXISTS `webauthn_sessions` (
  `session_id_hash` binary(32) NOT NULL,
  `user_id` int NULL,
  `ceremony_type` varchar(24) NOT NULL,
  `session_data` json NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  PRIMARY KEY (`session_id_hash`),
  INDEX `idx_webauthn_sessions_expires_at` (`expires_at`)
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "foods" table
CREATE TABLE `foods` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `calories_kcal` decimal(7, 2) NOT NULL,
  `protein_g` decimal(6, 2) NOT NULL,
  `fat_g` decimal(6, 2) NOT NULL,
  `carbs_g` decimal(6, 2) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_foods_name` (`name`)
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "meal_logs" table
CREATE TABLE `meal_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `eaten_date` date NOT NULL,
  `meal_type` varchar(20) NULL,
  `food_id` int NOT NULL,
  `note` varchar(255) NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  INDEX `idx_meal_logs_date` (`eaten_date`),
  CONSTRAINT `fk_meal_logs_food` FOREIGN KEY (`food_id`) REFERENCES `foods` (`id`) ON DELETE RESTRICT
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "time_categories" table
-- group_code patterns:
--   'advance'   : 前進・資産形成系（転職活動、投資、趣味開発、読書）
--   'condition' : コンディショニング系（トレーニング、休憩）
--   'leisure'   : 娯楽・受動インプット系（ゲーム、アニメ、YouTube）
CREATE TABLE `time_categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `group_code` varchar(16) NOT NULL COMMENT 'advance | condition | leisure',
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_time_categories_name` (`name`),
  CONSTRAINT `chk_time_categories_group_code`
    CHECK (`group_code` IN ('advance', 'condition', 'leisure'))
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "time_logs" table
CREATE TABLE `time_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `log_date` date NOT NULL,
  `minutes` int NOT NULL,
  `seconds` int NOT NULL DEFAULT 0,
  `memo` varchar(255) NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  INDEX `idx_time_logs_date` (`log_date`),
  INDEX `idx_time_logs_category_date` (`category_id`, `log_date`),
  CONSTRAINT `fk_time_logs_category` FOREIGN KEY (`category_id`) REFERENCES `time_categories` (`id`) ON DELETE RESTRICT
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "asset_items" table
-- category patterns:
--   'SAVING'     : 貯蓄系（三菱UFJ銀行、個人向け国債など）
--   'INVESTMENT' : 投資系（投資信託、株式など）
CREATE TABLE `asset_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category` varchar(20) NOT NULL COMMENT 'SAVING | INVESTMENT',
  `name` varchar(100) NOT NULL,
  `note` varchar(255) NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_asset_items_name` (`name`),
  INDEX `idx_asset_items_category` (`category`, `id`),
  CONSTRAINT `chk_asset_items_category`
    CHECK (`category` IN ('SAVING', 'INVESTMENT'))
) COLLATE utf8mb4_uca1400_ai_ci;

CREATE TABLE `monthly_asset_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `asset_item_id` int NOT NULL,
  `target_month` char(7) NOT NULL COMMENT 'YYYY-MM',
  `evaluation_amount` bigint NOT NULL,
  `memo` varchar(255) NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_monthly_asset_logs_month_item` (`target_month`, `asset_item_id`),
  INDEX `idx_monthly_asset_logs_month` (`target_month`),
  INDEX `idx_monthly_asset_logs_item_month` (`asset_item_id`, `target_month`),
  CONSTRAINT `chk_monthly_asset_logs_month`
    CHECK (`target_month` REGEXP '^[0-9]{4}-(0[1-9]|1[0-2])$'),
  CONSTRAINT `fk_monthly_asset_logs_item`
    FOREIGN KEY (`asset_item_id`) REFERENCES `asset_items` (`id`) ON DELETE RESTRICT
) COLLATE utf8mb4_uca1400_ai_ci;

-- Create "memory_notes" table
-- kind patterns:
--   'RECALL'  : 記憶（思い出しの練習・残像）
--   'IMAGINE' : 想像（妄想力の練習・予行）
CREATE TABLE `memory_notes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kind` varchar(20) NOT NULL COMMENT 'RECALL | IMAGINE',
  `title` varchar(120) NOT NULL,
  `cue` varchar(255) NULL,
  `body` text NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `updated_at` datetime(6) NOT NULL DEFAULT (current_timestamp(6)),
  `created_by` int NOT NULL DEFAULT 0,
  `updated_by` int NOT NULL DEFAULT 0,
  `version` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  INDEX `idx_memory_notes_kind` (`kind`),
  CONSTRAINT `chk_memory_notes_kind`
    CHECK (`kind` IN ('RECALL', 'IMAGINE'))
) COLLATE utf8mb4_uca1400_ai_ci;
