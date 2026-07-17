-- 国外项目要素库建表脚本
-- 目标库：gkx_element
-- 来源：用户上传的《国外项目要素库.xlsx》
-- 说明：
-- 1. 本脚本按 Excel 中“国外项目信息表”“国外项目-产出信息”创建表。
-- 2. Excel 中“产出的期刊文章标题/作者/期刊/年份...”等属于 JSON 字段内部属性，
--    建表时只创建父级 JSON 字段，不把每个 JSON 子属性拆成独立列。

CREATE DATABASE IF NOT EXISTS `gkx_element`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE `gkx_element`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- =========================================================
-- 1. 国外项目信息表：dwd_en_project
-- =========================================================
CREATE TABLE IF NOT EXISTS `dwd_en_project` (
  `id` VARCHAR(64) NOT NULL COMMENT '项目记录的唯一主键标识。',
  `project_number` VARCHAR(32) NULL COMMENT '项目在管理系统中的编号。',
  `title` VARCHAR(512) NULL COMMENT '项目的名称或标题。',
  `project_source` VARCHAR(64) NULL COMMENT '项目所属的资助来源或立项来源。',
  `funded_institution` VARCHAR(128) NULL COMMENT '获得项目资助的机构名称。',
  `project_level` ENUM('国家级','州级','市级','县级','其他') NULL COMMENT '项目所属的级别或层次。',
  `funded_amount` DECIMAL(18,2) NULL COMMENT '项目获得的资助经费金额，单位为美元。',
  `discipline` VARCHAR(256) NULL COMMENT '项目所属的学科领域。',
  `discipline_code` VARCHAR(256) NULL COMMENT '项目所属学科的分类代码。',
  `fund_category` VARCHAR(64) NULL COMMENT '项目对应的基金或资助类别。',
  `funded_region` VARCHAR(32) NULL COMMENT '项目受资助机构所在的地区信息。',
  `participating_institution` JSON NULL COMMENT '参与项目研究或实施的机构信息。',
  `approval_year` INT NULL COMMENT '项目获批立项的年份。',
  `approval_time` DATE NULL COMMENT '项目正式获批立项的时间。',
  `research_period` VARCHAR(64) NULL COMMENT '项目计划开展研究的时间期限。',
  `project_host` VARCHAR(64) NULL COMMENT '项目的主要负责人或主持人。',
  `participants` JSON NULL COMMENT '参与项目研究或实施的人员信息。',
  `keywords` JSON NULL COMMENT '描述项目研究主题的关键词。',
  `abstract` LONGTEXT NULL COMMENT '项目申请书或标书中的摘要内容。',
  `final_report_abstract` LONGTEXT NULL COMMENT '项目结题报告中的摘要内容。',
  `project_page_url` TEXT NULL COMMENT '项目详情页面的访问链接。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  KEY `idx_dwd_en_project_project_number` (`project_number`),
  KEY `idx_dwd_en_project_discipline_code` (`discipline_code`),
  KEY `idx_dwd_en_project_approval_year` (`approval_year`)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci
  COMMENT='国外项目信息表';

-- =========================================================
-- 2. 国外项目-产出信息：dwd_en_project_output
-- =========================================================
CREATE TABLE IF NOT EXISTS `dwd_en_project_output` (
  `id` VARCHAR(64) NOT NULL COMMENT '项目记录的唯一主键标识，对应 dwd_en_project.id。',
  `total_output_count` INT NULL COMMENT '项目产生的成果总数量。',
  `journal_article_count` INT NULL COMMENT '项目产出的期刊论文数量。',
  `conference_paper_count` INT NULL COMMENT '项目产出的会议论文数量。',
  `thesis_count` INT NULL COMMENT '项目产出的学位论文数量。',
  `patent_count` INT NULL COMMENT '项目产出的专利数量。',
  `clinical_trial_count` INT NULL COMMENT '项目产出的临床试验数量。',
  `book_count` INT NULL COMMENT '项目产出的图书或专著数量。',
  `award_count` INT NULL COMMENT '项目获得的奖项数量。',
  `report_count` INT NULL COMMENT '项目产出的报告数量。',
  `other_output_count` INT NULL COMMENT '项目产生的其他成果数量。',
  `output_journal_articles` JSON NULL COMMENT '项目产出的期刊文章内容，内部可包含标题、作者、期刊、年份、期数、关键词、摘要、来源URL等。',
  `output_patents` JSON NULL COMMENT '项目产出的专利信息，内部可包含标题、发明人、专利号、摘要、关键词等。',
  `output_conference_papers` JSON NULL COMMENT '项目产出的会议论文信息，内部可包含标题、作者、年份、会议名称等。',
  `output_theses` JSON NULL COMMENT '项目产出的学位论文信息，内部可包含标题、作者、关键词等。',
  `output_clinical_trials` JSON NULL COMMENT '项目产出的临床试验信息，内部可包含标题、作者、关键词等。',
  `output_books` JSON NULL COMMENT '项目产出的图书专著信息，内部可包含标题、作者、关键词等。',
  `output_awards` JSON NULL COMMENT '项目产出的奖项信息，内部可包含标题、作者、关键词等。',
  `output_reports` JSON NULL COMMENT '项目产出的报告信息，内部可包含标题、作者、关键词、摘要等。',
  `other_outputs` JSON NULL COMMENT '项目其他产出信息，内部可包含标题、作者、关键词等。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  KEY `idx_dwd_en_project_output_project_id` (`id`),
  CONSTRAINT `fk_dwd_en_project_output_project`
    FOREIGN KEY (`id`) REFERENCES `dwd_en_project` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci
  COMMENT='国外项目-产出信息';

SET FOREIGN_KEY_CHECKS = 1;
