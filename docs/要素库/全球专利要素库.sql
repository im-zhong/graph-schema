-- =============================================================
-- 全球专利要素库建表 SQL
-- 目标数据库：gkx_element
-- 生成规则：根据《全球专利要素库.xlsx》中的英文表名、字段英文名称、数据类型、长度、索引和主键信息生成
-- 说明：字段英文名称重复且存在 json 解析子字段时，合并为一个 JSON 字段，避免重复列名
-- 说明：JSON/TEXT/LONGTEXT 字段不直接建立普通索引；如需索引 JSON 子属性，建议后续建立生成列索引
-- =============================================================

CREATE DATABASE IF NOT EXISTS `gkx_element` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `gkx_element`;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- -------------------------------------------------------------
-- 专利信息表：dwd_patent
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `dwd_patent` (
  `patent_id` VARCHAR(64) NOT NULL COMMENT '专利id；专利记录唯一标识，与 DOCDB 兼容，用于关联各专利要素分表。',
  `publication_number` VARCHAR(64) NOT NULL COMMENT '专利公布号；专利公开或公告时使用的文献编号。',
  `application_kind` VARCHAR(2) DEFAULT NULL COMMENT '专利申请类型；专利申请类型代码，用于区分发明、实用新型、PCT、外观设计等申请类别。',
  `country_code` VARCHAR(2) DEFAULT NULL COMMENT '国家代码；专利公开或公告文献对应的国家、地区或组织代码。；json解析字段：country',
  `country` VARCHAR(20) DEFAULT NULL COMMENT '国家；专利所属或发布的国家名称。',
  `publication_reference` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：kind=发布文献种类代码；date=发布日期；year=发布年份；month=发布年月',
  `application_reference` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：apno=专利申请号；country=申请受理局代码；date=申请日期；year=申请年份；month=申请年月',
  `pct_or_regional_filing_data` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：doc_number=PCT申请号；date=PCT国际申请日期',
  `pct_or_regional_publishing_data` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：doc_number=PCT国际公布号；date=PCT国际公布日期',
  `priority_filings` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：sequence=优先权序号；language=优先权语言；application_number=优先权申请号；publication_number=优先权公布号；country=优先权所属国家/地区/组织代码；date=优先权日期；year=优先权年份；patent_type=优先权申请类型代码；title=优先权标题',
  `applicants` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：sequence=原始申请人序号；name=原始申请人名称',
  `assignees` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：sequence=当前申请人/专利权人序号；name=当前申请人/专利权人名称',
  `inventors` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：sequence=发明人序号；name=发明人',
  `first_applicant_name` VARCHAR(255) DEFAULT NULL COMMENT '第一原始申请人；原始申请人列表中的第一位申请人名称。',
  `first_current_assignee_name` VARCHAR(255) DEFAULT NULL COMMENT '第一当前申请人/专利权人；当前申请人或专利权人列表中的第一位主体名称。',
  `first_inventor_name` VARCHAR(255) DEFAULT NULL COMMENT '第一发明人；发明人列表中的第一位发明人名称。',
  `classification_ipcr` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：main=IPCR/IPC主分类号；further=IPCR/IPC附加分类号',
  `classification_cpc` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：main=CPC主分类号；further=CPC附加分类号',
  `keywords` JSON DEFAULT NULL COMMENT '关键词；描述专利主题内容的关键词。',
  `claims_localized` JSON DEFAULT NULL COMMENT '权利要求；专利权利要求书的文本内容。',
  `description_localized` JSON DEFAULT NULL COMMENT '说明书；专利说明书的正文内容。',
  `figures` JSON DEFAULT NULL COMMENT '专利图；专利附图或图示相关信息。',
  `language` VARCHAR(16) DEFAULT NULL COMMENT '原文语言；专利原始文本使用的语言。',
  `granted_number` VARCHAR(64) DEFAULT NULL COMMENT '授权号；专利获得授权后的授权编号。',
  `spif_application_number` VARCHAR(64) DEFAULT NULL COMMENT 'SPIF标准申请号；SPIF 标准化后的专利申请号。',
  `spif_publication_number` VARCHAR(64) DEFAULT NULL COMMENT 'SPIF标准公布号；SPIF 标准化后的专利公布号。',
  `prior_art_year` VARCHAR(4) DEFAULT NULL COMMENT '现有技术年份；相关现有技术对应的年份。',
  `prior_art_date` VARCHAR(10) DEFAULT NULL COMMENT '现有技术日期；相关现有技术对应的具体日期。',
  `relevants` JSON DEFAULT NULL COMMENT '相关专利；与当前专利主题或技术内容相关的专利信息。',
  `db_source` VARCHAR(64) NOT NULL COMMENT '数据库来源；该条专利要素数据的来源贴源库。',
  `create_time` DATETIME NOT NULL COMMENT '创建时间；该条记录在专利要素库中的创建时间。',
  `update_time` DATETIME NOT NULL COMMENT '更新时间；该条记录在专利要素库中的最近更新时间。',
  `citation_nums` BIGINT DEFAULT NULL COMMENT '引用专利数量；该专利引用的专利文献数量。',
  `patent_citations` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：publication_number=引用专利公开号；publication_date=引用专利公开日；country=引用专利国家/地区/组织代码；kind=引用专利文献种类代码',
  `cited_by_nums` BIGINT DEFAULT NULL COMMENT '被引专利数量；当前专利被其他专利引用的数量。',
  `cited_by` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：publication_number=被引专利公开号；publication_date=被引专利公开日；country=被引专利国家/地区/组织代码；kind=被引专利文献种类代码',
  `non_patent_citations_nums` BIGINT DEFAULT NULL COMMENT '非专利文献引用数量；当前专利引用的非专利文献数量。',
  `non_patent_citations` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：non_patent_citations_link=非专利文献引用链接；non_patent_citations_title=非专利文献引用标题',
  `dates_of_public_availability` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：printed_with_granted=授权日期；year=授权年份；month=授权年月',
  `status` VARCHAR(10) DEFAULT NULL COMMENT '专利状态；专利当前所处的法律状态。',
  `anticipated_expiration` DATE DEFAULT NULL COMMENT '预计到期日；专利预计到期的具体日期。',
  `expiration_year` VARCHAR(10) DEFAULT NULL COMMENT '到期年份；专利预计或实际到期日期对应的年份。',
  `family_citations` JSON DEFAULT NULL COMMENT '家族内引用；同一专利家族内部的引用信息。',
  `cited_by_family` JSON DEFAULT NULL COMMENT '家族内被引用；同一专利家族内部的被引用信息。',
  `other_versions` JSON DEFAULT NULL COMMENT '其他版本；当前专利的其他公开、公告或授权版本信息。',
  `worldwides` JSON DEFAULT NULL COMMENT '全球同族专利；当前专利在全球范围内的同族专利信息。',
  `simple_family` JSON DEFAULT NULL COMMENT '专利家族；简单同族成员的文献号。；json解析字段：doc_number',
  PRIMARY KEY (`patent_id`),
  KEY `idx_dwd_patent_publication_number` (`publication_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='专利信息表';

-- -------------------------------------------------------------
-- 专利标题信息表：dwd_patent_title
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `dwd_patent_title` (
  `patent_id` VARCHAR(64) NOT NULL COMMENT '专利id；关联 dwd_patent.patent_id 的专利唯一标识，用于连接主表与各要素分表。',
  `title_localized` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：text=原文标题；text[lang=en]=英文标题',
  `db_source` VARCHAR(64) NOT NULL COMMENT '数据库来源；该条专利要素数据的来源贴源库。',
  `create_time` DATETIME NOT NULL COMMENT '创建时间；该条记录在专利要素库中的创建时间。',
  `update_time` DATETIME NOT NULL COMMENT '更新时间；该条记录在专利要素库中的最近更新时间。',
  PRIMARY KEY (`patent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='专利标题信息表';

-- -------------------------------------------------------------
-- 专利摘要信息表：dwd_patent_abstract
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `dwd_patent_abstract` (
  `patent_id` VARCHAR(64) NOT NULL COMMENT '专利id；关联 dwd_patent.patent_id 的专利唯一标识，用于连接主表与各要素分表。',
  `abstract_localized` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：text=原文摘要；text[lang=en]=英文摘要',
  `db_source` VARCHAR(64) NOT NULL COMMENT '数据库来源；该条专利要素数据的来源贴源库。',
  `create_time` DATETIME NOT NULL COMMENT '创建时间；该条记录在专利要素库中的创建时间。',
  `update_time` DATETIME NOT NULL COMMENT '更新时间；该条记录在专利要素库中的最近更新时间。',
  PRIMARY KEY (`patent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='专利摘要信息表';

-- -------------------------------------------------------------
-- 法律状态信息表：dwd_patent_legal
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `dwd_patent_legal` (
  `patent_id` VARCHAR(64) NOT NULL COMMENT '专利id；关联 dwd_patent.patent_id 的专利唯一标识，用于连接主表与各要素分表。',
  `legal_events` JSON DEFAULT NULL COMMENT '法律事件；专利生命周期中的法律状态变更事件。',
  `patent_legal/prs_data` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：event_date=PRS法律状态日期；event_code=PRS法律状态代码；patent_legal/prs_data=法律状态分类说明',
  `db_source` VARCHAR(64) NOT NULL COMMENT '数据库来源；该条专利要素数据的来源贴源库。',
  `create_time` DATETIME NOT NULL COMMENT '创建时间；该条记录在专利要素库中的创建时间。',
  `update_time` DATETIME NOT NULL COMMENT '更新时间；该条记录在专利要素库中的最近更新时间。',
  PRIMARY KEY (`patent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='法律状态信息表';

-- -------------------------------------------------------------
-- 专利家族信息表：dwd_patent_family
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `dwd_patent_family` (
  `patent_id` VARCHAR(64) NOT NULL COMMENT '专利id；关联 dwd_patent.patent_id 的专利唯一标识，用于连接主表与各要素分表。',
  `simple_family` JSON DEFAULT NULL COMMENT 'JSON结构字段，包含：id=专利家族ID；country=家族成员所属国家/地区/组织代码；kind=家族成员文献种类代码',
  `db_source` VARCHAR(64) NOT NULL COMMENT '数据库来源；该条专利要素数据的来源贴源库。',
  `create_time` DATETIME NOT NULL COMMENT '创建时间；该条记录在专利要素库中的创建时间。',
  `update_time` DATETIME NOT NULL COMMENT '更新时间；该条记录在专利要素库中的最近更新时间。',
  PRIMARY KEY (`patent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='专利家族信息表';
-- 注意：`simple_family` 为 JSON 字段，未直接创建普通索引；如需检索请后续按 JSON 路径建立生成列索引。

SET FOREIGN_KEY_CHECKS = 1;