-- 外文论文要素库建表 SQL
-- 目标库：gkx_element
-- 说明：根据《外文论文要素库.xlsx》生成。
-- 注意：Excel 中未提供明确英文表名/英文字段名，本 SQL 按现有 gkx 命名习惯推断。
-- 执行前请确认当前连接为 MySQL 8.x。

CREATE DATABASE IF NOT EXISTS `gkx_element`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE `gkx_element`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 1. 英文论文详情信息
CREATE TABLE IF NOT EXISTS `dwd_en_paper` (
  `id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `paper_unique_id` VARCHAR(512) NOT NULL COMMENT '论文的唯一标识编码，样例为 DOI。',
  `title_en` VARCHAR(1024) NULL COMMENT '文献的英文标题名称。',
  `title_cn` VARCHAR(1024) NULL COMMENT '文献的中文标题名称。',
  `journal_id` BIGINT NOT NULL COMMENT '关联出版物的 id，用于获取期刊详情信息。',
  `document_type` VARCHAR(255) NULL COMMENT '文献所属出版物的章节名称、栏目等。',
  `publication_type` VARCHAR(255) NULL COMMENT '标识出版载体的类型，如期刊、会议或预印本等。',
  `journal_name_en` VARCHAR(1024) NULL COMMENT '期刊、顶会或预印本平台的英文名称。',
  `issn` VARCHAR(16) NULL COMMENT '期刊的国际标准连续出版物编号，纸印出版 ISSN。',
  `eissn` VARCHAR(16) NULL COMMENT '期刊的国际标准连续出版物编号，在网发行 ISSN。',
  `volume` VARCHAR(128) NULL COMMENT '文献发表所在期刊的卷号。',
  `issue` VARCHAR(128) NULL COMMENT '文献发表所在期刊的期号。',
  `start_page` VARCHAR(255) NULL COMMENT '论文在期刊中的起始页码。',
  `end_page` VARCHAR(255) NULL COMMENT '论文在期刊中的结束页码。',
  `publication_year` YEAR NULL COMMENT '文献正式发表的年份。',
  `publication_time` VARCHAR(255) NULL COMMENT '文献正式发表的时间。',
  `language` VARCHAR(255) NULL COMMENT '文献或期刊出版使用的语言类型。',
  `has_abstract` VARCHAR(1) NULL COMMENT '摘要是否可用，否=0，是=1。',
  `is_oa` TINYINT NULL COMMENT '是否开放获取，否=0，是=1，未知=2。',
  `paper_url` TEXT NULL COMMENT '文献在官网或来源平台中的访问链接。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  INDEX `idx_dwd_en_paper_unique_id` (`paper_unique_id`(191)),
  INDEX `idx_dwd_en_paper_journal_id` (`journal_id`),
  INDEX `idx_dwd_en_paper_document_type` (`document_type`),
  INDEX `idx_dwd_en_paper_journal_name_en` (`journal_name_en`(191)),
  INDEX `idx_dwd_en_paper_issn` (`issn`),
  INDEX `idx_dwd_en_paper_eissn` (`eissn`),
  INDEX `idx_dwd_en_paper_publication_year` (`publication_year`),
  INDEX `idx_dwd_en_paper_publication_time` (`publication_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='英文论文详情信息';

-- 2. 英文论文标题信息
CREATE TABLE IF NOT EXISTS `dwd_en_paper_title` (
  `id` VARCHAR(128) NOT NULL COMMENT '标题信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `title_order` INT NOT NULL COMMENT '同一文献多个标题的顺序号。',
  `title_en` VARCHAR(1024) NULL COMMENT '文献的英文标题名称。',
  `title_cn` VARCHAR(1024) NULL COMMENT '文献的中文标题名称。',
  `language_code` VARCHAR(12) NULL COMMENT '标题的语言代码。',
  `language` VARCHAR(255) NULL COMMENT '标题的语言类型。',
  `is_original_title` VARCHAR(1) NULL COMMENT '是否为原始标题，否=0，是=1，未知=2。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  INDEX `idx_dwd_en_paper_title_paper_id` (`paper_id`),
  INDEX `idx_dwd_en_paper_title_order` (`title_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='英文论文标题信息';

-- 3. 英文论文摘要信息
CREATE TABLE IF NOT EXISTS `dwd_en_paper_abstract` (
  `id` VARCHAR(128) NOT NULL COMMENT '摘要信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `abstract_order` INT NOT NULL COMMENT '同一文献多个摘要的顺序号。',
  `language` VARCHAR(255) NULL COMMENT '文献或期刊出版使用的语言类型。',
  `is_original_abstract` VARCHAR(1) NOT NULL COMMENT '是否为原始摘要，否=0，是=1，未知=2。',
  `abstract_en` LONGTEXT NULL COMMENT '文献内容的英文摘要信息。',
  `abstract_cn` LONGTEXT NULL COMMENT '文献内容的中文摘要信息。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  INDEX `idx_dwd_en_paper_abstract_paper_id` (`paper_id`),
  INDEX `idx_dwd_en_paper_abstract_order` (`abstract_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='英文论文摘要信息';

-- 4. 英文文献作者详情信息
CREATE TABLE IF NOT EXISTS `dwd_en_paper_author` (
  `id` VARCHAR(128) NOT NULL COMMENT '作者详情信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `author_order` INT NOT NULL COMMENT '作者在文献中的顺序。',
  `author_id` VARCHAR(32) NOT NULL COMMENT '文献作者的唯一主键 id。',
  `author_name_en` VARCHAR(255) NOT NULL COMMENT '文献作者的英文名称。',
  `author_name_cn` VARCHAR(255) NULL COMMENT '文献作者中文名。',
  `author_email` JSON NULL COMMENT '文献作者 email。',
  `is_corresponding_author` TINYINT NULL COMMENT '是否为通讯作者，否=0，是=1，未知=NULL。',
  `affiliation_name` TEXT NULL COMMENT '作者所属机构或单位的名称。',
  `author_address` JSON NULL COMMENT '文献作者地址。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  INDEX `idx_dwd_en_paper_author_paper_id` (`paper_id`),
  INDEX `idx_dwd_en_paper_author_order` (`author_order`),
  INDEX `idx_dwd_en_paper_author_id` (`author_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='英文文献作者详情信息';

-- 5. 英文期刊详情信息
CREATE TABLE IF NOT EXISTS `dwd_en_journal` (
  `id` VARCHAR(128) NOT NULL COMMENT '期刊详情信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `journal_id` BIGINT NOT NULL COMMENT '期刊、会议或预印本记录的唯一标识。',
  `publication_type` VARCHAR(255) NULL COMMENT '标识出版载体的类型，如期刊、会议或预印本等。',
  `country_region` VARCHAR(255) NULL COMMENT '期刊、会议或出版机构所属的国家或地区。',
  `journal_name_en` VARCHAR(1024) NULL COMMENT '期刊、顶会或预印本平台的英文名称。',
  `abbreviation` VARCHAR(255) NULL COMMENT '期刊、会议或预印本名称的简称或缩写。',
  `journal_name_cn` VARCHAR(1024) NULL COMMENT '期刊、顶会或预印本平台的中文名称。',
  `issn` VARCHAR(16) NULL COMMENT '期刊的国际标准连续出版物编号，纸印出版 ISSN。',
  `eissn` VARCHAR(16) NULL COMMENT '期刊的国际标准连续出版物编号，在网发行 ISSN。',
  `journal_url` TEXT NULL COMMENT '期刊官方网站地址。',
  `journal_description` TEXT NULL COMMENT '期刊、会议或预印本平台的英文简介或说明。',
  `founded_year` INT NULL COMMENT '期刊首次创办或发行的时间。',
  `annual_paper_count` INT NULL COMMENT '期刊或会议每年发表文章的数量。',
  `is_review_journal` TINYINT NULL COMMENT '是否为综述性期刊，否=0，是=1，未知=2。',
  `impact_index` DOUBLE NULL COMMENT '期刊或会议的影响力评价指标。',
  `quartile` VARCHAR(2) NULL COMMENT '期刊在 JCR 等评价体系中的分区信息。',
  `review_cycle` VARCHAR(255) NULL COMMENT '期刊从投稿到审稿完成的平均周期。',
  `self_citation_rate` DOUBLE NULL COMMENT '期刊文献中自我引用所占的比例。',
  `is_top_journal` TINYINT NULL COMMENT '是否为顶刊，否=0，是=1。',
  `is_warning` TINYINT NULL COMMENT '是否预警，否=0，是=1，未知=NULL。',
  `is_sci` TINYINT NULL COMMENT '是否 SCI，否=0，是=1，未知=NULL。',
  `publication_cycle` VARCHAR(64) NULL COMMENT '期刊的出版频率或发行周期。',
  `page_fee` VARCHAR(15) NULL COMMENT '期刊发表论文所需的版面费用。',
  `published_paper_count` INT NULL COMMENT '期刊、会议或平台已发表论文的数量。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  INDEX `idx_dwd_en_journal_paper_id` (`paper_id`),
  INDEX `idx_dwd_en_journal_journal_id` (`journal_id`),
  INDEX `idx_dwd_en_journal_name_en` (`journal_name_en`(191)),
  INDEX `idx_dwd_en_journal_abbreviation` (`abbreviation`),
  INDEX `idx_dwd_en_journal_name_cn` (`journal_name_cn`(191)),
  INDEX `idx_dwd_en_journal_issn` (`issn`),
  INDEX `idx_dwd_en_journal_eissn` (`eissn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='英文期刊详情信息';

-- 6. 英文论文参考文献信息
CREATE TABLE IF NOT EXISTS `dwd_en_paper_reference` (
  `id` VARCHAR(128) NOT NULL COMMENT '参考文献信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `journal_id` BIGINT NOT NULL COMMENT '关联出版物的 id，用于获取期刊详情信息。',
  `reference_unique_id` VARCHAR(512) NOT NULL COMMENT '参考文献唯一识别号。',
  `reference_title_en` VARCHAR(1024) NULL COMMENT '参考文献的英文标题名称。',
  `reference_journal_name_en` VARCHAR(1024) NULL COMMENT '参考文献出版物的英文名称。',
  `publication_year` YEAR NULL COMMENT '文献正式发表的年份。',
  `volume` VARCHAR(128) NULL COMMENT '参考文献发表所在期刊的卷号。',
  `issue` VARCHAR(128) NULL COMMENT '参考文献发表所在期刊的期号。',
  `start_page` VARCHAR(255) NULL COMMENT '参考文献在期刊中的起始页码。',
  `end_page` VARCHAR(255) NULL COMMENT '参考文献在期刊中的结束页码。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  INDEX `idx_dwd_en_paper_reference_paper_id` (`paper_id`),
  INDEX `idx_dwd_en_paper_reference_journal_id` (`journal_id`),
  INDEX `idx_dwd_en_paper_reference_uid` (`reference_unique_id`(191)),
  INDEX `idx_dwd_en_paper_reference_journal_name` (`reference_journal_name_en`(191)),
  INDEX `idx_dwd_en_paper_reference_year` (`publication_year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='英文论文参考文献信息';

-- 7. 英文论文引用文献信息
CREATE TABLE IF NOT EXISTS `dwd_en_paper_citation` (
  `id` VARCHAR(128) NOT NULL COMMENT '引用文献信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `journal_id` BIGINT NOT NULL COMMENT '关联出版物的 id，用于获取期刊详情信息。',
  `citation_unique_id` VARCHAR(512) NOT NULL COMMENT '引用文献唯一识别号。',
  `citation_title_en` VARCHAR(1024) NULL COMMENT '引用文献的英文标题名称。',
  `citation_journal_name_en` VARCHAR(1024) NULL COMMENT '引用文献出版物的英文名称。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  INDEX `idx_dwd_en_paper_citation_paper_id` (`paper_id`),
  INDEX `idx_dwd_en_paper_citation_journal_id` (`journal_id`),
  INDEX `idx_dwd_en_paper_citation_uid` (`citation_unique_id`(191)),
  INDEX `idx_dwd_en_paper_citation_journal_name` (`citation_journal_name_en`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='英文论文引用文献信息';

-- 8. 英文论文基金信息
CREATE TABLE IF NOT EXISTS `dwd_en_paper_funding` (
  `id` VARCHAR(128) NOT NULL COMMENT '基金信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `funding` LONGTEXT NULL COMMENT '支持该论文研究的基金或资助项目信息。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  INDEX `idx_dwd_en_paper_funding_paper_id` (`paper_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='英文论文基金信息';

-- 9. 英文论文分类信息
CREATE TABLE IF NOT EXISTS `dwd_en_paper_category` (
  `id` VARCHAR(128) NOT NULL COMMENT '分类信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `discipline_category` VARCHAR(20) NULL COMMENT '期刊或会议所属的大类学科领域。',
  `discipline_subject` VARCHAR(20) NULL COMMENT '期刊或会议所属的细分学科主题。',
  `keywords` LONGTEXT NULL COMMENT '描述论文主题内容的关键词。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  INDEX `idx_dwd_en_paper_category_paper_id` (`paper_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='英文论文分类信息';

-- 10. 英文论文关联文献信息
CREATE TABLE IF NOT EXISTS `dwd_en_paper_related` (
  `id` VARCHAR(128) NOT NULL COMMENT '关联文献信息表逻辑主键。',
  `paper_id` VARCHAR(64) NOT NULL COMMENT '文献记录的唯一主键标识。',
  `related_papers` JSON NULL COMMENT '与当前文献内容或主题相关的文献信息。',
  `related_paper_unique_id` VARCHAR(512) NOT NULL COMMENT '相关文献文献唯一识别号。',
  `related_paper_title_en` VARCHAR(1024) NULL COMMENT '相关文献的英文标题名称。',
  `data_source` VARCHAR(255) NOT NULL COMMENT '来源贴源库表名。',
  `created_time` DATETIME NOT NULL COMMENT '数据在要素库中的创建时间。',
  `updated_time` DATETIME NOT NULL COMMENT '该条数据最近一次更新的时间。',
  PRIMARY KEY (`id`),
  INDEX `idx_dwd_en_paper_related_paper_id` (`paper_id`),
  INDEX `idx_dwd_en_paper_related_uid` (`related_paper_unique_id`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='英文论文关联文献信息';

SET FOREIGN_KEY_CHECKS = 1;
