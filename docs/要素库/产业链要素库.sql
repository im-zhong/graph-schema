-- 产业链要素库建表 SQL
-- 来源：产业链要素库.xlsx
-- 目标库：gkx_element
-- 说明：Excel 表头“中文表名/英文表名”两列内容似乎顺序相反，本 SQL 按实际内容处理：第二列为英文表名，第三列为中文表名。
-- 说明：原表没有明确“是否主键”列，因此本 SQL 按“是否索引=是”创建普通索引，未强行设置主键。

CREATE DATABASE IF NOT EXISTS `gkx_element`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE `gkx_element`;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE IF NOT EXISTS `dwd_industry_chain_info` (
  `chain_code` VARCHAR(255) NOT NULL COMMENT '产业链代码；产业链唯一id，用于关联其它表。',
  `chain_name` VARCHAR(255) NOT NULL COMMENT '产业链名称',
  `node_id` VARCHAR(255) NOT NULL COMMENT '节点代码；产业链节点唯一id，用于关联其它表。',
  `node_name` VARCHAR(255) NOT NULL COMMENT '节点名称',
  `node_type` BIGINT NOT NULL COMMENT '节点类型；1-大类节点：为构建图谱结构设置的虚拟节点，不直接关联企业，可通过其下属业务节点间接关联企业。 2-业务节点：具备实际业务含义的节点，在数据处理环节直接关联企业。 3 展示节点：与产业链相关性极弱，仅做图谱关系展示，不关联企业。；值域：1,2，3',
  `level` BIGINT NOT NULL COMMENT '节点层级；产业链节点分类层级中，节点所处层级。；值域：1,2,3,4,5',
  `node_seq` BIGINT NULL COMMENT '节点序号；同一父级节点下的子节点排序参考值。；值域：1至20',
  `parent_id` VARCHAR(255) NULL COMMENT '父级节点代码；产业链节点唯一id，用于关联其它表。',
  `parent_name` VARCHAR(255) NULL COMMENT '父级节点名称',
  `node_imp_level` BIGINT NULL COMMENT '节点重要性等级；产业链节点在整个产业链体系中重要性。1为重要性最高，5为重要性最低。仅适用于节点类型为2的业务节点。；值域：1,2,3,4,5',
  `downstream_link_code` VARCHAR(255) NULL COMMENT '下游节点代码；产业链节点唯一id，用于关联其它表。',
  `node_stage` BIGINT NULL COMMENT '节点环节；适用于上中下游型产业链，1-上游，2-中游，3-下游。；值域：1,2,3',
  `node_path` TEXT NULL COMMENT '节点路径',
  `data_source` VARCHAR(255) NOT NULL COMMENT '数据来源',
  `created_time` DATETIME NOT NULL COMMENT '创建时间',
  `updated_time` DATETIME NOT NULL COMMENT '更新时间',
  KEY `idx_chain_code` (`chain_code`),
  KEY `idx_node_id` (`node_id`),
  KEY `idx_node_imp_level` (`node_imp_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='产业链图谱';

CREATE TABLE IF NOT EXISTS `dwd_org_industry_chain_dtl` (
  `chain_code` VARCHAR(255) NOT NULL COMMENT '产业链代码；产业链唯一id，用于关联其它表。',
  `chain_name` VARCHAR(255) NOT NULL COMMENT '产业链名称',
  `node_id` VARCHAR(255) NOT NULL COMMENT '节点代码；产业链节点唯一id，用于关联其它表。',
  `node_name` VARCHAR(255) NOT NULL COMMENT '节点名称',
  `antitypic` VARCHAR(255) NOT NULL COMMENT '企业id；企业身份唯一id，用于关联其它表。',
  `credit_code` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `chain_score` DECIMAL(20,2) NULL COMMENT '产业链评分',
  `data_source` VARCHAR(255) NOT NULL COMMENT '数据来源',
  `created_time` DATETIME NOT NULL COMMENT '创建时间',
  `updated_time` DATETIME NOT NULL COMMENT '更新时间',
  KEY `idx_chain_code` (`chain_code`),
  KEY `idx_node_id` (`node_id`),
  KEY `idx_antitypic` (`antitypic`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='产业关联企业信息';

CREATE TABLE IF NOT EXISTS `dwd_org_industry_chain_prod_dtl` (
  `chain_code` VARCHAR(255) NOT NULL COMMENT '产业链代码；产业链唯一id，用于关联其它表。',
  `chain_name` VARCHAR(255) NOT NULL COMMENT '产业链名称',
  `antitypic` VARCHAR(255) NOT NULL COMMENT '企业id；企业身份唯一id，用于关联其它表。',
  `company_name` VARCHAR(500) NULL COMMENT '企业名称',
  `credit_code` VARCHAR(255) NULL COMMENT '统一社会信用代码',
  `tech_product` VARCHAR(255) NOT NULL COMMENT '主营产品名称',
  `tech_product_seq` BIGINT NULL COMMENT '主营产品排序',
  `data_source` VARCHAR(255) NOT NULL COMMENT '数据来源',
  `created_time` DATETIME NOT NULL COMMENT '创建时间',
  `updated_time` DATETIME NOT NULL COMMENT '更新时间',
  KEY `idx_chain_code` (`chain_code`),
  KEY `idx_antitypic` (`antitypic`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='产业链企业关联产品信息';

CREATE TABLE IF NOT EXISTS `dwd_industry_chain_news_info` (
  `chain_code` VARCHAR(255) NOT NULL COMMENT '产业链代码；产业链唯一id，用于关联其它表。',
  `chain_name` VARCHAR(255) NOT NULL COMMENT '产业链名称',
  `news_id` VARCHAR(255) NOT NULL COMMENT '资讯id；资讯唯一id',
  `title` VARCHAR(255) NULL COMMENT '标题',
  `relaese_date` DATE NULL COMMENT '发布时间',
  `summary` TEXT NULL COMMENT '摘要',
  `source` VARCHAR(255) NULL COMMENT '来源',
  `data_source` VARCHAR(255) NOT NULL COMMENT '数据来源',
  `created_time` DATETIME NOT NULL COMMENT '创建时间',
  `updated_time` DATETIME NOT NULL COMMENT '更新时间',
  KEY `idx_chain_code` (`chain_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='产业动态资讯';

SET FOREIGN_KEY_CHECKS = 1;