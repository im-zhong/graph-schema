-- 中文报告要素库建表脚本
-- 目标库：gkx_element
-- 来源：用户上传的《中文报告要素库.xlsx》
-- 说明：以 Excel 中的“英文表名、字段英文名称、数据类型、数据长度”为准创建表。
-- 注意：authors、organization、keywords_cn、related_literature 等为 JSON 字段，表示字段内部结构，不再拆分成多列。

CREATE DATABASE IF NOT EXISTS `gkx_element`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE `gkx_element`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================================
-- 中文科技报告信息表：dwd_zh_report
-- ============================================================
CREATE TABLE IF NOT EXISTS `dwd_zh_report` (
  `report_id` VARCHAR(64) NOT NULL COMMENT '中文报告记录的唯一主键标识。',
  `report_category` VARCHAR(64) NULL COMMENT '标识报告所属的类别。',
  `title_cn` VARCHAR(512) NULL COMMENT '报告的中文标题名称。',
  `authors` JSON NULL COMMENT '报告作者的姓名或信息列表。',
  `organization` JSON NULL COMMENT '作者所属单位或报告完成单位名称。',
  `abstract_cn` LONGTEXT NULL COMMENT '报告内容的中文摘要信息。',
  `keywords_cn` JSON NULL COMMENT '描述报告主题内容的中文关键词。',
  `report_type` VARCHAR(32) NULL COMMENT '标识报告的具体类型。值域：最终报告、进展报告、专题报告、年度报告、中期报告、立项报告、奖励报告、验收报告、其他。',
  `page_count` INT NULL COMMENT '报告全文的总页数。',
  `preparation_time` DATE NULL COMMENT '报告编制完成或形成的时间。',
  `approval_year` INT NULL COMMENT '报告相关项目获批立项的年份。',
  `related_literature` JSON NULL COMMENT '与当前报告内容相关的文献信息。',
  `related_scholars` JSON NULL COMMENT '与当前报告主题相关的学者信息。',
  `related_institutions` JSON NULL COMMENT '与当前报告主题相关的机构信息。',
  `related_projects` JSON NULL COMMENT '与当前报告内容相关的项目信息。',
  `source_org` JSON NULL COMMENT '报告数据或内容的来源机构。',
  `visibility_scope` VARCHAR(16) NULL COMMENT '报告可被访问或查看的范围。值域：公开、延期公开(x)年、未知。',
  `project_annual_number` INT NULL COMMENT '项目按年度管理的编号标识。',
  `contact_phone` VARCHAR(64) NULL COMMENT '报告相关联系人或单位的联系电话。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`report_id`),
  KEY `idx_dwd_zh_report_title_cn` (`title_cn`(191)),
  KEY `idx_dwd_zh_report_category` (`report_category`),
  KEY `idx_dwd_zh_report_type` (`report_type`),
  KEY `idx_dwd_zh_report_approval_year` (`approval_year`),
  KEY `idx_dwd_zh_report_preparation_time` (`preparation_time`),
  KEY `idx_dwd_zh_report_updated_time` (`updated_time`)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci
  COMMENT='中文科技报告信息表';

SET FOREIGN_KEY_CHECKS = 1;

-- 建表后可执行以下语句检查：
-- USE gkx_element;
-- SHOW TABLES LIKE 'dwd_zh_report';
-- DESC dwd_zh_report;
