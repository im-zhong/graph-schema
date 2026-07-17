-- 中文论文要素库建表 SQL
-- 目标数据库：gkx_element
-- 说明：本 SQL 只在 gkx_element 中创建表结构，不会读取、修改或删除 gkx_local 中的数据。
-- 注意：本 Excel 中只有中文表名和字段中文名称，未给出英文表名/英文字段名；
--      下列英文表名和字段名是按照中文含义及已有 gkx 命名习惯推断生成的。

CREATE DATABASE IF NOT EXISTS `gkx_element`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE `gkx_element`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE IF NOT EXISTS `dwd_zh_paper` (
  `id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `paper_identifier` VARCHAR(512) NULL COMMENT '论文的唯一标识编码。',
  `title_en` VARCHAR(1024) NULL COMMENT '文献的英文标题名称。',
  `title_zh` VARCHAR(1024) NULL COMMENT '文献的中文标题名称。',
  `journal_id` BIGINT NOT NULL COMMENT '关联出版物的id，用于获取期刊详情信息。',
  `document_type` VARCHAR(255) NULL COMMENT '文献所属出版物的章节名称，栏目等。',
  `publication_type` VARCHAR(255) NULL COMMENT '出版物类别，例如期刊，会议等。',
  `journal_zh_name` VARCHAR(1024) NULL COMMENT '期刊的中文名称。',
  `issn` VARCHAR(16) NULL COMMENT '期刊的国际标准连续出版物编号。',
  `volume` VARCHAR(128) NULL COMMENT '文献发表所在期刊的卷号。',
  `issue` VARCHAR(128) NULL COMMENT '文献发表所在期刊的期号。',
  `start_page` VARCHAR(255) NULL COMMENT '论文在期刊中的起始页码。',
  `end_page` VARCHAR(255) NULL COMMENT '论文在期刊中的结束页码。',
  `publication_year` VARCHAR(255) NULL COMMENT '文献正式发表的年份。',
  `publication_date` VARCHAR(255) NULL COMMENT '文献正式发表的日期。',
  `language` TINYINT NULL COMMENT '期刊出版使用的语言类型。英文=0，中文=1，中英文=2。',
  `abstract_available` VARCHAR(1) NULL COMMENT '摘要是否可用。否=0，是=1。',
  `is_oa` TINYINT NULL COMMENT '是否开放获取。否=0，是=1，未知=2。',
  `source_url` TEXT NULL COMMENT '文献数据的原始来源地址。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  KEY `idx_dwd_zh_paper_identifier` (`paper_identifier`),
  KEY `idx_dwd_zh_paper_title_en` (`title_en`(255)),
  KEY `idx_dwd_zh_paper_title_zh` (`title_zh`(255)),
  KEY `idx_dwd_zh_paper_journal_id` (`journal_id`),
  KEY `idx_dwd_zh_paper_journal_zh_name` (`journal_zh_name`(255))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='中文论文详情信息';

CREATE TABLE IF NOT EXISTS `dwd_zh_paper_title` (
  `logic_id` VARCHAR(128) NOT NULL COMMENT '标题信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `title_seq` INT NOT NULL COMMENT '同一文献多个标题的顺序号。',
  `title_en` VARCHAR(1024) NULL COMMENT '文献的英文标题名称。',
  `title_zh` VARCHAR(1024) NULL COMMENT '文献的中文标题名称。',
  `language_code` VARCHAR(12) NULL COMMENT '标题的语言代码。',
  `language` VARCHAR(255) NULL COMMENT '标题的语言类型。',
  `is_original_title` VARCHAR(1) NULL COMMENT '是否为原始标题。否=0，是=1，未知=2。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`logic_id`),
  KEY `idx_dwd_zh_paper_title_paper_id` (`paper_id`),
  KEY `idx_dwd_zh_paper_title_seq` (`title_seq`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='中文论文标题信息';

CREATE TABLE IF NOT EXISTS `dwd_zh_paper_abstract` (
  `logic_id` VARCHAR(128) NOT NULL COMMENT '摘要信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `abstract_seq` INT NOT NULL COMMENT '同一文献多个摘要的顺序号。',
  `language` VARCHAR(255) NULL COMMENT '文献或期刊出版使用的语言类型。',
  `is_original_abstract` VARCHAR(1) NOT NULL COMMENT '是否为原始摘要。否=0，是=1，未知=2。',
  `abstract_en` LONGTEXT NULL COMMENT '文献内容的英文摘要信息。',
  `abstract_zh` LONGTEXT NULL COMMENT '文献内容的中文摘要信息。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`logic_id`),
  KEY `idx_dwd_zh_paper_abstract_paper_id` (`paper_id`),
  KEY `idx_dwd_zh_paper_abstract_seq` (`abstract_seq`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='中文论文摘要信息';

CREATE TABLE IF NOT EXISTS `dwd_zh_paper_author` (
  `logic_id` VARCHAR(128) NOT NULL COMMENT '作者详情信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `author_order` INT NOT NULL COMMENT '作者在文献中的顺序。',
  `author_id` VARCHAR(32) NOT NULL COMMENT '文献作者的唯一主键 id。',
  `author_en_name` VARCHAR(255) NOT NULL COMMENT '文献作者的英文名称。',
  `author_zh_name` VARCHAR(255) NULL COMMENT '文献作者中文名。',
  `author_email` JSON NULL COMMENT '文献作者email。',
  `is_corresponding_author` TINYINT NULL COMMENT '是否为通讯作者。否=0，是=1，未知=NULL。',
  `affiliation_name` TEXT NULL COMMENT '作者所属机构或单位的名称。',
  `author_address` JSON NULL COMMENT '文献作者地址。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`logic_id`),
  KEY `idx_dwd_zh_paper_author_paper_id` (`paper_id`),
  KEY `idx_dwd_zh_paper_author_order` (`author_order`),
  KEY `idx_dwd_zh_paper_author_id` (`author_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='中文文献作者详情信息';

CREATE TABLE IF NOT EXISTS `dwd_zh_journal` (
  `logic_id` VARCHAR(128) NOT NULL COMMENT '期刊详情信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `journal_id` BIGINT NOT NULL COMMENT '期刊记录的唯一标识。',
  `publication_type` VARCHAR(255) NULL COMMENT '出版物类别，例如期刊，会议等。',
  `country` VARCHAR(255) NULL COMMENT '期刊所属或出版所在的国家。',
  `journal_zh_name` VARCHAR(1024) NULL COMMENT '期刊的中文名称。',
  `abbreviation` VARCHAR(255) NULL COMMENT '期刊名称的简称或缩写。',
  `journal_en_name` VARCHAR(1024) NULL COMMENT '期刊的英文名称。',
  `cn` VARCHAR(16) NULL COMMENT '期刊的国内统一刊号。',
  `issn` VARCHAR(16) NULL COMMENT '期刊的国际标准连续出版物编号。',
  `eissn` VARCHAR(16) NULL COMMENT '期刊电子版的国际标准连续出版物编号。',
  `founded_year` INT NULL COMMENT '期刊首次创办或发行的时间。',
  `journal_url` TEXT NULL COMMENT '期刊官方网站地址。',
  `journal_description` TEXT NULL COMMENT '期刊的中文简介或说明。',
  `format_size` TINYTEXT NULL COMMENT '期刊的版面开本规格。',
  `postal_code` VARCHAR(32) NULL COMMENT '期刊邮政发行使用的代号。',
  `editor_in_chief` VARCHAR(128) NULL COMMENT '期刊当前或记录中的主编信息。',
  `sponsor` VARCHAR(1024) NULL COMMENT '负责主办该期刊的单位名称。',
  `publication_place` VARCHAR(64) NULL COMMENT '期刊出版发行的地点。',
  `awards` TEXT NULL COMMENT '期刊获得的奖项或荣誉信息。',
  `citation_count` INT NULL COMMENT '期刊或文献的累计被引用次数。',
  `annual_article_count` INT NULL COMMENT '期刊每年发表文章的数量。',
  `is_review_journal` TINYINT NULL COMMENT '是否为综述性期刊。否=0，是=1，未知=2。',
  `impact_index` DOUBLE NULL COMMENT '期刊的影响因子指标。',
  `quartile` TINYINT NULL COMMENT '期刊在相关评价体系中的分区信息。1为一区，2为二区，3为三区，4为四区，9表示未知。',
  `classification_code` TEXT NULL COMMENT '文献或期刊对应的学科分类编号。',
  `is_warning` TINYINT NULL COMMENT '标识期刊是否处于预警状态。否=0，是=1，未知=NULL。',
  `is_sci` TINYINT NULL COMMENT '标识期刊是否被 SCI 收录。否=0，是=1，未知=NULL。',
  `publication_cycle` VARCHAR(64) NULL COMMENT '期刊的出版频率或发行周期。',
  `published_paper_count` INT NULL COMMENT '期刊已发表论文的数量。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`logic_id`),
  KEY `idx_dwd_zh_journal_paper_id` (`paper_id`),
  KEY `idx_dwd_zh_journal_journal_id` (`journal_id`),
  KEY `idx_dwd_zh_journal_zh_name` (`journal_zh_name`(255)),
  KEY `idx_dwd_zh_journal_abbreviation` (`abbreviation`),
  KEY `idx_dwd_zh_journal_en_name` (`journal_en_name`(255))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='中文期刊详情信息';

CREATE TABLE IF NOT EXISTS `dwd_zh_paper_reference` (
  `logic_id` VARCHAR(128) NOT NULL COMMENT '参考文献信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `journal_id` BIGINT NOT NULL COMMENT '关联出版物的id，用于获取期刊详情信息。',
  `reference_identifier` VARCHAR(512) NOT NULL COMMENT '参考文献唯一识别号。',
  `reference_zh_title` VARCHAR(1024) NULL COMMENT '参考文献的中文标题名称。',
  `reference_journal_zh_name` VARCHAR(1024) NULL COMMENT '参考文献出版物的中文名称。',
  `reference_publication_year` YEAR NULL COMMENT '参考文献正式发表的年份。',
  `reference_volume` VARCHAR(128) NULL COMMENT '参考文献发表所在期刊的卷号。',
  `reference_issue` VARCHAR(128) NULL COMMENT '参考文献发表所在期刊的期号。',
  `reference_start_page` VARCHAR(255) NULL COMMENT '参考文献在期刊中的起始页码。',
  `reference_end_page` VARCHAR(255) NULL COMMENT '参考文献在期刊中的结束页码。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`logic_id`),
  KEY `idx_dwd_zh_paper_reference_paper_id` (`paper_id`),
  KEY `idx_dwd_zh_paper_reference_journal_id` (`journal_id`),
  KEY `idx_dwd_zh_paper_reference_identifier` (`reference_identifier`),
  KEY `idx_dwd_zh_paper_reference_journal_zh_name` (`reference_journal_zh_name`(255)),
  KEY `idx_dwd_zh_paper_reference_year` (`reference_publication_year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='中文论文参考文献信息';

CREATE TABLE IF NOT EXISTS `dwd_zh_paper_citation` (
  `logic_id` VARCHAR(128) NOT NULL COMMENT '引用文献信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `journal_id` BIGINT NOT NULL COMMENT '关联出版物的id，用于获取期刊详情信息。',
  `citation_identifier` VARCHAR(512) NOT NULL COMMENT '引用文献唯一识别号。',
  `citation_zh_title` VARCHAR(1024) NULL COMMENT '引用文献的中文标题名称。',
  `citation_journal_zh_name` VARCHAR(1024) NULL COMMENT '引用文献出版物的中文名称。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`logic_id`),
  KEY `idx_dwd_zh_paper_citation_paper_id` (`paper_id`),
  KEY `idx_dwd_zh_paper_citation_journal_id` (`journal_id`),
  KEY `idx_dwd_zh_paper_citation_identifier` (`citation_identifier`),
  KEY `idx_dwd_zh_paper_citation_journal_zh_name` (`citation_journal_zh_name`(255))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='中文论文引用文献信息';

CREATE TABLE IF NOT EXISTS `dwd_zh_paper_category` (
  `logic_id` VARCHAR(128) NOT NULL COMMENT '分类信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `subject_category` VARCHAR(20) NULL COMMENT '期刊所属的大类学科领域。',
  `sub_subject_category` VARCHAR(20) NULL COMMENT '期刊所属的细分学科领域。',
  `paper_keywords` LONGTEXT NULL COMMENT '描述论文主题内容的关键词。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`logic_id`),
  KEY `idx_dwd_zh_paper_category_paper_id` (`paper_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='中文论文分类信息';

CREATE TABLE IF NOT EXISTS `dwd_zh_paper_related` (
  `logic_id` VARCHAR(128) NOT NULL COMMENT '关联文献信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `related_papers` JSON NULL COMMENT '与当前文献内容或主题相关的文献信息。',
  `related_paper_identifier` VARCHAR(512) NOT NULL COMMENT '相关文献文献唯一识别号。',
  `related_paper_zh_title` VARCHAR(1024) NULL COMMENT '相关文献标题名称。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`logic_id`),
  KEY `idx_dwd_zh_paper_related_paper_id` (`paper_id`),
  KEY `idx_dwd_zh_paper_related_identifier` (`related_paper_identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='中文论文关联文献信息';

SET FOREIGN_KEY_CHECKS = 1;
