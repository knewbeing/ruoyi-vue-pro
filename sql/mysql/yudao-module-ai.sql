-- yudao-module-ai 表结构（仅结构，不含业务数据），共 47 张表
-- springai、langchain4j、agentscope 三种 AI 实现共用此表结构。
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
CREATE TABLE IF NOT EXISTS `ai_agent` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(64) DEFAULT NULL,
  `name` varchar(64) NOT NULL,
  `description` varchar(512) DEFAULT NULL,
  `avatar` varchar(512) DEFAULT NULL,
  `category` int NOT NULL DEFAULT '0',
  `sort` int NOT NULL DEFAULT '0',
  `user_id` bigint NOT NULL,
  `public_status` bit(1) NOT NULL DEFAULT b'0',
  `status` tinyint NOT NULL DEFAULT '0',
  `system_prompt` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `provider_id` bigint DEFAULT NULL,
  `model_id` bigint DEFAULT NULL,
  `temperature` double DEFAULT NULL,
  `max_tokens` int DEFAULT NULL,
  `welcome_message` mediumtext,
  `preset_questions` mediumtext,
  `skill_enabled` bit(1) NOT NULL DEFAULT b'0',
  `skill_ids` mediumtext,
  `mcp_enabled` bit(1) NOT NULL DEFAULT b'0',
  `mcp_ids` mediumtext,
  `tool_enabled` bit(1) NOT NULL DEFAULT b'0',
  `tool_ids` mediumtext,
  `workflow_enabled` bit(1) NOT NULL DEFAULT b'0',
  `workflow_ids` mediumtext,
  `knowledge_enabled` bit(1) NOT NULL DEFAULT b'0',
  `knowledge_base_ids` mediumtext,
  `web_search_enabled` bit(1) NOT NULL DEFAULT b'0',
  `memory_enabled` bit(1) NOT NULL DEFAULT b'0',
  `sub_agent_enabled` bit(1) NOT NULL DEFAULT b'0',
  `sub_agent_ids` mediumtext,
  `sandbox_config_id` bigint DEFAULT NULL,
  `sensitive_filter_enabled` bit(1) NOT NULL DEFAULT b'0',
  `sensitive_word_config_id` bigint DEFAULT NULL,
  `hook_ids` mediumtext,
  `version` varchar(32) DEFAULT '1.0.0',
  `max_iterations` int NOT NULL DEFAULT '10',
  `show_tool_process` bit(1) NOT NULL DEFAULT b'1',
  `tool_choice_strategy` tinyint NOT NULL DEFAULT '1',
  `tool_choice_name` varchar(100) DEFAULT NULL,
  `task_enabled` bit(1) NOT NULL DEFAULT b'1',
  `ask_question_enabled` bit(1) NOT NULL DEFAULT b'1',
  `compaction_enabled` bit(1) NOT NULL DEFAULT b'1',
  `compaction_config` varchar(500) DEFAULT NULL,
  `agent_mode` tinyint NOT NULL DEFAULT '1',
  `a2a_config` mediumtext,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_tenant_code` (`tenant_id`,`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI Agent 表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_asr` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `model_id` bigint NOT NULL,
  `model_name` varchar(64) NOT NULL DEFAULT '',
  `platform` varchar(32) NOT NULL,
  `model` varchar(255) NOT NULL DEFAULT '',
  `file_name` varchar(255) NOT NULL DEFAULT '',
  `audio_url` mediumtext NOT NULL,
  `status` tinyint NOT NULL,
  `original_text` longtext,
  `edited_text` longtext,
  `error_message` mediumtext,
  `duration` int DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 语音识别';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_automation` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(128) NOT NULL,
  `description` varchar(512) DEFAULT NULL,
  `cron_expression` varchar(64) NOT NULL,
  `target_type` tinyint NOT NULL,
  `target_id` bigint NOT NULL,
  `input_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `notify_channel_id` bigint DEFAULT NULL,
  `user_id` bigint NOT NULL,
  `status` tinyint NOT NULL DEFAULT '0',
  `last_execute_time` datetime(6) DEFAULT NULL,
  `last_execute_status` tinyint DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 定时任务表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_automation_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `automation_id` bigint NOT NULL,
  `trigger_mode` tinyint NOT NULL DEFAULT '1',
  `status` tinyint NOT NULL,
  `ref_session_id` bigint DEFAULT NULL,
  `ref_workflow_run_id` bigint DEFAULT NULL,
  `output_summary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `error_message` mediumtext,
  `start_time` timestamp NOT NULL,
  `end_time` datetime(6) DEFAULT NULL,
  `duration_ms` bigint DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 定时任务执行记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_channel` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` tinyint NOT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `status` tinyint NOT NULL DEFAULT '0',
  `user_id` bigint NOT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 消息渠道表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_audio` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `project_id` bigint NOT NULL,
  `character_id` bigint DEFAULT NULL,
  `type` tinyint NOT NULL,
  `name` varchar(128) DEFAULT NULL,
  `text` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `voice` varchar(128) DEFAULT NULL,
  `storyboard_id` bigint DEFAULT NULL,
  `duration` decimal(10,3) DEFAULT NULL,
  `file_url` mediumtext NOT NULL,
  `storyboard_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `volume` decimal(4,2) DEFAULT NULL,
  `start_offset` decimal(10,3) DEFAULT NULL,
  `music_id` bigint DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧音频 DO：角色样音、旁白、对白、配乐、参考音频';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_canvas` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `project_id` bigint NOT NULL,
  `revision` bigint NOT NULL,
  `document` mediumtext,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `rehearsal_uk_canvas` (`tenant_id`,`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧画布表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_character` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `project_id` bigint NOT NULL,
  `name` varchar(128) NOT NULL,
  `aliases` varchar(255) DEFAULT NULL,
  `role_level` varchar(8) DEFAULT NULL,
  `sex` tinyint DEFAULT NULL,
  `age_range` varchar(64) DEFAULT NULL,
  `personality_tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `costume_tier` tinyint DEFAULT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `prompt` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `reference_image_url` mediumtext,
  `voice_description` varchar(512) DEFAULT NULL,
  `sample_text` mediumtext,
  `sample_audio_id` bigint DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧角色';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_character_appearance` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `character_id` bigint NOT NULL,
  `appearance_index` int NOT NULL,
  `change_reason` varchar(255) DEFAULT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `reference_image_url` mediumtext,
  `image_urls` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `image_descriptions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `selected_index` int DEFAULT NULL,
  `previous_image_urls` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `previous_descriptions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `model_id` bigint DEFAULT NULL,
  `task_id` varchar(64) DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  `error_message` mediumtext,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧角色形象版本';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_director` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `project_id` bigint NOT NULL,
  `node_id` varchar(180) NOT NULL,
  `revision` bigint NOT NULL,
  `document` mediumtext,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `rehearsal_uk_director` (`tenant_id`,`project_id`,`node_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧导演台表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_location` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `project_id` bigint NOT NULL,
  `name` varchar(128) NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `crowd` bit(1) DEFAULT NULL,
  `crowd_description` varchar(512) DEFAULT NULL,
  `available_slots` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `descriptions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `image_urls` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `image_descriptions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `selected_index` int DEFAULT NULL,
  `previous_image_urls` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `previous_descriptions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `model_id` bigint DEFAULT NULL,
  `reference_image_url` mediumtext,
  `task_id` varchar(64) DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  `error_message` mediumtext,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧场景';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_motion_reference` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `project_id` bigint NOT NULL,
  `name` varchar(128) NOT NULL,
  `file_url` mediumtext NOT NULL,
  `duration` decimal(10,3) DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧动作参考 DO：短剧项目内上传的动作参考视频素材';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_project` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `name` varchar(128) NOT NULL,
  `description` mediumtext,
  `idea` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `style` int DEFAULT NULL,
  `aesthetic_skill_id` bigint DEFAULT NULL,
  `director_skill_id` bigint DEFAULT NULL,
  `storyboard_skill_ids` mediumtext,
  `status` int NOT NULL,
  `public_status` bit(1) NOT NULL DEFAULT b'0',
  `compose_aspect_ratio` varchar(16) DEFAULT NULL,
  `compose_transition_type` int DEFAULT NULL,
  `compose_transition_duration_seconds` double DEFAULT NULL,
  `compose_status` int DEFAULT NULL,
  `compose_task_id` varchar(64) DEFAULT NULL,
  `compose_progress` int DEFAULT NULL,
  `compose_file_url` mediumtext,
  `compose_duration` double DEFAULT NULL,
  `compose_storyboard_count` int DEFAULT NULL,
  `compose_error_message` mediumtext,
  `compose_finish_time` datetime(6) DEFAULT NULL,
  `compose_videos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧项目表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_script` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `project_id` bigint NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `tone` varchar(255) DEFAULT NULL,
  `outline` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `content` mediumtext,
  `source` tinyint DEFAULT NULL,
  `creation_mode` tinyint DEFAULT NULL,
  `source_material` mediumtext,
  `worldbuilding` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `revision_note` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧剧本';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_storyboard` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `project_id` bigint NOT NULL,
  `script_id` bigint DEFAULT NULL,
  `scene_no` int DEFAULT NULL,
  `title` varchar(256) DEFAULT NULL,
  `source_text` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `scene_text` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `scene_type` int DEFAULT NULL,
  `shot_type` varchar(64) DEFAULT NULL,
  `camera_move` varchar(64) DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `photography_rules` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `acting_notes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `image_prompt` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `video_prompt` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `dialogues` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `characters` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `location_id` bigint DEFAULT NULL,
  `visual_asset_ids` mediumtext,
  `continuity` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `task_id` varchar(128) DEFAULT NULL,
  `video_status` int DEFAULT NULL,
  `video_url` mediumtext,
  `last_frame_url` mediumtext,
  `video_model_id` bigint DEFAULT NULL,
  `video_model` varchar(64) DEFAULT NULL,
  `video_resolution` varchar(32) DEFAULT NULL,
  `error_message` mediumtext,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧分镜表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_video_submission` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `request_id` varchar(64) NOT NULL,
  `project_id` bigint NOT NULL,
  `storyboard_id` bigint NOT NULL,
  `parameters_hash` varchar(64) DEFAULT NULL,
  `model_id` bigint DEFAULT NULL,
  `model` varchar(64) DEFAULT NULL,
  `first_frame_url` mediumtext,
  `task_id` varchar(128) DEFAULT NULL,
  `status` int NOT NULL,
  `video_url` mediumtext,
  `last_frame_url` mediumtext,
  `error_message` mediumtext,
  `previous_video` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧镜头视频提交记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_drama_visual_asset` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `project_id` bigint NOT NULL,
  `storyboard_id` bigint DEFAULT NULL,
  `parent_id` bigint DEFAULT NULL,
  `kind` tinyint NOT NULL,
  `title` varchar(255) NOT NULL,
  `prompt` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `reference_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `image_url` mediumtext,
  `model_id` bigint DEFAULT NULL,
  `model` varchar(64) DEFAULT NULL,
  `source_hash` varchar(64) DEFAULT NULL,
  `task_id` varchar(128) DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  `error_message` mediumtext,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 短剧视觉资产（道具等）';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_hook` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` tinyint NOT NULL DEFAULT '2',
  `description` varchar(512) DEFAULT NULL,
  `class_name` varchar(255) DEFAULT NULL,
  `script_code` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `status` tinyint NOT NULL DEFAULT '0',
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI Hook 表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_image` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `prompt` mediumtext,
  `negative_prompt` mediumtext,
  `input_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `platform` varchar(64) NOT NULL,
  `mode` int DEFAULT NULL,
  `model_id` bigint DEFAULT NULL,
  `model` varchar(64) DEFAULT NULL,
  `provider_id` bigint DEFAULT NULL,
  `width` int DEFAULT NULL,
  `height` int DEFAULT NULL,
  `status` tinyint NOT NULL,
  `progress` int DEFAULT NULL,
  `finish_time` datetime(6) DEFAULT NULL,
  `error_message` mediumtext,
  `pic_url` mediumtext,
  `public_status` bit(1) NOT NULL DEFAULT b'0',
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `midjourney_options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `seedream_options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `task_id` varchar(128) DEFAULT NULL,
  `parent_id` bigint DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 绘图表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_knowledge` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `avatar` varchar(512) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  `public_status` bit(1) NOT NULL DEFAULT b'0',
  `status` tinyint NOT NULL DEFAULT '0',
  `embedding_model_id` bigint NOT NULL,
  `rerank_model_id` bigint DEFAULT NULL,
  `rerank_model` varchar(100) DEFAULT NULL,
  `ocr_model_id` bigint DEFAULT NULL,
  `retrieval_mode` varchar(16) NOT NULL DEFAULT 'VECTOR',
  `search_index_status` tinyint NOT NULL DEFAULT '0',
  `search_config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `parse_config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `dedup_config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 知识库表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_knowledge_chunk` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `knowledge_id` bigint NOT NULL,
  `document_id` bigint NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content_length` int NOT NULL,
  `vector_id` varchar(100) DEFAULT NULL,
  `tokens` int NOT NULL,
  `retrieval_count` int NOT NULL DEFAULT '0',
  `status` tinyint NOT NULL DEFAULT '0',
  `sort` int NOT NULL DEFAULT '0',
  `paragraph_index` int DEFAULT NULL,
  `content_hash` char(64) NOT NULL,
  `source` tinyint NOT NULL DEFAULT '10',
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 知识库分段表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_knowledge_document` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `knowledge_id` bigint NOT NULL,
  `name` varchar(255) NOT NULL,
  `url` mediumtext,
  `content` longtext,
  `content_length` int DEFAULT '0',
  `tokens` int DEFAULT '0',
  `retrieval_count` int NOT NULL DEFAULT '0',
  `process_status` tinyint NOT NULL DEFAULT '0',
  `process_error_message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `process_duration` bigint DEFAULT NULL,
  `process_metadata` longtext,
  `chunk_count` int NOT NULL DEFAULT '0',
  `chunk_strategy` tinyint NOT NULL DEFAULT '1',
  `chunk_max_tokens` int NOT NULL,
  `chunk_overlap_tokens` int DEFAULT NULL,
  `delimiter` varchar(255) DEFAULT NULL,
  `chunk_regex` varchar(255) DEFAULT NULL,
  `chunk_model_id` bigint DEFAULT NULL,
  `file_type` varchar(32) DEFAULT NULL,
  `file_size` bigint DEFAULT NULL,
  `source` tinyint NOT NULL DEFAULT '10',
  `content_hash` char(64) DEFAULT NULL,
  `page_count` int DEFAULT NULL,
  `element_count` int DEFAULT NULL,
  `table_count` int DEFAULT NULL,
  `image_count` int NOT NULL DEFAULT '0',
  `md_content` longtext,
  `replace_document_id` bigint DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 知识库文档表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_knowledge_document_image` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `knowledge_id` bigint NOT NULL,
  `document_id` bigint NOT NULL,
  `sort` int NOT NULL DEFAULT '0',
  `page_no` int DEFAULT NULL,
  `caption` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `figure_no` varchar(64) DEFAULT NULL,
  `figure_title` varchar(512) DEFAULT NULL,
  `section_title` varchar(512) DEFAULT NULL,
  `chunk_id` bigint DEFAULT NULL,
  `ocr_text` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `url` mediumtext NOT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 知识库文档图片表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_mcp` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `transport` varchar(32) NOT NULL,
  `url` varchar(200) DEFAULT NULL,
  `headers` varchar(500) DEFAULT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `status` tinyint NOT NULL DEFAULT '0',
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `request_timeout_ms` bigint NOT NULL DEFAULT '60000',
  `user_id` bigint NOT NULL,
  `public_status` bit(1) NOT NULL DEFAULT b'0',
  `allowed_tools` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `confirm_tools` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `tool_schemas` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI MCP 表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_memory` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `agent_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `last_message_id` bigint NOT NULL DEFAULT '0',
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 长期记忆表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_mind_map` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `prompt` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `generated_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `platform` varchar(64) NOT NULL,
  `model_id` bigint NOT NULL,
  `model` varchar(50) NOT NULL,
  `error_message` mediumtext,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  `request_id` varchar(64) DEFAULT NULL,
  `input_tokens` bigint DEFAULT NULL,
  `output_tokens` bigint DEFAULT NULL,
  `total_tokens` bigint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 思维导图';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_model` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `provider_id` bigint NOT NULL,
  `name` varchar(64) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `icon_url` mediumtext,
  `model` varchar(100) NOT NULL,
  `platform` varchar(32) NOT NULL,
  `type` tinyint NOT NULL,
  `sort` int NOT NULL,
  `status` tinyint NOT NULL,
  `temperature` double DEFAULT NULL,
  `top_p` double DEFAULT NULL,
  `top_k` int DEFAULT NULL,
  `context_tokens` int DEFAULT NULL,
  `max_output_tokens` int DEFAULT NULL,
  `input_modalities` varchar(64) DEFAULT 'text',
  `reasoning_config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 模型表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_model_provider` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `api_key` mediumtext NOT NULL DEFAULT (_latin1''),
  `platform` varchar(32) NOT NULL,
  `url` mediumtext,
  `status` tinyint NOT NULL DEFAULT '0',
  `headers` mediumtext,
  `remark` varchar(512) DEFAULT NULL,
  `avatar` varchar(512) DEFAULT '',
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 模型供应商表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_music` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `generate_mode` int DEFAULT NULL,
  `platform` varchar(64) DEFAULT NULL,
  `model_id` bigint DEFAULT NULL,
  `model` varchar(64) DEFAULT NULL,
  `provider_id` bigint DEFAULT NULL,
  `title` varchar(256) DEFAULT NULL,
  `prompt` mediumtext,
  `lyric` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `tags` mediumtext,
  `make_instrumental` bit(1) DEFAULT NULL,
  `ref_music_id` bigint DEFAULT NULL,
  `extend_seconds` int DEFAULT NULL,
  `cover_url` mediumtext,
  `audio_url` mediumtext,
  `video_url` mediumtext,
  `duration` double DEFAULT NULL,
  `status` tinyint NOT NULL,
  `progress` int DEFAULT NULL,
  `error_message` mediumtext,
  `public_status` bit(1) NOT NULL DEFAULT b'0',
  `play_count` int NOT NULL DEFAULT '0',
  `task_id` varchar(128) DEFAULT NULL,
  `clip_id` varchar(128) DEFAULT NULL,
  `finish_time` datetime(6) DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `rehearsal_uk_music` (`tenant_id`,`provider_id`,`task_id`,`clip_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 音乐表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_ocr` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `model_id` bigint NOT NULL,
  `model_name` varchar(64) NOT NULL DEFAULT '',
  `platform` varchar(32) NOT NULL,
  `model` varchar(255) NOT NULL DEFAULT '',
  `file_name` varchar(255) NOT NULL DEFAULT '',
  `image_url` mediumtext NOT NULL,
  `status` tinyint NOT NULL,
  `original_text` mediumtext,
  `edited_text` mediumtext,
  `error_message` mediumtext,
  `duration` int DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 文字识别';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_ppt` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `title` varchar(255) NOT NULL DEFAULT '',
  `source` tinyint NOT NULL,
  `content` mediumtext,
  `file_url` mediumtext,
  `prompt` mediumtext NOT NULL DEFAULT (_latin1''),
  `mode` tinyint NOT NULL,
  `language` varchar(16) NOT NULL DEFAULT 'zh-CN',
  `page_count` int NOT NULL,
  `chat_model_id` bigint NOT NULL,
  `image_model_id` bigint NOT NULL,
  `slides` mediumtext,
  `cover_url` mediumtext,
  `slide_count` int NOT NULL DEFAULT '0',
  `finish_count` int NOT NULL DEFAULT '0',
  `status` tinyint NOT NULL,
  `attempt` int NOT NULL DEFAULT '0',
  `error_message` mediumtext,
  `finish_time` datetime(6) DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI PPT 表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_request_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `request_id` varchar(64) NOT NULL,
  `user_id` bigint DEFAULT NULL,
  `biz_type` tinyint NOT NULL,
  `biz_id` bigint DEFAULT NULL,
  `agent_id` bigint DEFAULT NULL,
  `session_id` bigint DEFAULT NULL,
  `platform` varchar(32) DEFAULT NULL,
  `model_id` bigint DEFAULT NULL,
  `model` varchar(64) DEFAULT NULL,
  `status` tinyint NOT NULL,
  `error_message` mediumtext,
  `begin_time` datetime(6) DEFAULT NULL,
  `end_time` datetime(6) DEFAULT NULL,
  `duration` bigint DEFAULT NULL,
  `input_tokens` bigint DEFAULT NULL,
  `output_tokens` bigint DEFAULT NULL,
  `total_tokens` bigint DEFAULT NULL,
  `cache_read_input_tokens` bigint DEFAULT NULL,
  `response_metadata` mediumtext,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 请求日志表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_sandbox_config` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `backend_type` tinyint NOT NULL,
  `backend_config` mediumtext,
  `workspace_root` varchar(512) DEFAULT NULL,
  `idle_timeout_seconds` int DEFAULT NULL,
  `reuse_enabled` bit(1) NOT NULL DEFAULT b'0',
  `user_ids` mediumtext,
  `status` tinyint NOT NULL DEFAULT '1',
  `shell_enabled` bit(1) NOT NULL DEFAULT b'1',
  `read_enabled` bit(1) NOT NULL DEFAULT b'1',
  `write_enabled` bit(1) NOT NULL DEFAULT b'1',
  `allowed_shell_commands` mediumtext,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 沙箱配置表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_sandbox_instance` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `sandbox_config_id` bigint NOT NULL,
  `workspace_path` mediumtext,
  `container_id` varchar(128) DEFAULT NULL,
  `status` tinyint NOT NULL,
  `last_active_time` timestamp NOT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 沙箱实例表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_sensitive_word_config` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(512) DEFAULT NULL,
  `words` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `action` tinyint NOT NULL DEFAULT '1',
  `replacement` varchar(64) DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '0',
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 敏感词配置表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_session` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `agent_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `title` varchar(64) NOT NULL DEFAULT '新会话',
  `pinned` bit(1) NOT NULL DEFAULT b'0',
  `pinned_time` datetime(6) DEFAULT NULL,
  `model_id` bigint DEFAULT NULL,
  `web_search` bit(1) NOT NULL DEFAULT b'0',
  `reasoning_level` varchar(128) DEFAULT NULL,
  `parent_session_id` bigint DEFAULT NULL,
  `parent_message_id` bigint DEFAULT NULL,
  `parent_tool_call_id` varchar(128) DEFAULT NULL,
  `notice_status` tinyint DEFAULT NULL,
  `sandbox_config_id` bigint DEFAULT NULL,
  `sandbox_instance_id` bigint DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 会话表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_session_message` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `session_id` bigint NOT NULL,
  `role` varchar(16) NOT NULL,
  `parts` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `status` tinyint NOT NULL DEFAULT '0',
  `model_id` bigint DEFAULT NULL,
  `model` varchar(128) DEFAULT NULL,
  `web_search` bit(1) DEFAULT NULL,
  `reasoning_level` varchar(128) DEFAULT NULL,
  `request_id` varchar(64) DEFAULT NULL,
  `input_tokens` bigint DEFAULT NULL,
  `output_tokens` bigint DEFAULT NULL,
  `total_tokens` bigint DEFAULT NULL,
  `attachment_urls` mediumtext,
  `chunk_ids` mediumtext,
  `web_search_pages` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 会话消息表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_skill` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` mediumtext NOT NULL DEFAULT (_latin1''),
  `version` varchar(32) NOT NULL DEFAULT '1.0.0',
  `status` tinyint NOT NULL DEFAULT '0',
  `user_id` bigint NOT NULL,
  `public_status` bit(1) NOT NULL DEFAULT b'0',
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 技能表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_skill_file` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `skill_id` bigint NOT NULL,
  `parent_id` bigint NOT NULL DEFAULT '0',
  `name` varchar(200) NOT NULL,
  `type` tinyint NOT NULL DEFAULT '1',
  `file_type` varchar(20) DEFAULT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `file_size` int NOT NULL DEFAULT '0',
  `locked` bit(1) NOT NULL DEFAULT b'0',
  `sort` int NOT NULL DEFAULT '0',
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 技能文件表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_speech` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `model_id` bigint NOT NULL,
  `platform` varchar(32) NOT NULL,
  `model` varchar(64) NOT NULL,
  `provider_id` bigint NOT NULL,
  `input_text` mediumtext NOT NULL,
  `voice` varchar(64) NOT NULL,
  `format` varchar(16) NOT NULL,
  `speed` decimal(4,2) DEFAULT NULL,
  `status` tinyint NOT NULL,
  `task_id` varchar(128) DEFAULT NULL,
  `audio_url` mediumtext,
  `audio_size` int DEFAULT NULL,
  `error_message` mediumtext,
  `finish_time` datetime(6) DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 语音表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_tool` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` mediumtext NOT NULL,
  `category` varchar(64) DEFAULT NULL,
  `type` tinyint NOT NULL,
  `input_schema` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `output_schema` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `bean_name` varchar(255) DEFAULT NULL,
  `script_code` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `need_confirm` bit(1) NOT NULL DEFAULT b'0',
  `status` tinyint NOT NULL DEFAULT '0',
  `user_id` bigint NOT NULL,
  `public_status` bit(1) NOT NULL DEFAULT b'0',
  `version` varchar(32) DEFAULT '1.0.0',
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 工具表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_video` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `type` int NOT NULL,
  `mode` varchar(32) DEFAULT NULL,
  `platform` varchar(64) DEFAULT NULL,
  `model_id` bigint DEFAULT NULL,
  `model` varchar(64) DEFAULT NULL,
  `provider_id` bigint DEFAULT NULL,
  `prompt` mediumtext,
  `resolution` varchar(32) DEFAULT NULL,
  `ratio` varchar(32) DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `input_urls` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `status` tinyint NOT NULL,
  `progress` int DEFAULT NULL,
  `task_id` varchar(128) DEFAULT NULL,
  `error_message` mediumtext,
  `finish_time` datetime(6) DEFAULT NULL,
  `video_url` mediumtext,
  `cover_url` mediumtext,
  `public_status` bit(1) NOT NULL DEFAULT b'0',
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 视频表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_workflow` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `code` varchar(64) NOT NULL,
  `graph` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `version` int DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `public_status` bit(1) NOT NULL DEFAULT b'0',
  `remark` varchar(256) DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '0',
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 工作流表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_workflow_node_run` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `run_id` bigint NOT NULL,
  `node_key` varchar(128) NOT NULL,
  `iteration_index` int DEFAULT NULL,
  `status` tinyint NOT NULL,
  `inputs` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `outputs` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `error_message` mediumtext,
  `retry_count` int DEFAULT NULL,
  `start_time` datetime(6) DEFAULT NULL,
  `end_time` datetime(6) DEFAULT NULL,
  `duration` bigint DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 工作流节点运行表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_workflow_run` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `workflow_id` bigint NOT NULL,
  `version` int DEFAULT NULL,
  `graph` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `status` tinyint NOT NULL,
  `user_id` bigint DEFAULT NULL,
  `inputs` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `outputs` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `error_message` mediumtext,
  `start_time` datetime(6) DEFAULT NULL,
  `end_time` datetime(6) DEFAULT NULL,
  `duration` bigint DEFAULT NULL,
  `checkpoint` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 工作流运行表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_workflow_version` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `workflow_id` bigint NOT NULL,
  `version` int NOT NULL,
  `graph` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `remark` varchar(512) DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 工作流版本表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `ai_write` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `type` int DEFAULT NULL,
  `platform` varchar(255) NOT NULL,
  `model_id` bigint NOT NULL,
  `model` varchar(255) NOT NULL,
  `prompt` mediumtext NOT NULL,
  `generated_content` mediumtext,
  `original_content` mediumtext,
  `length` tinyint DEFAULT NULL,
  `format` tinyint DEFAULT NULL,
  `tone` tinyint DEFAULT NULL,
  `language` tinyint DEFAULT NULL,
  `scene_params` varchar(1000) DEFAULT NULL,
  `error_message` varchar(255) DEFAULT NULL,
  `request_id` varchar(64) DEFAULT NULL,
  `input_tokens` bigint DEFAULT NULL,
  `output_tokens` bigint DEFAULT NULL,
  `total_tokens` bigint DEFAULT NULL,
  `creator` varchar(64) DEFAULT '',
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updater` varchar(64) DEFAULT '',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 写作表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
