-- 国内项目要素库建表脚本
-- 目标库：gkx_element
-- 来源：用户上传的《国内项目要素库.xlsx》
-- 说明：以要素库中的“英文表名、字段英文名称、数据类型、数据长度”为准创建空表。
-- 注意：dwd_zh_project_output 中重复出现的 output_journal_articles/output_patents 等是 JSON 字段的内部解析项，
--      建表时只创建一个顶层 JSON 字段，不要把每个 JSON 子项都建成重复列。

CREATE DATABASE IF NOT EXISTS `gkx_element`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE `gkx_element`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================================
-- 1. 国内项目信息表：dwd_zh_project
-- ============================================================
CREATE TABLE IF NOT EXISTS `dwd_zh_project` (
  `id` VARCHAR(64) NOT NULL COMMENT '项目记录的唯一主键标识。',
  `project_number` VARCHAR(64) NULL COMMENT '项目在管理系统中的编号。',
  `title` VARCHAR(512) NULL COMMENT '项目的名称或标题。',
  `project_source` VARCHAR(64) NULL COMMENT '项目所属的资助来源或立项来源。',
  `funded_institution` VARCHAR(128) NULL COMMENT '获得项目资助的机构名称。',
  `project_level` ENUM('国家级','省级','市级','县级','其他') NULL COMMENT '项目所属的级别或层次。',
  `funded_amount` DECIMAL(18,2) NULL COMMENT '项目获得的资助经费金额，单位为万元。',
  `discipline` VARCHAR(256) NULL COMMENT '项目所属的学科领域。',
  `discipline_code` VARCHAR(256) NULL COMMENT '项目所属学科的分类代码。',
  `fund_category` VARCHAR(64) NULL COMMENT '项目对应的基金或资助类别。',
  `funded_province` VARCHAR(32) NULL COMMENT '项目受资助机构所在的省份。',
  `participating_institution` JSON NULL COMMENT '参与项目研究或实施的机构信息。',
  `approval_year` INT NULL COMMENT '项目获批立项的年份。',
  `approval_time` DATE NULL COMMENT '项目正式获批立项的时间。',
  `research_period` VARCHAR(64) NULL COMMENT '项目计划开展研究的时间期限。',
  `project_host` VARCHAR(16) NULL COMMENT '项目的主要负责人或主持人。',
  `participants` JSON NULL COMMENT '参与项目研究或实施的人员信息。',
  `keywords` JSON NULL COMMENT '描述项目研究主题的关键词。',
  `abstract` LONGTEXT NULL COMMENT '项目申请书或标书中的摘要内容。',
  `final_report_abstract` LONGTEXT NULL COMMENT '项目结题报告中的摘要内容。',
  `project_page_url` TEXT NULL COMMENT '项目详情页面的访问链接。',
  `updated_time` DATETIME NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  KEY `idx_dwd_zh_project_project_number` (`project_number`),
  KEY `idx_dwd_zh_project_discipline_code` (`discipline_code`),
  KEY `idx_dwd_zh_project_approval_year` (`approval_year`)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci
  COMMENT='国内项目信息表';

-- ============================================================
-- 2. 国内项目-产出信息：dwd_zh_project_output
-- ============================================================
CREATE TABLE IF NOT EXISTS `dwd_zh_project_output` (
  `id` VARCHAR(64) NOT NULL COMMENT '项目记录的唯一主键标识，对应 dwd_zh_project.id。',
  `total_outputs` INT NULL COMMENT '项目产生的成果总数量。',
  `journal_articles_count` INT NULL COMMENT '项目产出的期刊论文数量。',
  `conference_papers_count` INT NULL COMMENT '项目产出的会议论文数量。',
  `degree_papers_count` INT NULL COMMENT '项目产出的学位论文数量。',
  `patents_count` INT NULL COMMENT '项目产出的专利数量。',
  `books_count` INT NULL COMMENT '项目产出的图书或专著数量。',
  `awards_count` INT NULL COMMENT '项目获得的奖项数量。',
  `reports_count` INT NULL COMMENT '项目产出的报告数量。',
  `other_outputs_count` INT NULL COMMENT '项目产生的其他成果数量。',
  `output_journal_articles` JSON NULL COMMENT '项目产出的期刊文章 JSON 数组，包含 title/authors/journal/year/issue/keywords/abstract/source_url/doi/indexed_by/volume/pages/publish_date/oa_flag。',
  `output_patents` JSON NULL COMMENT '项目产出的专利 JSON 数组，包含 patent_title/patent_inventor/patent_number/abstract/keywords/patent_authority/grant_date/grant_region。',
  `output_conference_papers` JSON NULL COMMENT '项目产出的会议论文 JSON 数组，包含 title/authors/year/name/doi/publish_date/abstract/keywords/oa_flag。',
  `output_degree_papers` JSON NULL COMMENT '项目产出的学位论文 JSON 数组，包含 title/authors/keywords。',
  `output_books` JSON NULL COMMENT '项目产出的图书专著 JSON 数组，包含 title/authors/keywords/publisher/publish_date/language/country/page_range。',
  `output_awards` JSON NULL COMMENT '项目产出的奖项 JSON 数组，包含 title/authors/keywords/awarding_body/award_date/award_type/award_level。',
  `output_reports` JSON NULL COMMENT '项目产出的报告 JSON 数组，包含 title/authors/keywords/abstract。',
  `output_other` JSON NULL COMMENT '项目其他产出 JSON 数组，包含 title/authors/keywords。',
  `updated_time` DATETIME NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci
  COMMENT='国内项目-产出信息';

-- ============================================================
-- 3. 项目-论文关联表：dwd_rel_project_paper
-- ============================================================
CREATE TABLE IF NOT EXISTS `dwd_rel_project_paper` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '关联表主键ID。',
  `project_source` VARCHAR(32) NOT NULL DEFAULT 'zh_project' COMMENT '项目所属来源库，用于区分国内项目与国外项目，值域：zh_project/en_project。',
  `project_id` VARCHAR(64) NOT NULL COMMENT '项目记录ID，对应 dwd_zh_project.id。',
  `paper_source` VARCHAR(32) NULL COMMENT '论文所属来源库，用于区分中文论文与外文论文，值域：zh_paper/en_paper。',
  `paper_id` VARCHAR(64) NULL COMMENT '论文记录ID，对应 dwd_zh_paper.id 或 dwd_en_paper.id。',
  `doi` VARCHAR(512) NULL COMMENT '论文的唯一标识编码。',
  PRIMARY KEY (`id`),
  KEY `idx_rel_project_paper_project_source` (`project_source`),
  KEY `idx_rel_project_paper_project_id` (`project_id`),
  KEY `idx_rel_project_paper_paper_source` (`paper_source`),
  KEY `idx_rel_project_paper_paper_id` (`paper_id`),
  KEY `idx_rel_project_paper_doi` (`doi`)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci
  COMMENT='项目-论文关联表';

-- ============================================================
-- 4. 项目-专利关联表：dwd_rel_project_patent
-- ============================================================
CREATE TABLE IF NOT EXISTS `dwd_rel_project_patent` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '关联表主键ID。',
  `project_source` VARCHAR(32) NOT NULL DEFAULT 'zh_project' COMMENT '项目所属来源库，用于区分国内项目与国外项目，值域：zh_project/en_project。',
  `project_id` VARCHAR(64) NOT NULL COMMENT '项目记录ID，对应 dwd_zh_project.id。',
  `patent_id` VARCHAR(20) NULL COMMENT '专利记录ID，对应 dwd_patent.id。',
  `publication_number` VARCHAR(64) NULL COMMENT '专利公开或公告时使用的文献编号。',
  PRIMARY KEY (`id`),
  KEY `idx_rel_project_patent_project_source` (`project_source`),
  KEY `idx_rel_project_patent_project_id` (`project_id`),
  KEY `idx_rel_project_patent_patent_id` (`patent_id`),
  KEY `idx_rel_project_patent_publication_number` (`publication_number`)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci
  COMMENT='项目-专利关联表';

SET FOREIGN_KEY_CHECKS = 1;

-- 建表后检查：
SHOW TABLES;
