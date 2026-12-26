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
  `start_time` datetime NULL DEFAULT NULL,
  `standard` int DEFAULT NULL,
  `initialized` bit(1) NOT NULL DEFAULT b'0',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `fms_closing_period` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `closing_time` datetime NULL DEFAULT NULL,
  `account_set_id` bigint DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `voucher_time` datetime NULL DEFAULT NULL,
  `amount` decimal(24,6) NOT NULL DEFAULT '0.000000',
  `closed` bit(1) NOT NULL DEFAULT b'0',
  `account_set_id` bigint DEFAULT NULL,
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `voucher_time` datetime NULL DEFAULT NULL,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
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

-- FMS report seed (begin): detail accounts and report lines.
-- Detail account codes match the report formulas; only new account sets inherit them.
INSERT IGNORE INTO `fms_subject_template` (`id`, `code`, `name`, `parent_id`, `type`, `category`, `balance_direction`, `quantity_unit`, `cash`, `status`, `level`, `quantity_accounting`, `creator`, `updater`, `tenant_id`) VALUES
(105, '530102', '政府补助', 84, 5, 2, 2, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(106, '540301', '消费税', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(107, '540304', '资源税', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(108, '540305', '土地增值税', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(109, '540306', '城镇土地使用税', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(110, '540307', '房产税', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(111, '540308', '车船税', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(112, '540309', '印花税', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(113, '540311', '矿产资源补偿费', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(114, '540312', '排污费', 87, 5, 5, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(115, '560115', '商品维修费', 91, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(116, '560116', '广告和业务宣传费', 91, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(117, '560205', '交际应酬费', 97, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(118, '560213', '开办费', 97, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(119, '560215', '研究费用', 97, 5, 3, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(120, '571103', '坏账损失', 102, 5, 4, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(121, '571104', '无法收回的长期债券投资损失', 102, 5, 4, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(122, '571105', '无法收回的长期股权投资损失', 102, 5, 4, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(123, '571106', '自然灾害等不可抗力造成的损失', 102, 5, 4, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0),
(124, '571107', '税收滞纳金', 102, 5, 4, 1, NULL, b'0', 0, 2, b'0', '1', '1', 0);

-- Report definitions from FmsReportTemplateServiceTest. Subject codes are rebound per account set.
INSERT IGNORE INTO `fms_report_template` (`id`, `name`, `row_no`, `formula`, `remark`, `editable`, `sort`, `row_id`, `type`, `category`, `level`) VALUES
(1, '流动资产：', 0, '[]', NULL, b'0', 0, 0, 1, NULL, 1),
(2, '流动负债：', 0, '[]', NULL, b'0', 32, 0, 1, NULL, 1),
(3, '货币资金', 1, '[{"operator":"+","rules":0,"subjectId":1331,"subjectName":"库存现金","subjectNumber":"1001"},{"operator":"+","rules":0,"subjectId":1332,"subjectName":"银行存款","subjectNumber":"1002"},{"operator":"+","rules":0,"subjectId":1333,"subjectName":"其他货币资金","subjectNumber":"1012"}]', NULL, b'1', 1, 1, 1, NULL, 2),
(4, '短期借款', 31, '[{"operator":"+","rules":0,"subjectId":1375,"subjectName":"短期借款","subjectNumber":"2001"}]', NULL, b'1', 33, 1, 1, NULL, 2),
(5, '短期投资', 2, '[{"operator":"+","rules":0,"subjectId":1334,"subjectName":"短期投资","subjectNumber":"1101"}]', NULL, b'1', 2, 2, 1, NULL, 2),
(6, '应付票据', 32, '[{"operator":"+","rules":0,"subjectId":1376,"subjectName":"应付票据","subjectNumber":"2201"}]', NULL, b'1', 34, 2, 1, NULL, 2),
(7, '应收票据', 3, '[{"operator":"+","rules":0,"subjectId":1339,"subjectName":"应收票据","subjectNumber":"1121"}]', NULL, b'1', 3, 3, 1, NULL, 2),
(8, '应付账款', 33, '[{"operator":"+","rules":4,"subjectId":1341,"subjectName":"预付账款","subjectNumber":"1123"},{"operator":"+","rules":4,"subjectId":1377,"subjectName":"应付账款","subjectNumber":"2202"}]', NULL, b'1', 35, 3, 1, NULL, 2),
(9, '应收账款', 4, '[{"operator":"+","rules":3,"subjectId":1340,"subjectName":"应收账款","subjectNumber":"1122"},{"operator":"+","rules":3,"subjectId":1378,"subjectName":"预收账款","subjectNumber":"2203"}]', NULL, b'1', 4, 4, 1, NULL, 2),
(10, '预收账款', 34, '[{"operator":"+","rules":4,"subjectId":1340,"subjectName":"应收账款","subjectNumber":"1122"},{"operator":"+","rules":4,"subjectId":1378,"subjectName":"预收账款","subjectNumber":"2203"}]', NULL, b'1', 36, 4, 1, NULL, 2),
(11, '预付账款', 5, '[{"operator":"+","rules":3,"subjectId":1341,"subjectName":"预付账款","subjectNumber":"1123"},{"operator":"+","rules":3,"subjectId":1377,"subjectName":"应付账款","subjectNumber":"2202"}]', NULL, b'1', 5, 5, 1, NULL, 2),
(12, '应付职工薪酬', 35, '[{"operator":"+","rules":0,"subjectId":1379,"subjectName":"应付职工薪酬","subjectNumber":"2211"}]', NULL, b'1', 37, 5, 1, NULL, 2),
(13, '应收股利', 6, '[{"operator":"+","rules":0,"subjectId":1342,"subjectName":"应收股利","subjectNumber":"1131"}]', NULL, b'1', 6, 6, 1, NULL, 2),
(14, '应交税费', 36, '[{"operator":"+","rules":0,"subjectId":1393,"subjectName":" 应交税费","subjectNumber":"2221"}]', NULL, b'1', 38, 6, 1, NULL, 2),
(15, '应收利息', 7, '[{"operator":"+","rules":0,"subjectId":1343,"subjectName":"应收利息","subjectNumber":"1132"}]', NULL, b'1', 7, 7, 1, NULL, 2),
(16, '应付利息', 37, '[{"operator":"+","rules":0,"subjectId":1412,"subjectName":"应付利息","subjectNumber":"2231"}]', NULL, b'1', 39, 7, 1, NULL, 2),
(17, '其他应收款', 8, '[{"operator":"+","rules":0,"subjectId":1344,"subjectName":"其他应收款","subjectNumber":"1221"}]', NULL, b'1', 8, 8, 1, NULL, 2),
(18, '应付利润', 38, '[{"operator":"+","rules":0,"subjectId":1413,"subjectName":"应付利润","subjectNumber":"2232"}]', NULL, b'1', 40, 8, 1, NULL, 2),
(19, '存货', 9, '[{"operator":"+","rules":0,"subjectId":1345,"subjectName":"材料采购","subjectNumber":"1401"},{"operator":"+","rules":0,"subjectId":1346,"subjectName":"在途物资","subjectNumber":"1402"},{"operator":"+","rules":0,"subjectId":1347,"subjectName":"原材料","subjectNumber":"1403"},{"operator":"+","rules":0,"subjectId":1348,"subjectName":"材料成本差异","subjectNumber":"1404"},{"operator":"+","rules":0,"subjectId":1349,"subjectName":"库存商品","subjectNumber":"1405"},{"operator":"-","rules":0,"subjectId":1350,"subjectName":"商品进销差价","subjectNumber":"1407"},{"operator":"+","rules":0,"subjectId":1351,"subjectName":"委托加工物资","subjectNumber":"1408"},{"operator":"+","rules":0,"subjectId":1352,"subjectName":"周转材料","subjectNumber":"1411"},{"operator":"+","rules":0,"subjectId":1353,"subjectName":"消耗性生物资产","subjectNumber":"1421"},{"operator":"+","rules":0,"subjectId":1437,"subjectName":"生产成本","subjectNumber":"4001"},{"operator":"+","rules":0,"subjectId":1440,"subjectName":"制造费用","subjectNumber":"4101"},{"operator":"+","rules":0,"subjectId":1442,"subjectName":"工程施工","subjectNumber":"4401"},{"operator":"+","rules":0,"subjectId":1443,"subjectName":"机械作业","subjectNumber":"4403"}]', NULL, b'1', 9, 9, 1, NULL, 2),
(20, '其他应付款', 39, '[{"operator":"+","rules":0,"subjectId":1414,"subjectName":"其他应付款","subjectNumber":"2241"}]', NULL, b'1', 41, 9, 1, NULL, 2),
(21, '其中：原材料', 10, '[{"operator":"+","rules":0,"subjectId":1347,"subjectName":"原材料","subjectNumber":"1403"}]', NULL, b'1', 10, 10, 1, NULL, 2),
(22, '其他流动负债', 40, '[{"operator":"+","rules":0,"subjectId":1396,"subjectName":"待转销项税额","subjectNumber":"222106"}]', NULL, b'1', 42, 10, 1, NULL, 2),
(23, '在产品', 11, '[{"operator":"+","rules":0,"subjectId":1437,"subjectName":"生产成本","subjectNumber":"4001"},{"operator":"+","rules":0,"subjectId":1440,"subjectName":"制造费用","subjectNumber":"4101"},{"operator":"+","rules":0,"subjectId":1442,"subjectName":"工程施工","subjectNumber":"4401"},{"operator":"+","rules":0,"subjectId":1443,"subjectName":"机械作业","subjectNumber":"4403"}]', NULL, b'1', 11, 11, 1, NULL, 2),
(24, '流动负债合计', 41, '["L31+L32+L33+L34+L35+L36+L37+L38+L39+L40"]', NULL, b'0', 43, 11, 1, NULL, 1),
(25, '库存商品', 12, '[{"operator":"+","rules":0,"subjectId":1349,"subjectName":"库存商品","subjectNumber":"1405"}]', NULL, b'1', 12, 12, 1, NULL, 2),
(26, '非流动负债：', 0, '[]', NULL, b'0', 44, 12, 1, NULL, 1),
(27, '周转材料', 13, '[{"operator":"+","rules":0,"subjectId":1352,"subjectName":"周转材料","subjectNumber":"1411"}]', NULL, b'1', 13, 13, 1, NULL, 2),
(28, '长期借款', 42, '[{"operator":"+","rules":0,"subjectId":1416,"subjectName":"长期借款","subjectNumber":"2501"}]', NULL, b'1', 45, 13, 1, NULL, 2),
(29, '其他流动资产', 14, '[{"operator":"+","rules":0,"subjectId":1394,"subjectName":"待抵扣进项税额","subjectNumber":"222104"},{"operator":"+","rules":0,"subjectId":1395,"subjectName":"待认证进项税额","subjectNumber":"222105"},{"operator":"+","rules":1,"subjectId":1392,"subjectName":"未交增值税","subjectNumber":"222102"},{"operator":"+","rules":0,"subjectId":1397,"subjectName":"增值税留抵税额","subjectNumber":"222107"}]', NULL, b'1', 14, 14, 1, NULL, 2),
(30, '长期应付款', 43, '[{"operator":"+","rules":0,"subjectId":1417,"subjectName":"长期应付款","subjectNumber":"2701"}]', NULL, b'1', 46, 14, 1, NULL, 2),
(31, '流动资产合计', 15, '["L1+L2+L3+L4+L5+L6+L7+L8+L9+L14"]', NULL, b'0', 15, 15, 1, NULL, 1),
(32, '递延收益', 44, '[{"operator":"+","rules":0,"subjectId":1415,"subjectName":"递延收益","subjectNumber":"2401"}]', NULL, b'1', 47, 15, 1, NULL, 2),
(33, '非流动资产：', 0, '[]', NULL, b'0', 16, 16, 1, NULL, 1),
(34, '其他非流动负债', 45, '[]', NULL, b'0', 48, 16, 1, NULL, 2),
(35, '长期债券投资', 16, '[{"operator":"+","rules":0,"subjectId":1354,"subjectName":"长期债券投资","subjectNumber":"1501"}]', NULL, b'1', 17, 17, 1, NULL, 2),
(36, '非流动负债合计', 46, '["L42+L43+L44+L45"]', NULL, b'0', 49, 17, 1, NULL, 1),
(37, '长期股权投资', 17, '[{"operator":"+","rules":0,"subjectId":1357,"subjectName":"长期股权投资","subjectNumber":"1511"}]', NULL, b'1', 18, 18, 1, NULL, 2),
(38, '负债合计', 47, '["L41+L46"]', NULL, b'0', 50, 18, 1, NULL, 1),
(39, '固定资产原价', 18, '[{"operator":"+","rules":0,"subjectId":1360,"subjectName":"固定资产","subjectNumber":"1601"}]', NULL, b'1', 19, 19, 1, NULL, 2),
(40, '减：累计折旧', 19, '[{"operator":"+","rules":0,"subjectId":1361,"subjectName":"累计折旧","subjectNumber":"1602"}]', NULL, b'1', 20, 20, 1, NULL, 2),
(41, '固定资产账面价值', 20, '["L18-L19"]', NULL, b'0', 21, 21, 1, NULL, 2),
(42, '在建工程', 21, '[{"operator":"+","rules":0,"subjectId":1362,"subjectName":"在建工程","subjectNumber":"1604"}]', NULL, b'1', 22, 22, 1, NULL, 2),
(43, '工程物资', 22, '[{"operator":"+","rules":0,"subjectId":1367,"subjectName":"工程物资","subjectNumber":"1605"}]', NULL, b'1', 23, 23, 1, NULL, 2),
(44, '固定资产清理', 23, '[{"operator":"+","rules":0,"subjectId":1368,"subjectName":"固定资产清理","subjectNumber":"1606"}]', NULL, b'1', 24, 24, 1, NULL, 2),
(45, '生产性生物资产', 24, '[{"operator":"+","rules":0,"subjectId":1369,"subjectName":"生产性生物资产","subjectNumber":"1621"},{"operator":"-","rules":0,"subjectId":1370,"subjectName":"生产性生物资产累计折旧","subjectNumber":"1622"}]', NULL, b'1', 25, 25, 1, NULL, 2),
(46, '所有者权益（或股东权益）：', 0, '[]', NULL, b'0', 51, 25, 1, NULL, 1),
(47, '无形资产', 25, '[{"operator":"+","rules":0,"subjectId":1371,"subjectName":"无形资产","subjectNumber":"1701"},{"operator":"-","rules":0,"subjectId":1372,"subjectName":"累计摊销","subjectNumber":"1702"}]', NULL, b'1', 26, 26, 1, NULL, 2),
(48, '实收资本（或股本）', 48, '[{"operator":"+","rules":0,"subjectId":1418,"subjectName":"实收资本","subjectNumber":"3001"}]', NULL, b'1', 52, 26, 1, NULL, 2),
(49, '开发支出', 26, '[{"operator":"+","rules":0,"subjectId":1441,"subjectName":"研发支出","subjectNumber":"4301"}]', NULL, b'1', 27, 27, 1, NULL, 2),
(50, '资本公积', 49, '[{"operator":"+","rules":0,"subjectId":1419,"subjectName":"资本公积","subjectNumber":"3002"}]', NULL, b'1', 53, 27, 1, NULL, 2),
(51, '长期待摊费用', 27, '[{"operator":"+","rules":0,"subjectId":1373,"subjectName":"长期待摊费用","subjectNumber":"1801"}]', NULL, b'1', 28, 28, 1, NULL, 2),
(52, '盈余公积', 50, '[{"operator":"+","rules":0,"subjectId":1424,"subjectName":"盈余公积","subjectNumber":"3101"}]', NULL, b'1', 54, 28, 1, NULL, 2),
(53, '其他非流动资产', 28, '[{"operator":"+","rules":0,"subjectId":1374,"subjectName":"待处理财产损溢","subjectNumber":"1901"}]', NULL, b'1', 29, 29, 1, NULL, 2),
(54, '未分配利润', 51, '[{"operator":"+","rules":0,"subjectId":1428,"subjectName":"本年利润","subjectNumber":"3103"},{"operator":"+","rules":0,"subjectId":1429,"subjectName":"利润分配","subjectNumber":"3104"}]', NULL, b'1', 55, 29, 1, NULL, 2),
(55, '非流动资产合计', 29, '["L16+L17+L20+L21+L22+L23+L24+L25+L26+L27+L28"]', NULL, b'0', 30, 30, 1, NULL, 1),
(56, '所有者权益（或股东权益）合计', 52, '["L48+L49+L50+L51"]', NULL, b'0', 56, 30, 1, NULL, 1),
(57, '资产总计', 30, '["L15+L29"]', NULL, b'0', 31, 31, 1, NULL, 1),
(58, '负债和所有者权益（或股东权益）总计', 53, '["L47+L52"]', NULL, b'0', 57, 31, 1, NULL, 1),
(59, '一、营业收入', 1, '[{"operator":"+","rules":6,"subjectId":1444,"subjectName":"主营业务收入","subjectNumber":"5001"},{"operator":"+","rules":6,"subjectId":1445,"subjectName":"其他业务收入","subjectNumber":"5051"}]', NULL, b'1', 0, NULL, 2, NULL, 1),
(60, '减：营业成本', 2, '[{"operator":"+","rules":5,"subjectId":1453,"subjectName":"主营业务成本","subjectNumber":"5401"},{"operator":"+","rules":5,"subjectId":1454,"subjectName":"其他业务成本","subjectNumber":"5402"}]', NULL, b'1', 1, NULL, 2, NULL, 2),
(61, '税金及附加', 3, '[{"operator":"+","rules":5,"subjectId":1455,"subjectName":"税金及附加","subjectNumber":"5403"}]', NULL, b'1', 2, NULL, 2, NULL, 2),
(62, '其中：消费税', 4, '[{"operator":"+","rules":5,"subjectId":1456,"subjectName":"消费税","subjectNumber":"540301"}]', NULL, b'1', 3, NULL, 2, NULL, 3),
(63, '城市维护建设税', 6, '[{"operator":"+","rules":5,"subjectId":1457,"subjectName":"城市维护建设税","subjectNumber":"540303"}]', NULL, b'1', 4, NULL, 2, NULL, 3),
(64, '资源税', 7, '[{"operator":"+","rules":5,"subjectId":1458,"subjectName":"资源税","subjectNumber":"540304"}]', NULL, b'1', 5, NULL, 2, NULL, 3),
(65, '土地增值税', 8, '[{"operator":"+","rules":5,"subjectId":1459,"subjectName":"土地增值税","subjectNumber":"540305"}]', NULL, b'1', 6, NULL, 2, NULL, 3),
(66, '城镇土地使用税、房产税、车船税、印花税', 9, '[{"operator":"+","rules":5,"subjectId":1460,"subjectName":"城镇土地使用税","subjectNumber":"540306"},{"operator":"+","rules":5,"subjectId":1462,"subjectName":"车船税","subjectNumber":"540308"},{"operator":"+","rules":5,"subjectId":1461,"subjectName":"房产税","subjectNumber":"540307"},{"operator":"+","rules":5,"subjectId":1463,"subjectName":"印花税","subjectNumber":"540309"}]', NULL, b'1', 7, NULL, 2, NULL, 3),
(67, '教育费附加、矿产资源补偿费、排污费', 10, '[{"operator":"+","rules":5,"subjectId":1466,"subjectName":"排污费","subjectNumber":"540312"},{"operator":"+","rules":5,"subjectId":1465,"subjectName":"矿产资源补偿费","subjectNumber":"540311"},{"operator":"+","rules":5,"subjectId":1464,"subjectName":"教育费附加","subjectNumber":"540310"}]', NULL, b'1', 8, NULL, 2, NULL, 3),
(68, '销售费用', 11, '[{"operator":"+","rules":5,"subjectId":1468,"subjectName":"销售费用","subjectNumber":"5601"}]', NULL, b'1', 9, NULL, 2, NULL, 2),
(69, '其中：商品维修费', 12, '[{"operator":"+","rules":5,"subjectId":1483,"subjectName":"商品维修费","subjectNumber":"560115"}]', NULL, b'1', 10, NULL, 2, NULL, 3),
(70, '广告费和业务宣传费', 13, '[{"operator":"+","rules":5,"subjectId":1484,"subjectName":"广告和业务宣传费","subjectNumber":"560116"}]', NULL, b'1', 11, NULL, 2, NULL, 3),
(71, '管理费用', 14, '[{"operator":"+","rules":5,"subjectId":1486,"subjectName":"管理费用","subjectNumber":"5602"}]', NULL, b'1', 12, NULL, 2, NULL, 2),
(72, '其中：开办费', 15, '[{"operator":"+","rules":5,"subjectId":1499,"subjectName":"开办费","subjectNumber":"560213"}]', NULL, b'1', 13, NULL, 2, NULL, 3),
(73, '业务招待费', 16, '[{"operator":"+","rules":5,"subjectId":1491,"subjectName":"交际应酬费","subjectNumber":"560205"}]', NULL, b'1', 14, NULL, 2, NULL, 3),
(74, '研究费用', 17, '[{"operator":"+","rules":5,"subjectId":1501,"subjectName":"研究费用","subjectNumber":"560215"}]', NULL, b'1', 15, NULL, 2, NULL, 3),
(75, '财务费用', 18, '[{"operator":"+","rules":5,"subjectId":1503,"subjectName":"财务费用","subjectNumber":"5603"}]', NULL, b'1', 16, NULL, 2, NULL, 2),
(76, '其中：利息费用（收入以“-”号填列）', 19, '[{"operator":"+","rules":5,"subjectId":1505,"subjectName":"利息","subjectNumber":"560302"}]', NULL, b'1', 17, NULL, 2, NULL, 3),
(77, '加：投资收益（损失以“-”号填列）', 20, '[{"operator":"+","rules":6,"subjectId":1446,"subjectName":"投资收益","subjectNumber":"5111"}]', NULL, b'1', 18, NULL, 2, NULL, 2),
(78, '二、营业利润（亏损以“-”号填列）', 21, '["L1-L2-L3-L11-L14-L18+L20"]', NULL, b'0', 19, NULL, 2, NULL, 1),
(79, '加：营业外收入', 22, '[{"operator":"+","rules":6,"subjectId":1447,"subjectName":"营业外收入","subjectNumber":"5301"}]', NULL, b'1', 20, NULL, 2, NULL, 2),
(80, '其中：政府补助', 23, '[{"operator":"+","rules":6,"subjectId":1449,"subjectName":"政府补助","subjectNumber":"530102"}]', NULL, b'1', 21, NULL, 2, NULL, 3),
(81, '减：营业外支出', 24, '[{"operator":"+","rules":5,"subjectId":1508,"subjectName":"营业外支出","subjectNumber":"5711"}]', NULL, b'1', 22, NULL, 2, NULL, 2),
(82, '其中：坏账损失', 25, '[{"operator":"+","rules":5,"subjectId":1511,"subjectName":"坏账损失","subjectNumber":"571103"}]', NULL, b'1', 23, NULL, 2, NULL, 3),
(83, '无法收回的长期债券投资损失', 26, '[{"operator":"+","rules":5,"subjectId":1512,"subjectName":"无法收回的长期债券投资损失","subjectNumber":"571104"}]', NULL, b'1', 24, NULL, 2, NULL, 3),
(84, '无法收回的长期股权投资损失', 27, '[{"operator":"+","rules":5,"subjectId":1513,"subjectName":"无法收回的长期股权投资损失","subjectNumber":"571105"}]', NULL, b'1', 25, NULL, 2, NULL, 3),
(85, '自然灾害等不可抗力因素造成的损失', 28, '[{"operator":"+","rules":5,"subjectId":1514,"subjectName":"自然灾害等不可抗力造成的损失","subjectNumber":"571106"}]', NULL, b'1', 26, NULL, 2, NULL, 3),
(86, '税收滞纳金', 29, '[{"operator":"+","rules":5,"subjectId":1515,"subjectName":"税收滞纳金","subjectNumber":"571107"}]', NULL, b'1', 27, NULL, 2, NULL, 3),
(87, '三、利润总额（亏损总额以“-”号填列）', 30, '["L21+L22-L24"]', NULL, b'0', 28, NULL, 2, NULL, 1),
(88, '减：所得税费用', 31, '[{"operator":"+","rules":5,"subjectId":1519,"subjectName":"所得税费用","subjectNumber":"5801"}]', NULL, b'1', 29, NULL, 2, NULL, 2),
(89, '四、净利润（净亏损以“-”号填列）', 32, '["L30-L31"]', NULL, b'0', 30, NULL, 2, NULL, 1),
(90, '一、经营活动产生的现金流量：', 0, '[]', NULL, b'0', 0, 0, 3, 1, 1),
(91, '销售产成品、商品、提供劳务收到的现金', 1, '["IN1-((BA[3,2]-BA[3,1])+(BA[4,2]-BA[4,1])-(BA[34,2]-BA[34,1]))+EX5+EX11"]', NULL, b'0', 1, 1, 3, 1, 2),
(92, '收到其他与经营活动有关的现金', 2, '["((IN22-(BA[8,2]-BA[8,1])) < 0 ? 0 : (IN22-(BA[8,2]-BA[8,1])))"]', NULL, b'0', 2, 2, 3, 1, 2),
(93, '购买原材料、商品、接受劳务支付的现金', 3, '["IN2+(BA[9,2]-BA[9,1])-(BA[32,2]-BA[32,1])-(BA[33,2]-BA[33,1])+(BA[5,2]-BA[5,1])+EX6"]', NULL, b'0', 3, 3, 3, 1, 2),
(94, '支付的职工薪酬', 4, '["EX4"]', NULL, b'0', 4, 4, 3, 1, 2),
(95, '支付的税费', 5, '["EX12-(BA[36,2]-BA[36,1])"]', NULL, b'0', 5, 5, 3, 1, 2),
(96, '支付其他与经营活动有关的现金', 6, '["(((IN24+IN14+IN11+IN18+IN3+IN19)-(EX15+EX16+EX4+EX18+EX14+EX17+EX13+EX10+EX9+EX8-EX19)+(BA[14,2]-BA[14,1])-(BA[39,2]-BA[39,1]-(BA[35,2]-BA[35,1])-(BA[40,2]-BA[40,1]))) < 0 ? 0 : ((IN24+IN14+IN11+IN18+IN3+IN19)-(EX15+EX16+EX4+EX18+EX14+EX17+EX13+EX10+EX9+EX8-EX19)+(BA[14,2]-BA[14,1])-(BA[39,2]-BA[39,1]-(BA[35,2]-BA[35,1])-(BA[40,2]-BA[40,1]))))"]', NULL, b'0', 6, 6, 3, 1, 2),
(97, '经营活动产生的现金流量净额', 7, '["L1+L2-L3-L4-L5-L6"]', NULL, b'0', 7, 7, 3, 1, 2),
(98, '二、投资活动产生的现金流量：', 0, '[]', NULL, b'0', 8, 8, 3, 1, 1),
(99, '收回短期投资、长期债券投资和长期股权投资收到的现金', 8, '["((BA[2,2]-BA[2,1])+(BA[16,2]-BA[16,1])+(BA[17,2]-BA[17,1]))*(-1) < 0 ? 0 : ((BA[2,2]-BA[2,1])+(BA[16,2]-BA[16,1])+(BA[17,2]-BA[17,1]))*(-1)"]', NULL, b'0', 9, 9, 3, 1, 2),
(100, '取得投资收益收到的现金', 9, '["IN20-((BA[7,2]-BA[7,1])+(BA[6,2]-BA[6,1]))"]', NULL, b'0', 10, 10, 3, 1, 2),
(101, '处置固定资产、无形资产和其他非流动资产收回的现金净额', 10, '[]', NULL, b'0', 11, 11, 3, 1, 2),
(102, '短期投资、长期债券投资和长期股权投资支付的现金', 11, '["(((BA[2,2]-BA[2,1])+(BA[16,2]-BA[16,1])+(BA[17,2]-BA[17,1]))*(-1)) < 0 ? (((BA[2,2]-BA[2,1])+(BA[16,2]-BA[16,1])+(BA[17,2]-BA[17,1]))*(-1))*(-1) : 0"]', NULL, b'0', 12, 12, 3, 1, 2),
(103, '购建固定资产、无形资产和其他非流动资产支付的现金', 12, '["((BA[21,2]-BA[21,1])+(BA[20,2]-BA[20,1])+(BA[25,2]-BA[25,1])+(BA[28,2]-BA[28,1])+(BA[23,2]-BA[23,1])+(BA[22,2]-BA[22,1])+(BA[26,2]-BA[26,1])+(BA[27,2]-BA[27,1])+(BA[24,2]-BA[24,1]))+(EX15+EX16+EX18)+(EX13+EX17)"]', NULL, b'0', 13, 13, 3, 1, 2),
(104, '投资活动产生的现金流量净额', 13, '["L8+L9+L10-L11-L12"]', NULL, b'0', 14, 14, 3, 1, 2),
(105, '三、筹资活动产生的现金流量：', 0, '[]', NULL, b'0', 15, 15, 3, 1, 1),
(106, '取得借款收到的现金', 14, '["((BA[31,2]-BA[31,1])+(BA[42,2]-BA[42,1])+(BA[43,2]-BA[43,1])+(BA[44,2]-BA[44,1])+(BA[45,2]-BA[45,1])) < 0 ? 0 : ((BA[31,2]-BA[31,1])+(BA[42,2]-BA[42,1])+(BA[43,2]-BA[43,1])+(BA[44,2]-BA[44,1])+(BA[45,2]-BA[45,1]))"]', NULL, b'0', 16, 16, 3, 1, 2),
(107, '吸收投资者投资收到的现金', 15, '["(BA[48,2]-BA[48,1])+(BA[49,2]-BA[49,1])+(BA[50,2]-BA[50,1])"]', NULL, b'0', 17, 17, 3, 1, 2),
(108, '偿还借款本金支付的现金', 16, '["((BA[31,2]-BA[31,1])+(BA[42,2]-BA[42,1])+(BA[43,2]-BA[43,1])+(BA[44,2]-BA[44,1])+(BA[45,2]-BA[45,1])) < 0 ? ((BA[31,2]-BA[31,1])+(BA[42,2]-BA[42,1])+(BA[43,2]-BA[43,1])+(BA[44,2]-BA[44,1])+(BA[45,2]-BA[45,1]))*(-1) : 0"]', NULL, b'0', 18, 18, 3, 1, 2),
(109, '偿还借款利息支付的现金', 17, '["IN19-(BA[37,2]-BA[37,1])"]', NULL, b'0', 19, 19, 3, 1, 2),
(110, '分配利润支付的现金', 18, '["IN32-((BA[38,2]-BA[38,1])+(BA[51,2]-BA[51,1]))"]', NULL, b'0', 20, 20, 3, 1, 2),
(111, '筹资活动产生的现金流量净额', 19, '["L14+L15-L16-L17-L18"]', NULL, b'0', 21, 21, 3, 1, 2),
(112, '四、现金净增加额', 20, '["L7+L13+L19"]', NULL, b'0', 22, 22, 3, 1, 1),
(113, '加：期初现金余额', 21, '["BA[1,1]"]', NULL, b'0', 23, 23, 3, 1, 2),
(114, '五、期末现金余额', 22, '["L20+L21"]', NULL, b'0', 24, 24, 3, 1, 1),
(115, '支付给职工的工资', 1, '[{"operator":"+","rules":5,"subjectId":1379,"subjectName":"应付职工薪酬","subjectNumber":"2211"}]', NULL, b'1', 0, NULL, 4, 1, 1),
(116, '支付给职工的四金', 2, '[]', NULL, b'1', 1, NULL, 4, 1, 1),
(117, '支付给职工的其他福利费', 3, '[]', NULL, b'1', 2, NULL, 4, 1, 1),
(118, '支付给职工以及为职工支付的现金', 4, '["L1+L2+L3"]', '行 1、2、3 之和，参与现金流量表行 4 计算', b'0', 3, NULL, 4, 1, 2),
(119, '销项税额（小规模纳税人填本年累计应交增值税）', 5, '[{"operator":"+","rules":6,"subjectId":1388,"subjectName":"销项税额","subjectNumber":"22210107"}]', '参与现金流量表行 1 计算', b'1', 4, NULL, 4, 1, 1),
(120, '进项税额（小规模纳税人不填此项）', 6, '[{"operator":"+","rules":5,"subjectId":1382,"subjectName":"进项税额","subjectNumber":"22210101"}]', '参与现金流量表行 3 计算', b'1', 5, NULL, 4, 1, 1),
(121, '应交增值税', 7, '["L5-L6"]', '行 5、6 之差', b'0', 6, NULL, 4, 1, 2),
(122, '主营业务税金及附加', 8, '[{"operator":"+","rules":7,"subjectId":1455,"subjectName":"税金及附加","subjectNumber":"5403"}]', '参与现金流量表行 6 计算', b'1', 7, NULL, 4, 1, 1),
(123, '所得税', 9, '[{"operator":"+","rules":7,"subjectId":1519,"subjectName":"所得税费用","subjectNumber":"5801"}]', '参与现金流量表行 6 计算', b'1', 8, NULL, 4, 1, 1),
(124, '管理费用中列支的税金', 10, '[]', '参与现金流量表行 6 计算', b'1', 9, NULL, 4, 1, 1),
(125, '在其他业务支出中列支的税金', 11, '[]', '参与现金流量表行 1 计算', b'1', 10, NULL, 4, 1, 1),
(126, '应缴纳各项税金合计', 12, '["L7+L8+L9+L10+L11"]', '行 7、8、9、10、11 之和，参与现金流量表行 5 计算', b'0', 11, NULL, 4, 1, 2),
(127, '计提固定资产折旧', 13, '[{"operator":"+","rules":6,"subjectId":1370,"subjectName":"生产性生物资产累计折旧","subjectNumber":"1622"},{"operator":"+","rules":6,"subjectId":1361,"subjectName":"累计折旧","subjectNumber":"1602"}]', '参与现金流量表行 6、12 计算', b'1', 12, NULL, 4, 1, 1),
(128, '利息支出', 14, '[{"operator":"+","rules":7,"subjectId":1505,"subjectName":"利息","subjectNumber":"560302"}]', '参与现金流量表行 6 计算', b'1', 13, NULL, 4, 1, 1),
(129, '无形资产摊销', 15, '[]', '参与现金流量表行 6、12 计算', b'1', 14, NULL, 4, 1, 1),
(130, '长期待摊费用摊销', 16, '[]', '参与现金流量表行 6、12 计算', b'1', 15, NULL, 4, 1, 1),
(131, '计提的各项减值准备（仅反映本年与上年计提的差额）', 17, '[]', '参与现金流量表行 12 计算', b'1', 16, NULL, 4, 1, 1),
(132, '处置固定资产、无形资产和其他长期资产的损失（减：收益）', 18, '[]', '参与现金流量表行 6、12 计算', b'1', 17, NULL, 4, 1, 1),
(133, '汇兑收益（减：汇兑损失）', 19, '[]', '参与现金流量表行 6 计算', b'1', 18, NULL, 4, 1, 1),
(134, '不涉及现金收支的投资活动', 20, '[]', '参与现金流量表行 8 计算', b'1', 19, NULL, 4, 1, 1),
(135, '不涉及现金收支的筹资活动', 21, '[]', '参与现金流量表行 15 计算', b'1', 20, NULL, 4, 1, 1);
-- FMS report seed (end).
