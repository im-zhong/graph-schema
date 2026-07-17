-- 外文报告要素库建表脚本
-- 目标库：gkx_element
-- 来源：用户上传《外文报告要素库.xlsx》
-- 说明：以要素库中的“英文表名、字段英文名称、数据类型、数据长度”为准创建表。
-- 注意：authors、corporate_author、keywords_en、related_literature、related_scholars 等为 JSON 字段。

CREATE DATABASE IF NOT EXISTS `gkx_element`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE `gkx_element`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================================
-- 1. 外文科技报告信息表: dwd_en_report
-- ============================================================
CREATE TABLE IF NOT EXISTS `dwd_en_report` (
  `report_id` VARCHAR(64) NOT NULL COMMENT '外文报告记录的唯一主键标识。',
  `report_number` VARCHAR(64) NULL COMMENT '报告在来源系统或机构中的编号。',
  `title_en` VARCHAR(512) NULL COMMENT '报告的英文标题名称。',
  `publication_date` INT NULL COMMENT '报告正式发布或公开的时间。',
  `authors` JSON NULL COMMENT '报告作者的姓名或信息列表。',
  `corporate_author` JSON NULL COMMENT '以机构或团体名义署名的作者信息。',
  `source_agency` VARCHAR(64) NULL COMMENT '报告发布或提供的来源机构。',
  `abstract_en` LONGTEXT NULL COMMENT '报告内容的英文摘要信息。',
  `keywords_en` JSON NULL COMMENT '描述报告主题内容的英文关键词。',
  `page_count` INT NULL COMMENT '报告全文的总页数。',
  `document_type` VARCHAR(64) NULL COMMENT '标识报告文档所属的类型。',
  `contract_number` VARCHAR(32) NULL COMMENT '报告相关项目或任务对应的合同编号。',
  `related_literature` JSON NULL COMMENT '与当前报告内容相关的文献信息。',
  `related_scholars` JSON NULL COMMENT '与当前报告主题相关的学者信息。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`report_id`),
  KEY `idx_dwd_en_report_report_number` (`report_number`)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci
  COMMENT='外文科技报告信息表';

SET FOREIGN_KEY_CHECKS = 1;
