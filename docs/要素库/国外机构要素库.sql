-- 国外机构要素库建表 SQL
-- 目标库：gkx_element
-- 说明：根据《国外机构要素库.xlsx》生成，只创建表结构，不读取或修改 gkx_local 数据。

CREATE DATABASE IF NOT EXISTS `gkx_element` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `gkx_element`;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 海外机构基本信息：dwd_forg_base_info
CREATE TABLE IF NOT EXISTS `dwd_forg_base_info` (
  `org_id` VARCHAR(255) NOT NULL COMMENT '机构id',
  `name_en` VARCHAR(255) NOT NULL COMMENT '机构名称',
  `name_alias` VARCHAR(255) NULL COMMENT '机构本地名称；当地语种企业名称',
  `country_code` VARCHAR(255) NULL COMMENT '国家代码',
  `country` VARCHAR(255) NULL COMMENT '国家',
  `external_id` VARCHAR(255) NULL COMMENT '当地官方唯一注册码',
  `city` VARCHAR(255) NULL COMMENT '所在城市',
  `address` TEXT NULL COMMENT '公司地址',
  `postal_code` VARCHAR(255) NULL COMMENT '邮政编码（无数据）',
  `phone` VARCHAR(255) NULL COMMENT '联系电话',
  `email` VARCHAR(255) NULL COMMENT '电子邮箱',
  `company_type` VARCHAR(255) NULL COMMENT '企业类型',
  `registration_org` VARCHAR(255) NULL COMMENT '注册机构（无数据）',
  `incorporation_year` INT NULL COMMENT '成立年份',
  `incorporation_date` DATE NULL COMMENT '成立日期/注册日期/核准日期',
  `listing_status` VARCHAR(255) NULL COMMENT '上市状态',
  `registered_capital_value` DECIMAL(20,2) NULL COMMENT '注册资本',
  `registered_capital_currency_code` VARCHAR(255) NULL COMMENT '注册资本货币代码',
  `industry_class` VARCHAR(255) NULL COMMENT '公司行业分类',
  `industry_type` VARCHAR(255) NULL COMMENT '行业分类标准（新增字段）'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='海外机构基本信息';

-- 海外机构股东股权关联信息：dwd_forg_shareholder_info
CREATE TABLE IF NOT EXISTS `dwd_forg_shareholder_info` (
  `org_id` VARCHAR(255) NOT NULL COMMENT '机构id',
  `owners_name` VARCHAR(255) NULL COMMENT '股东名称',
  `ownership_percentage` DECIMAL(20,2) NULL COMMENT '股权占比(%)',
  `owners_country_code` VARCHAR(255) NULL COMMENT '股东所在国家代码',
  `owners_country` VARCHAR(255) NULL COMMENT '股东所在国家'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='海外机构股东股权关联信息';

-- 海外机构子公司股权关联信息：dwd_forg_subsidiary_info
CREATE TABLE IF NOT EXISTS `dwd_forg_subsidiary_info` (
  `org_id` VARCHAR(255) NOT NULL COMMENT '机构id',
  `affiliate` VARCHAR(255) NULL COMMENT '子公司id',
  `affiliates_name` VARCHAR(255) NULL COMMENT '子公司名称',
  `affiliates_country_code` VARCHAR(255) NULL COMMENT '子公司国家代码',
  `affiliates_country` VARCHAR(255) NULL COMMENT '子公司国家',
  `affiliates_company_id` VARCHAR(255) NULL COMMENT '子公司唯一注册码'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='海外机构子公司股权关联信息';

-- 海外机构高管信息：dwd_forg_executive_info
CREATE TABLE IF NOT EXISTS `dwd_forg_executive_info` (
  `org_id` VARCHAR(255) NOT NULL COMMENT '机构id',
  `executives_name` VARCHAR(255) NULL COMMENT '高管姓名',
  `executives_position` VARCHAR(255) NULL COMMENT '职位名称',
  `dm_birthdate` DATE NULL COMMENT '高管出生日期(新增字段)',
  `dm_nationalities` VARCHAR(255) NULL COMMENT '高管国籍(新增字段)',
  `dm_biography` VARCHAR(255) NULL COMMENT '高管履历(新增字段)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='海外机构高管信息';

-- 海外机构公司经营信息：dwd_forg_product_info
CREATE TABLE IF NOT EXISTS `dwd_forg_product_info` (
  `org_id` VARCHAR(255) NOT NULL COMMENT '机构id',
  `description` VARCHAR(255) NULL COMMENT '业务描述',
  `main_products` VARCHAR(255) NULL COMMENT '主要产品'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='海外机构公司经营信息';

-- 海外机构受益人信息（新增表）：dwd_forg_beneficiary_info
CREATE TABLE IF NOT EXISTS `dwd_forg_beneficiary_info` (
  `org_id` VARCHAR(255) NOT NULL COMMENT '机构id',
  `bo_name` VARCHAR(255) NULL COMMENT '受益人名称',
  `bo_gender` VARCHAR(255) NULL COMMENT '受益人性别',
  `bo_birthdate` DATE NULL COMMENT '受益人出生日期',
  `bo_country_code` VARCHAR(255) NULL COMMENT '受益人所在国家代码',
  `path` VARCHAR(255) NULL COMMENT '受益人关系路径',
  `bo_manager` VARCHAR(255) NULL COMMENT '受益人是否同时是管理层',
  `total_percent` DECIMAL(20,2) NULL COMMENT '总持股比例',
  `direct_percent` DECIMAL(20,2) NULL COMMENT '直接持股比例',
  `indirect_percent` DECIMAL(20,2) NULL COMMENT '间接持股比例'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='海外机构受益人信息（新增表）';

-- 海外机构实控人信息（新增表）：dwd_forg_act_contro_info
CREATE TABLE IF NOT EXISTS `dwd_forg_act_contro_info` (
  `org_id` VARCHAR(255) NOT NULL COMMENT '机构id',
  `country_code` VARCHAR(255) NULL COMMENT '企业国家代码',
  `entity_eid` VARCHAR(255) NULL COMMENT '实控人ID',
  `entity_name` VARCHAR(255) NULL COMMENT '实控人名称',
  `entity_type` VARCHAR(255) NULL COMMENT '实控人类型',
  `entity_country_code` VARCHAR(255) NULL COMMENT '实控人国家代码',
  `direct_pct` VARCHAR(255) NULL COMMENT '直接持股比例',
  `total_pct` VARCHAR(255) NULL COMMENT '总持股比例',
  `direct_pct_num` DECIMAL(20,2) NULL COMMENT '直接持股比例数值',
  `total_pct_num` DECIMAL(20,2) NULL COMMENT '总持股比例数值',
  `path` TEXT NULL COMMENT '路径'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='海外机构实控人信息（新增表）';

-- 海外上市企业财务信息：dwd_forg_stock_fin_info
CREATE TABLE IF NOT EXISTS `dwd_forg_stock_fin_info` (
  `org_id` VARCHAR(255) NOT NULL COMMENT '机构id',
  `occur_period` DATE NULL COMMENT '报告期',
  `total_assets` DECIMAL(20,2) NULL COMMENT '资产总额',
  `fixed_assets` DECIMAL(20,2) NULL COMMENT '固定资产总额',
  `total_liabilities` DECIMAL(20,2) NULL COMMENT '负债总额',
  `operating_revenue` DECIMAL(20,2) NULL COMMENT '营业收入',
  `main_business_revenue` DECIMAL(20,2) NULL COMMENT '主营业务收入；商品及服务收入',
  `total_profit` DECIMAL(20,2) NULL COMMENT '利润总额；税前利润',
  `pure_profit` DECIMAL(20,2) NULL COMMENT '净利润；税后净利润',
  `total_tax_paid` DECIMAL(20,2) NULL COMMENT '企业所得税；所得税',
  `oper_cash_flow` DECIMAL(20,2) NULL COMMENT '经营活动现金流；经营活动产生的现金流量净额',
  `owners_equity` DECIMAL(20,2) NULL COMMENT '所有者权益合计；股东权益合计',
  `employees_number` DECIMAL(20,2) NULL COMMENT '从业人数；员工人数',
  `research_development_amount` DECIMAL(20,2) NULL COMMENT '研发投入金额；研发费用一费用化及资本化一合计一补充披露',
  `research_development_employees_number` DECIMAL(20,2) NULL COMMENT '研发人员数（无数据）'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='海外上市企业财务信息';

SET FOREIGN_KEY_CHECKS = 1;