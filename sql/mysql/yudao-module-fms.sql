-- yudao-module-fms 表结构（仅结构，不含业务数据），共 30 张表
-- 导出自 MySQL 8.4.13 的 `ruoyi-vue-pro` 库；使用 CREATE TABLE IF NOT EXISTS，已存在的同名表不会被修改或覆盖。

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_account_set` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `company_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_profile` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `industry` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `legal_representative` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `legal_representative_id_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `business_license_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `organization_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `office_telephone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fax_number` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qq_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `other_contact` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency_id` bigint DEFAULT NULL,
  `start_time` timestamp NULL DEFAULT NULL,
  `standard` int DEFAULT NULL,
  `initialized` bit(1) NOT NULL DEFAULT b'0',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `company_code` (`company_code`,`deleted`,`tenant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_account_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_set_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `default_status` bit(1) NOT NULL DEFAULT b'0',
  `founder` bit(1) NOT NULL DEFAULT b'0',
  `level` int NOT NULL DEFAULT '2',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_assist_combination` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `subject_id` bigint DEFAULT NULL,
  `account_set_id` bigint DEFAULT NULL,
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_auxiliary_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auxiliary_type_id` bigint DEFAULT NULL,
  `status` int DEFAULT NULL,
  `account_set_id` bigint DEFAULT NULL,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `specification` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `account_set_id` (`account_set_id`,`auxiliary_type_id`,`code`,`deleted`,`tenant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_auxiliary_type` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `system_preset` bit(1) NOT NULL DEFAULT b'0',
  `account_set_id` bigint DEFAULT NULL,
  `type` int DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `account_set_id` (`account_set_id`,`name`,`deleted`,`tenant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_balance_sheet_config` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `row_no` int DEFAULT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `editable` bit(1) NOT NULL DEFAULT b'0',
  `sort` int DEFAULT NULL,
  `account_set_id` bigint DEFAULT NULL,
  `level` int DEFAULT NULL,
  `row_id` int DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_balance_sheet_report` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `from_period` int DEFAULT NULL,
  `to_period` int DEFAULT NULL,
  `type` int DEFAULT NULL,
  `level` int DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `row_no` int DEFAULT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `editable` bit(1) NOT NULL DEFAULT b'0',
  `sort` int DEFAULT NULL,
  `opening_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `closing_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `account_set_id` bigint DEFAULT NULL,
  `settled` bit(1) NOT NULL DEFAULT b'0',
  `row_id` int DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_cash_flow_extend_config` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `row_no` int DEFAULT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` int DEFAULT NULL,
  `type` int DEFAULT NULL,
  `current_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `year_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `editable` bit(1) NOT NULL DEFAULT b'0',
  `account_set_id` bigint DEFAULT NULL,
  `sort` int DEFAULT NULL,
  `level` int DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_cash_flow_extend_data` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `row_no` int DEFAULT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` int DEFAULT NULL,
  `current_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `year_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `from_period` int DEFAULT NULL,
  `editable` bit(1) NOT NULL DEFAULT b'0',
  `account_set_id` bigint DEFAULT NULL,
  `sort` int DEFAULT NULL,
  `to_period` int DEFAULT NULL,
  `type` int DEFAULT NULL,
  `level` int DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_cash_flow_statement_config` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `row_no` int DEFAULT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `editable` bit(1) NOT NULL DEFAULT b'0',
  `sort` int DEFAULT NULL,
  `category` int DEFAULT NULL,
  `account_set_id` bigint DEFAULT NULL,
  `level` int DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_cash_flow_statement_report` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `from_period` int DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `row_no` int DEFAULT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `editable` bit(1) NOT NULL DEFAULT b'0',
  `current_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `year_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `sort` int DEFAULT NULL,
  `category` int DEFAULT NULL,
  `account_set_id` bigint DEFAULT NULL,
  `to_period` int DEFAULT NULL,
  `type` int DEFAULT NULL,
  `level` int DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_closing` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `period_end` bit(1) NOT NULL DEFAULT b'0',
  `subject_id` bigint DEFAULT NULL,
  `formula_rule` int DEFAULT NULL,
  `time_type` int DEFAULT NULL,
  `voucher_word_id` bigint DEFAULT NULL,
  `digest` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `voucher_type` int DEFAULT NULL,
  `prior_year_adjustment_subject_id` bigint DEFAULT NULL,
  `adjustment_closing_subject_id` bigint DEFAULT NULL,
  `other_closing_subject_id` bigint DEFAULT NULL,
  `reverse_balance` bit(1) NOT NULL DEFAULT b'0',
  `type` int DEFAULT NULL,
  `account_set_id` bigint DEFAULT NULL,
  `closing_day` int DEFAULT NULL,
  `subject_rules` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_closing_period` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `closing_time` timestamp NULL DEFAULT NULL,
  `account_set_id` bigint DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_closing_template` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_set_id` bigint DEFAULT NULL,
  `preset_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` int DEFAULT NULL,
  `period_end` bit(1) NOT NULL DEFAULT b'0',
  `subject_id` bigint DEFAULT NULL,
  `formula_rule` int DEFAULT NULL,
  `time_type` int DEFAULT NULL,
  `subject_rules` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sort` int DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  `unique_active` int GENERATED ALWAYS AS ((case when (`deleted` = false) then 1 else NULL end)) VIRTUAL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_fms_closing_template_active` (`account_set_id`,`preset_code`,`unique_active`,`tenant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_closing_voucher` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `closing_id` bigint DEFAULT NULL,
  `voucher_id` bigint DEFAULT NULL,
  `voucher_time` timestamp NULL DEFAULT NULL,
  `amount` decimal(24,6) NOT NULL DEFAULT '0.000000',
  `closed` bit(1) NOT NULL DEFAULT b'0',
  `account_set_id` bigint DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_currency` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `exchange_rate` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `standard` bit(1) NOT NULL DEFAULT b'0',
  `account_set_id` bigint DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `account_set_id` (`account_set_id`,`code`,`deleted`,`tenant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_digest` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_set_id` bigint NOT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_finance_indicator` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_set_id` bigint NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` int NOT NULL,
  `formula` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort` int NOT NULL DEFAULT '0',
  `status` int NOT NULL DEFAULT '0',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_finance_parameter` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_set_id` bigint NOT NULL,
  `level` int NOT NULL,
  `subject_code_rule` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ledger_balance_mode` int NOT NULL,
  `deficit_check` bit(1) NOT NULL DEFAULT b'0',
  `voucher_review_required` bit(1) NOT NULL DEFAULT b'0',
  `asset_period_locked` bit(1) NOT NULL DEFAULT b'0',
  `taxpayer_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `taxpayer_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `account_set_id` (`account_set_id`,`deleted`,`tenant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_income_statement_config` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `row_no` int DEFAULT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sort` int DEFAULT NULL,
  `editable` bit(1) NOT NULL DEFAULT b'0',
  `account_set_id` bigint DEFAULT NULL,
  `level` int DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_income_statement_report` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `type` int DEFAULT NULL,
  `from_period` int DEFAULT NULL,
  `to_period` int DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `row_no` int DEFAULT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sort` int DEFAULT NULL,
  `editable` bit(1) NOT NULL DEFAULT b'0',
  `current_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `year_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `account_set_id` bigint DEFAULT NULL,
  `level` int DEFAULT NULL,
  `settled` bit(1) NOT NULL DEFAULT b'0',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_initial_balance` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `subject_id` bigint DEFAULT NULL,
  `auxiliary_accounting` bit(1) NOT NULL DEFAULT b'0',
  `opening_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `opening_quantity` decimal(18,4) NOT NULL DEFAULT '0.0000',
  `year_debit_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `year_debit_quantity` decimal(18,4) NOT NULL DEFAULT '0.0000',
  `year_credit_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `year_credit_quantity` decimal(18,4) NOT NULL DEFAULT '0.0000',
  `year_opening_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `year_opening_quantity` decimal(18,4) NOT NULL DEFAULT '0.0000',
  `profit_loss_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `profit_loss_quantity` decimal(18,4) NOT NULL DEFAULT '0.0000',
  `account_set_id` bigint DEFAULT NULL,
  `assist_balances` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `account_set_id` (`account_set_id`,`subject_id`,`deleted`,`tenant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_report_template` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `row_no` int DEFAULT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `editable` bit(1) NOT NULL DEFAULT b'0',
  `sort` int DEFAULT NULL,
  `row_id` int DEFAULT NULL,
  `type` int DEFAULT NULL,
  `category` int DEFAULT NULL,
  `level` int DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_subject` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` bigint NOT NULL DEFAULT '0',
  `type` int DEFAULT NULL,
  `category` int DEFAULT NULL,
  `balance_direction` int DEFAULT NULL,
  `quantity_unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cash` bit(1) NOT NULL DEFAULT b'0',
  `status` tinyint NOT NULL DEFAULT '0',
  `level` int DEFAULT NULL,
  `quantity_accounting` bit(1) NOT NULL DEFAULT b'0',
  `account_set_id` bigint DEFAULT NULL,
  `auxiliary_type_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `currency_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_subject_template` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` bigint NOT NULL DEFAULT '0',
  `type` int DEFAULT NULL,
  `category` int DEFAULT NULL,
  `balance_direction` int DEFAULT NULL,
  `quantity_unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cash` bit(1) NOT NULL DEFAULT b'0',
  `status` int DEFAULT NULL,
  `level` int DEFAULT NULL,
  `quantity_accounting` bit(1) NOT NULL DEFAULT b'0',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_voucher` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `voucher_word_id` bigint DEFAULT NULL,
  `voucher_number` int DEFAULT NULL,
  `voucher_time` timestamp NULL DEFAULT NULL,
  `voucher_period` int GENERATED ALWAYS AS (((year(`voucher_time`) * 100) + month(`voucher_time`))) VIRTUAL,
  `attachment_urls` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `attachment_count` int NOT NULL DEFAULT '0',
  `debit_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `credit_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `total` decimal(18,2) NOT NULL DEFAULT '0.00',
  `status` int DEFAULT NULL,
  `reviewer_user_id` bigint DEFAULT NULL,
  `account_set_id` bigint DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_voucher_entry` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `digest` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` decimal(18,4) NOT NULL DEFAULT '0.0000',
  `debit_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `credit_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `voucher_id` bigint DEFAULT NULL,
  `subject_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort` int DEFAULT NULL,
  `subject_id` bigint DEFAULT NULL,
  `account_set_id` bigint DEFAULT NULL,
  `unit_price` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `assist_combination_id` bigint DEFAULT NULL,
  `auxiliaries` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_voucher_template` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint NOT NULL,
  `entries` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_set_id` bigint NOT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_voucher_template_category` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_set_id` bigint NOT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_voucher_word` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `print_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `default_status` bit(1) NOT NULL DEFAULT b'0',
  `sort` int NOT NULL DEFAULT '0',
  `account_set_id` bigint DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


-- FMS 科目模板：按《小企业会计准则》(2013) 会计科目表补齐（104 个科目），账套「开始记账」时复制为账套科目；已存在时跳过
INSERT IGNORE INTO `fms_subject_template` (`id`, `code`, `name`, `parent_id`, `type`, `category`, `balance_direction`, `quantity_unit`, `cash`, `status`, `level`, `quantity_accounting`, `creator`, `updater`, `tenant_id`) VALUES
(1, '1001', '库存现金', 0, 1, 1, 1, NULL, b'1', 0, 1, b'0', '1', '1', 0),
(2, '1002', '银行存款', 0, 1, 1, 1, NULL, b'1', 0, 1, b'0', '1', '1', 0),
(3, '1012', '其他货币资金', 0, 1, 1, 1, NULL, b'1', 0, 1, b'0', '1', '1', 0),
(4, '1101', '短期投资', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(5, '1121', '应收票据', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(6, '1122', '应收账款', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(7, '1123', '预付账款', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(8, '1131', '应收股利', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(9, '1132', '应收利息', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(10, '1221', '其他应收款', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(11, '1401', '材料采购', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(12, '1402', '在途物资', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(13, '1403', '原材料', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(14, '1404', '材料成本差异', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(15, '1405', '库存商品', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(16, '1407', '商品进销差价', 0, 1, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(17, '1408', '委托加工物资', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(18, '1411', '周转材料', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(19, '1421', '消耗性生物资产', 0, 1, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(20, '1501', '长期债券投资', 0, 1, 2, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(21, '1511', '长期股权投资', 0, 1, 2, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(22, '1601', '固定资产', 0, 1, 2, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(23, '1602', '累计折旧', 0, 1, 2, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(24, '1604', '在建工程', 0, 1, 2, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(25, '1605', '工程物资', 0, 1, 2, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(26, '1606', '固定资产清理', 0, 1, 2, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(27, '1621', '生产性生物资产', 0, 1, 2, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(28, '1622', '生产性生物资产累计折旧', 0, 1, 2, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(29, '1701', '无形资产', 0, 1, 2, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(30, '1702', '累计摊销', 0, 1, 2, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(31, '1801', '长期待摊费用', 0, 1, 2, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(32, '1901', '待处理财产损溢', 0, 1, 2, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(33, '2001', '短期借款', 0, 2, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(34, '2201', '应付票据', 0, 2, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(35, '2202', '应付账款', 0, 2, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(36, '2203', '预收账款', 0, 2, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(37, '2211', '应付职工薪酬', 0, 2, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(38, '2221', '应交税费', 0, 2, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(39, '222101', '应交增值税', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(40, '22210101', '进项税额', 39, 2, 1, 1, NULL, b'0', 0, 3, b'0', '1', '1', 0),
(41, '22210102', '销项税额抵减', 39, 2, 1, 1, NULL, b'0', 0, 3, b'0', '1', '1', 0),
(42, '22210103', '已交税金', 39, 2, 1, 1, NULL, b'0', 0, 3, b'0', '1', '1', 0),
(43, '22210104', '转出未交增值税', 39, 2, 1, 1, NULL, b'0', 0, 3, b'0', '1', '1', 0),
(44, '22210105', '减免税款', 39, 2, 1, 1, NULL, b'0', 0, 3, b'0', '1', '1', 0),
(45, '22210106', '出口抵减内销产品应纳税额', 39, 2, 1, 1, NULL, b'0', 0, 3, b'0', '1', '1', 0),
(46, '22210107', '销项税额', 39, 2, 1, 2, NULL, b'0', 0, 3, b'0', '1', '1', 0),
(47, '22210108', '出口退税', 39, 2, 1, 2, NULL, b'0', 0, 3, b'0', '1', '1', 0),
(48, '22210109', '进项税额转出', 39, 2, 1, 2, NULL, b'0', 0, 3, b'0', '1', '1', 0),
(49, '22210110', '转出多交增值税', 39, 2, 1, 2, NULL, b'0', 0, 3, b'0', '1', '1', 0),
(50, '222102', '未交增值税', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(51, '222103', '预交增值税', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(52, '222104', '待抵扣进项税额', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(53, '222105', '待认证进项税额', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(54, '222106', '待转销项税额', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(55, '222107', '增值税留抵税额', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(56, '222108', '简易计税', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(57, '222109', '转让金融商品应交增值税', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(58, '222110', '代扣代交增值税', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(59, '222111', '应交所得税', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(60, '222113', '应交教育费附加', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(61, '222114', '应交地方教育费附加', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(62, '222117', '应交城市维护建设税', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(63, '222121', '应交消费税', 38, 2, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(64, '2231', '应付利息', 0, 2, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(65, '2232', '应付利润', 0, 2, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(66, '2241', '其他应付款', 0, 2, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(67, '2401', '递延收益', 0, 2, 2, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(68, '2501', '长期借款', 0, 2, 2, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(69, '2701', '长期应付款', 0, 2, 2, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(70, '3001', '实收资本', 0, 3, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(71, '3002', '资本公积', 0, 3, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(72, '3101', '盈余公积', 0, 3, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(73, '3103', '本年利润', 0, 3, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(74, '3104', '利润分配', 0, 3, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(75, '310415', '未分配利润', 74, 3, 1, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(76, '4001', '生产成本', 0, 4, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(77, '4101', '制造费用', 0, 4, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(78, '4301', '研发支出', 0, 4, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(79, '4401', '工程施工', 0, 4, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(80, '4403', '机械作业', 0, 4, 1, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(81, '5001', '主营业务收入', 0, 5, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(82, '5051', '其他业务收入', 0, 5, 1, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(83, '5111', '投资收益', 0, 5, 2, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(84, '5301', '营业外收入', 0, 5, 2, 2, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(85, '5401', '主营业务成本', 0, 5, 5, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(86, '5402', '其他业务成本', 0, 5, 5, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(87, '5403', '税金及附加', 0, 5, 5, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(88, '540303', '城市维护建设税', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(89, '540310', '教育费附加', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(90, '540313', '地方教育费附加', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(91, '5601', '销售费用', 0, 5, 3, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(92, '560101', '办公用品', 91, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(93, '560102', '房租', 91, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(94, '560107', '差旅费', 91, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(95, '560109', '通讯费', 91, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(96, '560110', '工资', 91, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(97, '5602', '管理费用', 0, 5, 3, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(98, '560209', '工资', 97, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(99, '5603', '财务费用', 0, 5, 3, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(100, '560302', '利息', 99, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(101, '560303', '手续费', 99, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(102, '5711', '营业外支出', 0, 5, 4, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(103, '5801', '所得税费用', 0, 5, 7, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0),
(104, '6000', '以前年度损益调整', 0, 5, 6, 1, NULL, b'0', 0, 1, b'0', '1', '1', 0);
