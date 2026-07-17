-- 人才要素库建表脚本
-- 目标库：gkx_element
-- 说明：表名和字段名来自上传的《人才要素库.xlsx》。
-- 注意：本脚本只创建表结构和普通索引，不会读取或修改 gkx_local 数据。

CREATE DATABASE IF NOT EXISTS `gkx_element`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE `gkx_element`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE IF NOT EXISTS `dwd_scholar` (
  `scholar_id` VARCHAR(32) NOT NULL COMMENT '学者记录的业务唯一标识。',
  `name_en` VARCHAR(128) NOT NULL COMMENT '学者的英文姓名。',
  `name_zh` VARCHAR(128) NOT NULL COMMENT '学者的中文姓名。',
  `avatar` VARCHAR(256) NOT NULL COMMENT '学者头像图片的访问链接。',
  `scholar_org_name_en` LONGTEXT NULL COMMENT '学者所属机构的英文名称。',
  `scholar_org_name_zh` VARCHAR(1024) NULL COMMENT '学者所属机构的中文名称。',
  `bio` LONGTEXT NULL COMMENT '学者的个人或学术简介信息。',
  `bio_zh` LONGTEXT NULL COMMENT '学者的中文个人或学术简介信息。',
  `work_experience_en` LONGTEXT NULL COMMENT '学者英文工作经历信息。',
  `work_experience_zh` LONGTEXT NULL COMMENT '学者中文工作经历信息。',
  `education_background_en` LONGTEXT NULL COMMENT '学者的英文教育经历信息。',
  `education_background_zh` LONGTEXT NULL COMMENT '学者的中文教育经历信息。',
  `paper_nums` BIGINT NOT NULL COMMENT '学者已发表论文的数量。',
  `citation_nums` BIGINT NOT NULL COMMENT '学者论文被引用的总次数。',
  `h_index` BIGINT NOT NULL COMMENT '衡量学者学术影响力的 H 指数。',
  `status` TINYINT NOT NULL COMMENT '记录状态，0 表示无效，1 表示有效。 值域：0，1',
  `create_time` DATETIME NOT NULL COMMENT '记录创建时间。',
  `update_time` DATETIME NOT NULL COMMENT '记录最后更新时间。',
  PRIMARY KEY (`scholar_id`),
  KEY `idx_dwd_scholar_name_en` (`name_en`),
  KEY `idx_dwd_scholar_name_zh` (`name_zh`),
  KEY `idx_dwd_scholar_scholar_org_name_en` (`scholar_org_name_en`(191)),
  KEY `idx_dwd_scholar_scholar_org_name_zh` (`scholar_org_name_zh`(191)),
  KEY `idx_dwd_scholar_paper_nums` (`paper_nums`),
  KEY `idx_dwd_scholar_citation_nums` (`citation_nums`),
  KEY `idx_dwd_scholar_create_time` (`create_time`),
  KEY `idx_dwd_scholar_update_time` (`update_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='学者';

CREATE TABLE IF NOT EXISTS `dwd_scholar_talent_flag` (
  `scholar_id` VARCHAR(32) NOT NULL COMMENT '关联学者记录的业务唯一标识。 关联：dwd_scholar.scholar_id',
  `academician` VARCHAR(128) NOT NULL COMMENT '标识学者是否为院士，来源于表1字段。 值域：是/否',
  `create_time` DATETIME NOT NULL COMMENT '记录创建时间。',
  `update_time` DATETIME NOT NULL COMMENT '记录最后更新时间。',
  PRIMARY KEY (`scholar_id`),
  KEY `idx_dwd_scholar_talent_flag_academician` (`academician`),
  KEY `idx_dwd_scholar_talent_flag_create_time` (`create_time`),
  KEY `idx_dwd_scholar_talent_flag_update_time` (`update_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='学者人才标识';

CREATE TABLE IF NOT EXISTS `dwd_scholar_research_direction` (
  `scholar_id` VARCHAR(32) NOT NULL COMMENT '关联学者记录的业务唯一标识。 关联：dwd_scholar.scholar_id',
  `fields` LONGTEXT NULL COMMENT '学者研究方向，来源于表1字段。',
  `create_time` DATETIME NOT NULL COMMENT '记录创建时间。',
  `update_time` DATETIME NOT NULL COMMENT '记录最后更新时间。',
  PRIMARY KEY (`scholar_id`),
  KEY `idx_dwd_scholar_research_direction_create_time` (`create_time`),
  KEY `idx_dwd_scholar_research_direction_update_time` (`update_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='学者研究方向';

CREATE TABLE IF NOT EXISTS `dwd_scholar_paper_relation` (
  `paper_id` BIGINT NOT NULL COMMENT '论文记录的唯一标识。 关联：dwd_scholar_papers.id',
  `year` BIGINT NOT NULL COMMENT '论文发表年份。 关联：dwd_en_paper.id',
  `scholar_id` VARCHAR(32) NOT NULL COMMENT '学者记录的业务唯一标识。 关联：dwd_scholar.scholar_id',
  `citations` BIGINT NOT NULL COMMENT '论文被引用次数。',
  `publish_time` DATETIME NULL COMMENT '论文发布时间。',
  `status` TINYINT NOT NULL COMMENT '记录状态，0 表示无效，1 表示有效。 值域：0，1',
  `create_time` DATETIME NOT NULL COMMENT '记录创建时间。',
  `update_time` DATETIME NOT NULL COMMENT '记录最后更新时间。',
  `publication_id` BIGINT NOT NULL COMMENT '期刊或会议记录的唯一标识。 关联：dwd_en_journal.id',
  `related_paper_id` BIGINT NOT NULL COMMENT '关联论文库的唯一标识。',
  PRIMARY KEY (`scholar_id`, `paper_id`),
  KEY `idx_dwd_scholar_paper_relation_citations` (`citations`),
  KEY `idx_dwd_scholar_paper_relation_publish_time` (`publish_time`),
  KEY `idx_dwd_scholar_paper_relation_create_time` (`create_time`),
  KEY `idx_dwd_scholar_paper_relation_update_time` (`update_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='学者论文关系';
-- 注：dwd_scholar_paper_relation 为关系表，Excel 中只标记 scholar_id 为主键；为避免同一学者只能保留一条关系记录，本脚本使用组合主键。

CREATE TABLE IF NOT EXISTS `dwd_scholar_papers` (
  `zh_name` VARCHAR(500) NOT NULL COMMENT '论文的中文标题名称。',
  `en_name` VARCHAR(500) NOT NULL COMMENT '论文的英文标题名称。',
  `authors` LONGTEXT NULL COMMENT '论文作者的姓名或信息列表。',
  `paper_url` VARCHAR(1024) NOT NULL COMMENT '论文原始来源页面的访问链接。',
  `cover_date_start` DATETIME NULL COMMENT '论文正式发表或出版的时间。',
  `create_time` DATETIME NULL COMMENT '记录创建时间。',
  `update_time` DATETIME NULL COMMENT '记录最后更新时间。',
  `status` TINYINT NULL COMMENT '记录状态，0 表示无效，1 表示有效。 值域：0，1',
  `zh_abstract` LONGTEXT NULL COMMENT '论文内容的中文摘要信息。',
  `en_abstract` LONGTEXT NULL COMMENT '论文内容的英文摘要信息。',
  `doi` VARCHAR(512) NOT NULL COMMENT '论文的 DOI 唯一识别号。',
  `publication_en_name` VARCHAR(1024) NOT NULL COMMENT '论文发表所在期刊或会议的英文名称。',
  KEY `idx_dwd_scholar_papers_en_name` (`en_name`(191)),
  KEY `idx_dwd_scholar_papers_cover_date_start` (`cover_date_start`),
  KEY `idx_dwd_scholar_papers_create_time` (`create_time`),
  KEY `idx_dwd_scholar_papers_update_time` (`update_time`),
  KEY `idx_dwd_scholar_papers_doi` (`doi`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='论文信息';
-- 注：Excel 中的 dwd_scholar_papers 未提供 id/paper_id 字段，但其他表引用了 dwd_scholar_papers.id；后续迁移前需要再次确认该字段是否应补充。

CREATE TABLE IF NOT EXISTS `dwd_scholar_coauthor` (
  `scholar_id` VARCHAR(32) NOT NULL COMMENT '当前学者记录的业务唯一标识。 关联：dwd_scholar.scholar_id',
  `co_scholar_id` VARCHAR(32) NOT NULL COMMENT '合作学者记录的业务唯一标识。 关联：dwd_scholar.scholar_id',
  `co_scholar_name_en` VARCHAR(256) NULL COMMENT '合作学者的英文姓名。',
  `co_scholar_name_zh` VARCHAR(128) NULL COMMENT '合作学者的中文姓名。',
  `co_scholar_avatar` VARCHAR(512) NULL COMMENT '合作学者头像图片的访问链接。',
  `co_scholar_org_name_en` TEXT NULL COMMENT '合作学者所属机构的英文名称。',
  `co_scholar_org_name_zh` VARCHAR(1024) NULL COMMENT '合作学者所属机构的中文名称。',
  `co_paper_count` BIGINT NOT NULL COMMENT '与该学者合作发表的论文数量。',
  `status` TINYINT NOT NULL COMMENT '记录状态，0 表示无效，1 表示有效。 值域：0，1',
  `create_time` DATETIME NOT NULL COMMENT '记录创建时间。',
  `update_time` DATETIME NOT NULL COMMENT '记录最后更新时间。',
  PRIMARY KEY (`scholar_id`, `co_scholar_id`),
  KEY `idx_dwd_scholar_coauthor_co_scholar_name_en` (`co_scholar_name_en`(191)),
  KEY `idx_dwd_scholar_coauthor_co_scholar_name_zh` (`co_scholar_name_zh`),
  KEY `idx_dwd_scholar_coauthor_status` (`status`),
  KEY `idx_dwd_scholar_coauthor_update_time` (`update_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='学者合作者关系';
-- 注：dwd_scholar_coauthor 为关系表，Excel 中只标记 scholar_id 为主键；为避免同一学者只能保留一条关系记录，本脚本使用组合主键。

SET FOREIGN_KEY_CHECKS = 1;

-- 建表后检查：
-- SHOW TABLES FROM `gkx_element`;
-- DESC `gkx_element`.`dwd_scholar`;