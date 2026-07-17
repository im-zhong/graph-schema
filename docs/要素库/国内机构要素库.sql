-- 国内机构要素库建表 SQL
-- 来源文件：国内机构要素库.xlsx
-- 目标数据库：gkx_element
CREATE DATABASE IF NOT EXISTS `gkx_element`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE `gkx_element`;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 机构基本信息：dwd_org_reg_info
CREATE TABLE IF NOT EXISTS `dwd_org_reg_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `province` VARCHAR(255) NULL COMMENT '所在省份',
  `city` VARCHAR(255) NULL COMMENT '所在城市',
  `address` TEXT NULL COMMENT '公司地址',
  `addr_lng` VARCHAR(255) NULL COMMENT '地址对应经度',
  `addr_lat` VARCHAR(255) NULL COMMENT '地址对应维度',
  `postal_code` VARCHAR(255) NULL COMMENT '邮政编码',
  `phone` VARCHAR(255) NULL COMMENT '联系电话',
  `email` TEXT NULL COMMENT '电子邮箱',
  `lerep` VARCHAR(255) NULL COMMENT '法人名字',
  `org_type` VARCHAR(255) NULL COMMENT '机构类型',
  `org_size` VARCHAR(255) NULL COMMENT '企业规模',
  `registration_org` VARCHAR(255) NULL COMMENT '登记机关',
  `incorporation_year` INT NULL COMMENT '成立年份',
  `incorporation_date` DATETIME NULL COMMENT '成立日期',
  `start_date` VARCHAR(255) NULL COMMENT '经营期限自',
  `end_date` VARCHAR(255) NULL COMMENT '经营期限至',
  `listing_status` VARCHAR(255) NULL COMMENT '上市状态',
  `listing_date` DATETIME NULL COMMENT '上市日期',
  `registered_capital_value` DECIMAL(20,2) NULL COMMENT '注册资本(本币元)',
  `capital_currency_code` VARCHAR(255) NULL COMMENT '资本货币代码',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='机构基本信息';

-- 股东信息：dwd_org_shareholder_info
CREATE TABLE IF NOT EXISTS `dwd_org_shareholder_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `inv_org_id` VARCHAR(255) NULL COMMENT '股东id；机构身份唯一id，用于关联其它表。；备注：若股东为机构非自然人，则会生成的机构唯一码',
  `owners_name` VARCHAR(255) NULL COMMENT '股东名称；备注：有的股东是自然人',
  `owners_type` VARCHAR(255) NULL COMMENT '股东类型',
  `ownership_percentage` DECIMAL(20,2) NULL COMMENT '所有权占比(%)',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`),
  KEY `idx_inv_org_id` (`inv_org_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='股东信息';

-- 高管信息：dwd_org_executive_info
CREATE TABLE IF NOT EXISTS `dwd_org_executive_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `executives_name` VARCHAR(255) NULL COMMENT '高管姓名',
  `executives_position` VARCHAR(255) NULL COMMENT '职位名称',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='高管信息';

-- 经营信息：dwd_org_org_product_info
CREATE TABLE IF NOT EXISTS `dwd_org_org_product_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `industry_class` VARCHAR(255) NULL COMMENT '公司行业分类',
  `main_activities` TEXT NULL COMMENT '公司经营范围',
  `description` TEXT NULL COMMENT '业务描述',
  `main_prod` VARCHAR(255) NULL COMMENT '主要产品',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='经营信息';

-- 年报财务信息：dwd_org_annual_financial_info
CREATE TABLE IF NOT EXISTS `dwd_org_annual_financial_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `year` INT NULL COMMENT '年报年度',
  `total_assets` VARCHAR(255) NULL COMMENT '资产总额',
  `total_liabilities` VARCHAR(255) NULL COMMENT '负债总额',
  `operating_revenue` VARCHAR(255) NULL COMMENT '营业收入',
  `main_business_revenue` VARCHAR(255) NULL COMMENT '主营业务收入',
  `total_profit` VARCHAR(255) NULL COMMENT '利润总额',
  `pure_profit` VARCHAR(255) NULL COMMENT '净利润',
  `total_tax_paid` VARCHAR(255) NULL COMMENT '纳税总额',
  `owners_equity` VARCHAR(255) NULL COMMENT '所有者权益合计',
  `employees_number` VARCHAR(255) NULL COMMENT '从业人数',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='年报财务信息';

-- 重点资讯：dwd_org_important_news_info
CREATE TABLE IF NOT EXISTS `dwd_org_important_news_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `news_title` TEXT NULL COMMENT '资讯标题',
  `news_date` DATETIME NULL COMMENT '资讯日期',
  `news_content` TEXT NULL COMMENT '资讯内容',
  `original_textlink` TEXT NULL COMMENT '咨询原文链接',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='重点资讯';

-- 工商变更信息：dwd_org_changerecord_info
CREATE TABLE IF NOT EXISTS `dwd_org_changerecord_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `update_content` VARCHAR(255) NULL COMMENT '变更类型',
  `current_name` TEXT NULL COMMENT '变更前内容',
  `update_name` TEXT NULL COMMENT '变更后内容',
  `update_date` DATETIME NULL COMMENT '变更日期',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`),
  KEY `idx_update_date` (`update_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='工商变更信息';

-- 并购事件：dwd_org_merger_acquisition_info
CREATE TABLE IF NOT EXISTS `dwd_org_merger_acquisition_info` (
  `acquiring_org_id` VARCHAR(255) NULL COMMENT '发起收购企业id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码，因机构名称可能会发生变化，使用机构唯一码关联可避免因名称变化而无法关联。',
  `acquiring_name` VARCHAR(255) NULL COMMENT '发起收购企业名称',
  `acquired_org_id` VARCHAR(255) NULL COMMENT '被收购企业id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码，因机构名称可能会发生变化，使用机构唯一码关联可避免因名称变化而无法关联。',
  `acquired_name` VARCHAR(255) NULL COMMENT '被收购企业名称',
  `ma_amount` DECIMAL(20,2) NULL COMMENT '并购金额(元)',
  `currency_code` VARCHAR(255) NULL COMMENT '并购金额币种',
  KEY `idx_acquiring_org_id` (`acquiring_org_id`),
  KEY `idx_acquired_org_id` (`acquired_org_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='并购事件';

-- 融资事件：dwd_org_financing_info
CREATE TABLE IF NOT EXISTS `dwd_org_financing_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `funding_round` VARCHAR(255) NULL COMMENT '融资轮次',
  `funding_amount` DECIMAL(20,2) NULL COMMENT '获投金额(元)；备注：部分融资事件中，无披露金额。',
  `funding_currency_code` VARCHAR(255) NULL COMMENT '金额币种',
  `post_valuation` DECIMAL(20,2) NULL COMMENT '投后估值；备注：有值数据不到10%',
  `completion_date` DATETIME NULL COMMENT '融资完成时间',
  `investors_name` TEXT NULL COMMENT '投资方列表',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='融资事件';

-- 投资事件：dwd_org_invest_info
CREATE TABLE IF NOT EXISTS `dwd_org_invest_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `inv_org_id` VARCHAR(255) NULL COMMENT '被投企业id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码，因机构名称可能会发生变化，使用机构唯一码关联可避免因名称变化而无法关联。',
  `inv_name` VARCHAR(255) NULL COMMENT '被投资企业名称',
  `inv_external_id` VARCHAR(255) NULL COMMENT '被投资企业统一社会信用代码',
  `investment_amount` DECIMAL(20,2) NULL COMMENT '投资金额(元)',
  `investment_ratio` DECIMAL(20,2) NULL COMMENT '股权占比(%)',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`),
  KEY `idx_inv_org_id` (`inv_org_id`),
  KEY `idx_inv_external_id` (`inv_external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='投资事件';

-- 招投标事件：dwd_org_bid_info
CREATE TABLE IF NOT EXISTS `dwd_org_bid_info` (
  `tender_org_id` VARCHAR(255) NULL COMMENT '采购单位id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码，因机构名称可能会发生变化，使用机构唯一码关联可避免因名称变化而无法关联。',
  `tender_name_cn` VARCHAR(255) NULL COMMENT '采购单位名称',
  `tender_external_id` VARCHAR(255) NULL COMMENT '采购单位统一社会信用代码',
  `winner_org_id` VARCHAR(255) NULL COMMENT '中标单位id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码，因机构名称可能会发生变化，使用机构唯一码关联可避免因名称变化而无法关联。',
  `winner_name_cn` VARCHAR(255) NULL COMMENT '中标单位名称',
  `winner_external_id` VARCHAR(255) NULL COMMENT '中标单位统一社会信用代码',
  `announcement_title` TEXT NULL COMMENT '公告标题',
  `announcement_content` TEXT NULL COMMENT '中标成交信息',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_tender_org_id` (`tender_org_id`),
  KEY `idx_tender_external_id` (`tender_external_id`),
  KEY `idx_winner_org_id` (`winner_org_id`),
  KEY `idx_winner_external_id` (`winner_external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='招投标事件';

-- 招聘信息：dwd_org_recruit_info
CREATE TABLE IF NOT EXISTS `dwd_org_recruit_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `job_title` VARCHAR(255) NULL COMMENT '岗位',
  `job_description` TEXT NULL COMMENT '工作描述',
  `work_place` TEXT NULL COMMENT '工作地点',
  `release_date` DATETIME NULL COMMENT '发布日期',
  `hiring_number` DECIMAL(20,0) NULL COMMENT '招聘人数',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='招聘信息';

-- 高校/科研机构信息：dwd_org_hels_info
CREATE TABLE IF NOT EXISTS `dwd_org_hels_info` (
  `org_id` VARCHAR(255) NULL COMMENT '高校id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `org_name` VARCHAR(255) NULL COMMENT '高校/科研机构名称(中文)',
  `org_name_en` VARCHAR(255) NULL COMMENT '高校/科研机构名称(英文)',
  `org_desc` TEXT NULL COMMENT '高校/科研机构描述',
  `est_year` DATETIME NULL COMMENT '建立时间',
  `address` TEXT NULL COMMENT '地址(国家、区域、城市)',
  `addr_lng` VARCHAR(255) NULL COMMENT '地址对应经度',
  `addr_lat` VARCHAR(255) NULL COMMENT '地址对应维度',
  `province` VARCHAR(255) NULL COMMENT '地址所在省',
  `city` VARCHAR(255) NULL COMMENT '地址所在市',
  `univ_type` VARCHAR(255) NULL COMMENT '高校类型',
  `web_link` TEXT NULL COMMENT '官方网址',
  `postal_code` VARCHAR(255) NULL COMMENT '邮政编码',
  `email` TEXT NULL COMMENT '电子邮箱',
  `contact_number` VARCHAR(255) NULL COMMENT '联系电话',
  `fax_number` VARCHAR(255) NULL COMMENT '传真号码；备注：无该数据',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='高校/科研机构信息';

-- 机构标签表：dwd_org_tag_info
CREATE TABLE IF NOT EXISTS `dwd_org_tag_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `org_tag` VARCHAR(255) NULL COMMENT '企业标签',
  `tag_level` VARCHAR(255) NULL COMMENT '级别',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='机构标签表';

-- 上市企业基本信息：dwd_org_stock_base
CREATE TABLE IF NOT EXISTS `dwd_org_stock_base` (
  `stock_code` VARCHAR(255) NULL COMMENT '股票代码；备注：股票唯一码',
  `stock_noun` VARCHAR(255) NULL COMMENT '股票简称',
  `stock_type` VARCHAR(255) NULL COMMENT '上市板块',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `listed_date` DATETIME NULL COMMENT '上市日期',
  `listed_status` VARCHAR(255) NULL COMMENT '上市状态',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_stock_code` (`stock_code`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='上市企业基本信息';

-- 上市企业主要财务指标：dwd_org_stock_finance_info
CREATE TABLE IF NOT EXISTS `dwd_org_stock_finance_info` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；机构身份唯一id，用于关联其它表。；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `stock_code` VARCHAR(255) NULL COMMENT '股票代码；备注：股票唯一码',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `occur_period` VARCHAR(255) NULL COMMENT '数据期',
  `total_assets` DECIMAL(20,2) NULL COMMENT '资产总额(元)',
  `fixed_assets` DECIMAL(20,2) NULL COMMENT '固定资产总额(元)',
  `total_liabilities` DECIMAL(20,2) NULL COMMENT '负债总额(元)',
  `operating_revenue` DECIMAL(20,2) NULL COMMENT '营业收入(元)',
  `main_business_revenue` DECIMAL(20,2) NULL COMMENT '主营业务收入(元)',
  `total_profit` DECIMAL(20,2) NULL COMMENT '利润总额(元)',
  `pure_profit` DECIMAL(20,2) NULL COMMENT '净利润(元)',
  `total_tax_paid` DECIMAL(20,2) NULL COMMENT '纳税总额(元)',
  `oper_cash_flow` DECIMAL(20,2) NULL COMMENT '经营活动现金流(元)',
  `owners_equity` DECIMAL(20,2) NULL COMMENT '所有者权益合计(元)',
  `employees_number` DECIMAL(20,0) NULL COMMENT '从业人数',
  `research_development_amount` DECIMAL(20,2) NULL COMMENT '研发投入金额(元)',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_stock_code` (`stock_code`),
  KEY `idx_external_id` (`external_id`),
  KEY `idx_occur_period` (`occur_period`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='上市企业主要财务指标';

-- 经营异常：dwd_org_company_abnormal
CREATE TABLE IF NOT EXISTS `dwd_org_company_abnormal` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `abnormal_id` VARCHAR(255) NULL COMMENT '经营异常记录id；经营异常记录唯一标识id。；备注：经营异常记录唯一码',
  `abn_reason` TEXT NULL COMMENT '列入原因',
  `abn_date` DATETIME NULL COMMENT '列入时间',
  `abn_org` VARCHAR(255) NULL COMMENT '列入机关',
  `remove_reason` TEXT NULL COMMENT '移除原因',
  `remove_date` DATETIME NULL COMMENT '移除时间',
  `remove_org` VARCHAR(255) NULL COMMENT '移除机关',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标记',
  `status` VARCHAR(255) NULL COMMENT '状态',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`),
  KEY `idx_abnormal_id` (`abnormal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='经营异常';

-- 行政处罚：dwd_org_company_punish
CREATE TABLE IF NOT EXISTS `dwd_org_company_punish` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `penalty_id` VARCHAR(255) NULL COMMENT '行政处罚记录id；行政处罚记录唯一标识id。',
  `decision_no` VARCHAR(255) NULL COMMENT '决定书文号',
  `violation_type` TEXT NULL COMMENT '违法行为类型',
  `penalty_content` TEXT NULL COMMENT '行政处罚内容',
  `decision_org` VARCHAR(255) NULL COMMENT '决定机关',
  `penalty_date` DATETIME NULL COMMENT '处罚决定日期',
  `public_date` DATETIME NULL COMMENT '公示日期',
  `penalty_basis` TEXT NULL COMMENT '处罚依据',
  `violation_fact` TEXT NULL COMMENT '主要违法事实',
  `penalty_type` VARCHAR(255) NULL COMMENT '处罚种类',
  `fine_amount` DECIMAL(20,2) NULL COMMENT '罚款金额',
  `confiscate_amount` DECIMAL(20,2) NULL COMMENT '没收金额',
  `license_info` TEXT NULL COMMENT '暂扣或吊销证照名称及编号',
  `validity_period` VARCHAR(255) NULL COMMENT '处罚有效期',
  `public_deadline` DATETIME NULL COMMENT '公示截止日期',
  `remark` TEXT NULL COMMENT '备注',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标记',
  `status` VARCHAR(255) NULL COMMENT '状态',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源；备注：-',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`),
  KEY `idx_penalty_id` (`penalty_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='行政处罚';

-- 严重违法：dwd_org_company_illegal
CREATE TABLE IF NOT EXISTS `dwd_org_company_illegal` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `sv_id` VARCHAR(255) NULL COMMENT '严重违法记录id；严重违法记录唯一标识id。',
  `category` VARCHAR(255) NULL COMMENT '类别',
  `abn_reason` TEXT NULL COMMENT '列入原因',
  `abn_date` DATETIME NULL COMMENT '列入时间',
  `abn_org` VARCHAR(255) NULL COMMENT '列入机关',
  `remove_reason` TEXT NULL COMMENT '移除原因',
  `remove_date` DATETIME NULL COMMENT '移除时间',
  `remove_org` VARCHAR(255) NULL COMMENT '移除机关',
  `status` VARCHAR(255) NULL COMMENT '状态',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标记',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`),
  KEY `idx_sv_id` (`sv_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='严重违法';

-- 税收违法：dwd_org_risk_tax_punish
CREATE TABLE IF NOT EXISTS `dwd_org_risk_tax_punish` (
  `taxpayer_name` VARCHAR(255) NULL COMMENT '纳税人名称；纳税人登记名称。',
  `tax_vio_id` VARCHAR(255) NULL COMMENT '唯一索引id；税收违法记录唯一标识id。',
  `report_period` VARCHAR(255) NULL COMMENT '案件上报期',
  `taxpayer_id` VARCHAR(255) NULL COMMENT '纳税人识别码',
  `org_code` VARCHAR(255) NULL COMMENT '组织机构代码',
  `reg_address` TEXT NULL COMMENT '注册地址',
  `publish_date` DATETIME NULL COMMENT '发布日期',
  `legal_name` VARCHAR(255) NULL COMMENT '法定代表人或者负责人姓名',
  `legal_gender` VARCHAR(255) NULL COMMENT '法定代表人或者负责人性别',
  `legal_id_type` VARCHAR(255) NULL COMMENT '法定代表人或者负责人证件类型',
  `legal_id_no` VARCHAR(255) NULL COMMENT '法定代表人或者负责人证件号码',
  `finance_name` VARCHAR(255) NULL COMMENT '负有直接责任的财务负责人姓名',
  `finance_gender` VARCHAR(255) NULL COMMENT '负有直接责任的财务负责人性别',
  `finance_id_type` VARCHAR(255) NULL COMMENT '负有直接责任的财务负责人证件类型',
  `finance_id_no` VARCHAR(255) NULL COMMENT '负有直接责任的财务负责人证件号码',
  `agency_info` TEXT NULL COMMENT '负有直接责任的中介机构信息及其从业人员信息',
  `case_type` VARCHAR(255) NULL COMMENT '案件性质',
  `illegal_fact` TEXT NULL COMMENT '主要违法事实',
  `punish_basis` TEXT NULL COMMENT '相关法律依据及税务处理处罚情况',
  `tax_authority` VARCHAR(255) NULL COMMENT '所属税务机关',
  `original_link` TEXT NULL COMMENT '数据原始连接',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标志',
  `original_source` VARCHAR(255) NULL COMMENT '原始数据来源',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `is_history` VARCHAR(255) NULL COMMENT '是否历史；是否历史记录，0正常；1历史。',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_tax_vio_id` (`tax_vio_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='税收违法';

-- 司法案件：dwd_org_opt_judicial_case
CREATE TABLE IF NOT EXISTS `dwd_org_opt_judicial_case` (
  `company_name` VARCHAR(255) NULL COMMENT '企业名称；企业登记名称。',
  `reg_no` VARCHAR(255) NULL COMMENT '注册号',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `org_id` VARCHAR(255) NULL COMMENT '机构id',
  `case_id` VARCHAR(255) NULL COMMENT '司法案件唯一标识；司法案件记录唯一标识id。',
  `case_title` TEXT NULL COMMENT '案件标题',
  `case_type_tag` VARCHAR(255) NULL COMMENT '案件类型标签',
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `case_cause` VARCHAR(255) NULL COMMENT '案由',
  `case_role` VARCHAR(255) NULL COMMENT '案件身份',
  `current_procedure` VARCHAR(255) NULL COMMENT '当前审理程序',
  `procedure_date` DATETIME NULL COMMENT '当前审理程序日期',
  `data_use_flag` VARCHAR(255) NULL COMMENT '数据使用标识',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_external_id` (`external_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_case_id` (`case_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='司法案件';

-- 失信被执行人：dwd_org_risk_shixin
CREATE TABLE IF NOT EXISTS `dwd_org_risk_shixin` (
  `dishonest_id` VARCHAR(255) NULL COMMENT '失信被执行人id；失信被执行人记录唯一标识id。',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `official_id` VARCHAR(255) NULL COMMENT '官网id',
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `dishonest_name` VARCHAR(255) NULL COMMENT '失信人名称',
  `gender` VARCHAR(255) NULL COMMENT '性别',
  `age` VARCHAR(255) NULL COMMENT '年龄',
  `credit_code` VARCHAR(255) NULL COMMENT '统一信用代码',
  `reg_no` VARCHAR(255) NULL COMMENT '企业注册号',
  `display_id_no` VARCHAR(255) NULL COMMENT '展示用证件号码',
  `legal_person` VARCHAR(255) NULL COMMENT '法定代表人或负责人',
  `exec_court` VARCHAR(255) NULL COMMENT '执行法院',
  `province_id` VARCHAR(255) NULL COMMENT '省份id；省份id。',
  `province` VARCHAR(255) NULL COMMENT '省份',
  `dishonest_type` VARCHAR(255) NULL COMMENT '失信人类型',
  `exec_basis_no` VARCHAR(255) NULL COMMENT '执行依据文号',
  `exec_basis_org` VARCHAR(255) NULL COMMENT '做出执行依据单位',
  `legal_obligation` TEXT NULL COMMENT '生效法律文书确定的义务',
  `fulfillment_status` TEXT NULL COMMENT '被执行人的履行情况',
  `dishonest_behavior` TEXT NULL COMMENT '失信被执行人行为具体情形',
  `publish_date` DATETIME NULL COMMENT '发布时间',
  `filing_date` DATETIME NULL COMMENT '立案时间',
  `exec_part` VARCHAR(255) NULL COMMENT '执行部分',
  `unexec_part` VARCHAR(255) NULL COMMENT '未执行部分',
  `is_history` VARCHAR(255) NULL COMMENT '是否历史数据',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标记',
  `is_hidden` VARCHAR(255) NULL COMMENT '是否不展示',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_dishonest_id` (`dishonest_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`),
  KEY `idx_official_id` (`official_id`),
  KEY `idx_province_id` (`province_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='失信被执行人';

-- 被执行人：dwd_org_risk_zhixing
CREATE TABLE IF NOT EXISTS `dwd_org_risk_zhixing` (
  `exec_person_id` VARCHAR(255) NULL COMMENT '唯一索引id；被执行人记录唯一标识id。',
  `exec_person_type` VARCHAR(255) NULL COMMENT '被执行人类型',
  `exec_person_name` VARCHAR(255) NULL COMMENT '被执行人名称',
  `gender` VARCHAR(255) NULL COMMENT '性别',
  `id_no` VARCHAR(255) NULL COMMENT '证件号码',
  `exec_court` VARCHAR(255) NULL COMMENT '执行法院',
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `exec_basis_no` VARCHAR(255) NULL COMMENT '执行依据文号',
  `exec_status` VARCHAR(255) NULL COMMENT '执行状态',
  `exec_target` VARCHAR(255) NULL COMMENT '执行标的',
  `web_id` VARCHAR(255) NULL COMMENT '执行信息公开网id',
  `filing_date` DATETIME NULL COMMENT '立案时间',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标记',
  `is_hidden` VARCHAR(255) NULL COMMENT '是否不展示',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_exec_person_id` (`exec_person_id`),
  KEY `idx_exec_basis_no` (`exec_basis_no`),
  KEY `idx_web_id` (`web_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='被执行人';

-- 限制高消费：dwd_org_risk_xianxiao
CREATE TABLE IF NOT EXISTS `dwd_org_risk_xianxiao` (
  `xhfgk_id` VARCHAR(255) NULL COMMENT '限制高消费官网id；限制高消费官网/平台原始id。；备注：限制高消费记录唯一码',
  `rhc_person_name` VARCHAR(255) NULL COMMENT '限制高消费人员名称',
  `filing_date` DATETIME NULL COMMENT '立案时间',
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `gender` VARCHAR(255) NULL COMMENT '性别',
  `company_info` TEXT NULL COMMENT '企业信息',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `company_cert_no` VARCHAR(255) NULL COMMENT '企业证件号',
  `xhfgk_doc_url` TEXT NULL COMMENT '限制高消费令文件url',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标记',
  `is_history` VARCHAR(255) NULL COMMENT '是否是历史限制高消费',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源；备注：-',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间',
  KEY `idx_xhfgk_id` (`xhfgk_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='限制高消费';

-- 裁判文书：dwd_org_risk_lawsuit
CREATE TABLE IF NOT EXISTS `dwd_org_risk_lawsuit` (
  `judgment_doc_id` VARCHAR(255) NULL COMMENT '裁判文书网文书id；裁判文书网文书唯一标识id。；备注：裁判文书记录唯一码',
  `defendant` VARCHAR(255) NULL COMMENT '被告',
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `case_type_code` VARCHAR(255) NULL COMMENT '案件类型编码',
  `case_type` VARCHAR(255) NULL COMMENT '案件类型',
  `doc_type_code` VARCHAR(255) NULL COMMENT '文书类型编码',
  `doc_type` VARCHAR(255) NULL COMMENT '文书类型',
  `province` VARCHAR(255) NULL COMMENT '省份',
  `city` VARCHAR(255) NULL COMMENT '地市',
  `district` VARCHAR(255) NULL COMMENT '区县',
  `main_doc_id` VARCHAR(255) NULL COMMENT '主表docid',
  `court_name` VARCHAR(255) NULL COMMENT '法院名称',
  `trial_procedure` VARCHAR(255) NULL COMMENT '审理程序名称',
  `judgment_year` INT NULL COMMENT '裁判年份',
  `judgment_date` DATETIME NULL COMMENT '裁判日期',
  `case_cause` VARCHAR(255) NULL COMMENT '案由',
  `doc_title` TEXT NULL COMMENT '文书标题',
  `doc_full_text` TEXT NULL COMMENT '文书全文',
  `publish_date` DATETIME NULL COMMENT '公布日期',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标志',
  `original_url` TEXT NULL COMMENT '原始连接URL',
  `plaintiff` VARCHAR(255) NULL COMMENT '原告',
  `is_hidden` VARCHAR(255) NULL COMMENT '是否不展示',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_judgment_doc_id` (`judgment_doc_id`),
  KEY `idx_main_doc_id` (`main_doc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='裁判文书';

-- 法院立案：dwd_org_risk_court_filed_case
CREATE TABLE IF NOT EXISTS `dwd_org_risk_court_filed_case` (
  `case_unique_id` VARCHAR(255) NULL COMMENT '案件唯一id；案件唯一标识id。；备注：案件唯一码',
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `norm_case_no` VARCHAR(255) NULL COMMENT '归一化案号',
  `case_cause` VARCHAR(255) NULL COMMENT '案由',
  `trial_procedure` VARCHAR(255) NULL COMMENT '审理程序',
  `case_status` VARCHAR(255) NULL COMMENT '案件状态',
  `norm_case_status` VARCHAR(255) NULL COMMENT '归一化后案件状态',
  `filing_date` DATETIME NULL COMMENT '立案日期',
  `closing_date` DATETIME NULL COMMENT '结案日期',
  `hearing_date` DATETIME NULL COMMENT '开庭日期',
  `court_name` VARCHAR(255) NULL COMMENT '法院',
  `undertaking_dept` VARCHAR(255) NULL COMMENT '承办部门',
  `judge` VARCHAR(255) NULL COMMENT '法官',
  `assistant_judge` VARCHAR(255) NULL COMMENT '助理法官',
  `party_info` TEXT NULL COMMENT '当事人信息',
  `court_province` VARCHAR(255) NULL COMMENT '法院所在省',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标志',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_case_unique_id` (`case_unique_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='法院立案';

-- 裁判文书当事人：dwd_org_risk_lawsuit_list
CREATE TABLE IF NOT EXISTS `dwd_org_risk_lawsuit_list` (
  `main_doc_id` VARCHAR(255) NULL COMMENT '主表docid；主表docid，关联裁判文书表。',
  `party_identity` VARCHAR(255) NULL COMMENT '当事人身份',
  `party_role_type` VARCHAR(255) NULL COMMENT '当事人角色类型',
  `party_type` VARCHAR(255) NULL COMMENT '当事人类型',
  `related_person_name` VARCHAR(255) NULL COMMENT '相关人名称',
  `doc_publish_date` DATETIME NULL COMMENT '文书公布日期',
  `case_cause` VARCHAR(255) NULL COMMENT '案由',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标志',
  `is_hidden` VARCHAR(255) NULL COMMENT '是否不展示',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_main_doc_id` (`main_doc_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='裁判文书当事人';

-- 法院立案当事人：dwd_org_risk_court_filed_case_litigant
CREATE TABLE IF NOT EXISTS `dwd_org_risk_court_filed_case_litigant` (
  `case_unique_id` VARCHAR(255) NULL COMMENT '案件唯一id；案件唯一标识id，关联法院立案表。；备注：案件唯一码',
  `filing_date` DATETIME NULL COMMENT '立案日期',
  `party_name` VARCHAR(255) NULL COMMENT '当事人名称',
  `party_role` VARCHAR(255) NULL COMMENT '当事人角色',
  `classified_org_type` VARCHAR(255) NULL COMMENT '归类后企业类型',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标志',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_case_unique_id` (`case_unique_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='法院立案当事人';

-- 开庭公告：dwd_org_risk_court_notice
CREATE TABLE IF NOT EXISTS `dwd_org_risk_court_notice` (
  `notice_id` VARCHAR(255) NULL COMMENT '公告id；开庭公告唯一标识id。；备注：开庭公告唯一码',
  `court_name` VARCHAR(255) NULL COMMENT '法院',
  `courtroom` VARCHAR(255) NULL COMMENT '法庭',
  `undertaking_dept` VARCHAR(255) NULL COMMENT '承办部门',
  `hearing_date` DATETIME NULL COMMENT '开庭日期',
  `scheduling_date` DATETIME NULL COMMENT '排期日期',
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `case_cause` VARCHAR(255) NULL COMMENT '案由',
  `case_type` VARCHAR(255) NULL COMMENT '案件类型',
  `jurisdiction_area` VARCHAR(255) NULL COMMENT '案件管辖区域',
  `plaintiff_appellant` VARCHAR(255) NULL COMMENT '原告上诉人',
  `defendant_appellee` VARCHAR(255) NULL COMMENT '被告被上诉人',
  `party` VARCHAR(255) NULL COMMENT '当事人',
  `presiding_judge` VARCHAR(255) NULL COMMENT '审判长主审人',
  `title` TEXT NULL COMMENT '标题',
  `notice_content` TEXT NULL COMMENT '公告内容',
  `province` VARCHAR(255) NULL COMMENT '省份',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标志',
  `original_url` TEXT NULL COMMENT '原始连接URL',
  `is_hidden` VARCHAR(255) NULL COMMENT '是否不展示',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_notice_id` (`notice_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='开庭公告';

-- 开庭公告当事人：dwd_org_risk_court_notice_list
CREATE TABLE IF NOT EXISTS `dwd_org_risk_court_notice_list` (
  `notice_id` VARCHAR(255) NULL COMMENT '公告id；开庭公告唯一标识id，关联开庭公告表。；备注：开庭公告唯一码',
  `party_role` VARCHAR(255) NULL COMMENT '当事人角色',
  `party_role_type` VARCHAR(255) NULL COMMENT '当事人角色类型',
  `party_type` VARCHAR(255) NULL COMMENT '当事人类型',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `related_person_name` VARCHAR(255) NULL COMMENT '相关人名称',
  `hearing_date` DATETIME NULL COMMENT '开庭日期',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标志',
  `is_hidden` VARCHAR(255) NULL COMMENT '是否不展示',
  `case_cause` VARCHAR(255) NULL COMMENT '案由',
  `reserve_field` VARCHAR(255) NULL COMMENT '预留字段',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_notice_id` (`notice_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='开庭公告当事人';

-- 法院公告：dwd_org_risk_court_announcement
CREATE TABLE IF NOT EXISTS `dwd_org_risk_court_announcement` (
  `notice_id` VARCHAR(255) NULL COMMENT '公告id；法院公告唯一标识id。；备注：法院公告唯一码',
  `notice_no` VARCHAR(255) NULL COMMENT '公告号',
  `notice_name` VARCHAR(255) NULL COMMENT '公告名称',
  `notice_type` VARCHAR(255) NULL COMMENT '公告类型',
  `notice_type_name` VARCHAR(255) NULL COMMENT '公告类型名称',
  `notice_date` DATETIME NULL COMMENT '公告日期',
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `title` TEXT NULL COMMENT '标题',
  `notice_content` TEXT NULL COMMENT '公告内容',
  `court_name` VARCHAR(255) NULL COMMENT '法院名称',
  `handle_level` VARCHAR(255) NULL COMMENT '处理等级',
  `handle_level_name` VARCHAR(255) NULL COMMENT '处理等级名称',
  `judge` VARCHAR(255) NULL COMMENT '法官',
  `judge_phone` VARCHAR(255) NULL COMMENT '法官电话',
  `mobile_phone` VARCHAR(255) NULL COMMENT '手机号',
  `plaintiff` VARCHAR(255) NULL COMMENT '原告',
  `party` VARCHAR(255) NULL COMMENT '当事人',
  `province` VARCHAR(255) NULL COMMENT '省份',
  `case_cause` VARCHAR(255) NULL COMMENT '案由',
  `notice_year` INT NULL COMMENT '公告年份',
  `publish_date` DATETIME NULL COMMENT '公告刊登日期',
  `publish_page_no` VARCHAR(255) NULL COMMENT '公告刊登版面页码',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标志',
  `original_url` TEXT NULL COMMENT '原始连接URL',
  `content_md5` VARCHAR(255) NULL COMMENT '公告内容的md5值',
  `is_hidden` VARCHAR(255) NULL COMMENT '是否不展示',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_notice_id` (`notice_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='法院公告';

-- 法院公告当事人：dwd_org_risk_court_announcement_list
CREATE TABLE IF NOT EXISTS `dwd_org_risk_court_announcement_list` (
  `notice_id` VARCHAR(255) NULL COMMENT '公告id；法院公告唯一标识id，关联法院公告表。；备注：法院公告唯一码',
  `party_identity` VARCHAR(255) NULL COMMENT '当事人身份',
  `party_type` VARCHAR(255) NULL COMMENT '当事人类型',
  `party_role_type` VARCHAR(255) NULL COMMENT '当事人角色类型',
  `related_person_name` VARCHAR(255) NULL COMMENT '相关人名称',
  `publish_date` DATETIME NULL COMMENT '公告刊登日期',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标志',
  `is_hidden` VARCHAR(255) NULL COMMENT '是否不展示',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_notice_id` (`notice_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='法院公告当事人';

-- 股权冻结：dwd_org_company_justice
CREATE TABLE IF NOT EXISTS `dwd_org_company_justice` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `judicial_assist_id` VARCHAR(255) NULL COMMENT '司法协助记录id；司法协助记录唯一标识id。；备注：司法协助记录唯一码',
  `executed_person` VARCHAR(255) NULL COMMENT '被执行人',
  `equity_amount` VARCHAR(255) NULL COMMENT '股权数额',
  `exec_court` VARCHAR(255) NULL COMMENT '执行法院',
  `exec_notice_no` VARCHAR(255) NULL COMMENT '执行通知书文号',
  `type_status` VARCHAR(255) NULL COMMENT '类型|状态',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标记',
  `status` VARCHAR(255) NULL COMMENT '状态',
  `executed_person_type` VARCHAR(255) NULL COMMENT '被执行人类型',
  `executed_company_id` VARCHAR(255) NULL COMMENT '被执行人的company_id',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_judicial_assist_id` (`judicial_assist_id`),
  KEY `idx_executed_company_id` (`executed_company_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='股权冻结';

-- 股权出质：dwd_org_company_pledge
CREATE TABLE IF NOT EXISTS `dwd_org_company_pledge` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `pledge_id` VARCHAR(255) NULL COMMENT '股权出质记录id；股权出质记录唯一标识id。；备注：股权出质记录唯一码',
  `reg_no` VARCHAR(255) NULL COMMENT '登记编号',
  `pledgor` VARCHAR(255) NULL COMMENT '出质人',
  `pledgor_id_no` VARCHAR(255) NULL COMMENT '出质人证件号码',
  `pledgee` VARCHAR(255) NULL COMMENT '质权人',
  `pledgee_id_no` VARCHAR(255) NULL COMMENT '质权人证件号码',
  `equity_amount` VARCHAR(255) NULL COMMENT '出质股权数额',
  `pledge_reg_date` DATETIME NULL COMMENT '股权出质设立登记日期',
  `status` VARCHAR(255) NULL COMMENT '状态',
  `public_date` DATETIME NULL COMMENT '公示日期',
  `cancel_date` DATETIME NULL COMMENT '注销日期',
  `cancel_reason` TEXT NULL COMMENT '注销原因',
  `invalid_date` DATETIME NULL COMMENT '失效时间',
  `invalid_reason` TEXT NULL COMMENT '失效原因',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标记',
  `status_code` VARCHAR(255) NULL COMMENT '状态代码',
  `province_abbr` VARCHAR(255) NULL COMMENT '省份简称',
  `pledgor_company_id` VARCHAR(255) NULL COMMENT '机构出质人的company_id',
  `pledgor_company_name` VARCHAR(255) NULL COMMENT '机构出质人名称',
  `pledgor_credit_code` VARCHAR(255) NULL COMMENT '机构出质人统一社会信用代码',
  `pledgor_type` VARCHAR(255) NULL COMMENT '出质人类型',
  `pledgee_company_id` VARCHAR(255) NULL COMMENT '机构质权人的company_id',
  `pledgee_company_name` VARCHAR(255) NULL COMMENT '机构质权人名称',
  `pledgee_credit_code` VARCHAR(255) NULL COMMENT '机构质权人统一社会信用代码',
  `pledgee_type` VARCHAR(255) NULL COMMENT '质权人类型',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`),
  KEY `idx_pledge_id` (`pledge_id`),
  KEY `idx_pledgor_company_id` (`pledgor_company_id`),
  KEY `idx_pledgor_credit_code` (`pledgor_credit_code`),
  KEY `idx_pledgee_company_id` (`pledgee_company_id`),
  KEY `idx_pledgee_credit_code` (`pledgee_credit_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='股权出质';

-- 终本案件：dwd_org_risk_zhongben
CREATE TABLE IF NOT EXISTS `dwd_org_risk_zhongben` (
  `official_id` VARCHAR(255) NULL COMMENT '官网id；备注：终本案件记录唯一码',
  `executed_person_name` VARCHAR(255) NULL COMMENT '被执行人姓名名称',
  `gender` VARCHAR(255) NULL COMMENT '性别',
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `executed_person_type` VARCHAR(255) NULL COMMENT '被执行人类型',
  `id_no` VARCHAR(255) NULL COMMENT '证件号码',
  `exec_court` VARCHAR(255) NULL COMMENT '执行法院',
  `filing_date` DATETIME NULL COMMENT '立案日期',
  `termination_date` DATETIME NULL COMMENT '终本日期',
  `address` TEXT NULL COMMENT '地址',
  `exec_target_amount` DECIMAL(20,2) NULL COMMENT '执行标的金额',
  `unfulfilled_amount` DECIMAL(20,2) NULL COMMENT '未履行标的金额',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `data_use_flag` VARCHAR(255) NULL COMMENT '数据使用标记',
  `is_history` VARCHAR(255) NULL COMMENT '是否是历史数据',
  `is_hidden` VARCHAR(255) NULL COMMENT '是否不展示',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_official_id` (`official_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='终本案件';

-- 动产抵押：dwd_org_company_chattel
CREATE TABLE IF NOT EXISTS `dwd_org_company_chattel` (
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `reg_no` VARCHAR(255) NULL COMMENT '登记编号',
  `reg_date` DATETIME NULL COMMENT '登记日期',
  `reg_org` VARCHAR(255) NULL COMMENT '登记机关',
  `guarantee_type` VARCHAR(255) NULL COMMENT '被担保债权种类',
  `guarantee_amount` DECIMAL(20,2) NULL COMMENT '被担保债权数额',
  `guarantee_scope` TEXT NULL COMMENT '担保范围',
  `public_date` DATETIME NULL COMMENT '公示日期',
  `debt_term` VARCHAR(255) NULL COMMENT '债务人履行债务的期限',
  `debt_remark` TEXT NULL COMMENT '主债权信息备注',
  `status` VARCHAR(255) NULL COMMENT '状态',
  `cancel_date` DATETIME NULL COMMENT '注销日期',
  `cancel_reason` TEXT NULL COMMENT '注销原因',
  `status_code` VARCHAR(255) NULL COMMENT '状态代码',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标记',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='动产抵押';

-- 司法拍卖：dwd_org_tb_judicial_sale
CREATE TABLE IF NOT EXISTS `dwd_org_tb_judicial_sale` (
  `notice_name` TEXT NULL COMMENT '公告名',
  `asset_disposal_unit` VARCHAR(255) NULL COMMENT '资产处置单位',
  `notice_time` DATETIME NULL COMMENT '公告时间',
  `notice_id` VARCHAR(255) NULL COMMENT '公告id；司法拍卖公告唯一标识id。；备注：司法拍卖记录唯一码',
  `source_website` VARCHAR(255) NULL COMMENT '来源网站',
  `notice_content_path` TEXT NULL COMMENT '公告内容存储路径',
  `auction_start_date` DATETIME NULL COMMENT '拍卖开始日期',
  `auction_end_date` DATETIME NULL COMMENT '拍卖截止日期',
  `original_link` TEXT NULL COMMENT '原始链接',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标志',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_notice_id` (`notice_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='司法拍卖';

-- 司法拍卖当事人：dwd_org_tb_judicial_sale_info_company
CREATE TABLE IF NOT EXISTS `dwd_org_tb_judicial_sale_info_company` (
  `notice_id` VARCHAR(255) NULL COMMENT '公告id；司法拍卖公告唯一标识id，关联司法拍卖表。；备注：司法拍卖公告唯一码',
  `related_company` VARCHAR(255) NULL COMMENT '相关公司',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `use_flag` VARCHAR(255) NULL COMMENT '使用标记',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_notice_id` (`notice_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='司法拍卖当事人';

-- 破产案件：dwd_org_bankruptcy_public_cases
CREATE TABLE IF NOT EXISTS `dwd_org_bankruptcy_public_cases` (
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `case_type` VARCHAR(255) NULL COMMENT '案件类型',
  `handling_court` VARCHAR(255) NULL COMMENT '经办法院',
  `applicant_info` TEXT NULL COMMENT '申请人信息',
  `respondent_info` TEXT NULL COMMENT '被申请人信息',
  `admin_org` VARCHAR(255) NULL COMMENT '管理人机构',
  `admin_org_id` VARCHAR(255) NULL COMMENT '管理人机构id',
  `admin_principal` VARCHAR(255) NULL COMMENT '管理人主要负责人',
  `public_date` DATETIME NULL COMMENT '公开时间',
  `link` TEXT NULL COMMENT '链接',
  `is_deleted` VARCHAR(255) NULL COMMENT '是否删除',
  `history_status` VARCHAR(255) NULL COMMENT '历史状态',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_admin_org_id` (`admin_org_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='破产案件';

-- 破产案件当事人：dwd_org_bankruptcy_public_cases_list
CREATE TABLE IF NOT EXISTS `dwd_org_bankruptcy_public_cases_list` (
  `bankruptcy_party_id` VARCHAR(255) NULL COMMENT '唯一索引id；破产案件当事人记录唯一标识id。；备注：破产案件当事人记录唯一码',
  `case_no` VARCHAR(255) NULL COMMENT '案号',
  `related_person_name` VARCHAR(255) NULL COMMENT '相关人名称',
  `party_role_type` VARCHAR(255) NULL COMMENT '当事人角色类型',
  `party_type` VARCHAR(255) NULL COMMENT '当事人类型',
  `org_id` VARCHAR(255) NULL COMMENT '机构id；备注：机构的唯一码',
  `name_cn` VARCHAR(255) NULL COMMENT '机构名称',
  `external_id` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `public_date` DATETIME NULL COMMENT '公开时间',
  `is_deleted` VARCHAR(255) NULL COMMENT '是否删除',
  `data_source` VARCHAR(255) NULL COMMENT '数据来源',
  `created_time` DATETIME NULL COMMENT '创建时间；备注：-',
  `updated_time` DATETIME NULL COMMENT '更新时间；备注：-',
  KEY `idx_bankruptcy_party_id` (`bankruptcy_party_id`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_external_id` (`external_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='破产案件当事人';

SET FOREIGN_KEY_CHECKS = 1;

-- 建表后检查：
-- USE `gkx_element`;
-- SHOW TABLES;