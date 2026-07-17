-- 国内政策要素库建表脚本
-- 目标库：gkx_element
-- 来源：用户上传的《国内政策要素库.xlsx》
-- 说明：本脚本只创建表结构，不读取、不修改 gkx_local 数据。
-- 注意：Excel 中 datatype、docstatus 标注为数字型，但样例是中文文本；为降低后续迁移失败风险，脚本按 VARCHAR(32) 创建。

CREATE DATABASE IF NOT EXISTS `gkx_element`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE `gkx_element`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- =========================================================
-- 1. 国内政策信息表：dws_zck_policy
-- =========================================================
CREATE TABLE IF NOT EXISTS `dws_zck_policy` (
  `id` VARCHAR(255) NOT NULL COMMENT '唯一ID',
  `datatype` VARCHAR(32) NULL COMMENT '数据类型（政策/解读）；字段中文名称：数据类型；注：Excel 标注为数字型，但样例为中文文本，建表时按 VARCHAR 保存以便迁移兼容。',
  `docstatus` VARCHAR(32) NULL COMMENT '政策的发布状态（20-已发布，30-已撤销）；字段中文名称：状态（20-已发布，30-已撤销）；注：Excel 标注为数字型，但样例为中文文本，建表时按 VARCHAR 保存以便迁移兼容。',
  `title` VARCHAR(1000) NULL COMMENT '标题（纯文本）',
  `titlena` VARCHAR(1000) NULL COMMENT '标题（富文本）',
  `content` LONGTEXT NULL COMMENT '内容（纯文本）',
  `contentNa` LONGTEXT NULL COMMENT '内容（富文本）',
  `url` VARCHAR(1000) NULL COMMENT '原文链接地址',
  `issueno` VARCHAR(255) NULL COMMENT '发文字号',
  `indexno` VARCHAR(255) NULL COMMENT '索引号',
  `sitename` VARCHAR(255) NULL COMMENT '站点名称',
  `crtime` DATE NULL COMMENT '成文日期；值域：格式：2023-11-09',
  `pubtime` DATE NULL COMMENT '发文日期（发布日期）；值域：格式：2023-11-09',
  `pubyear` VARCHAR(4) NULL COMMENT '发布年份',
  `area` VARCHAR(255) NULL COMMENT '发布单位的所属地区；字段中文名称：地区',
  `policylevel` VARCHAR(255) NULL COMMENT '政策层级（国家级/省级/市级/区县级）；字段中文名称：政策层级；值域：国家级、省级、市级、区县级',
  `region` VARCHAR(255) NULL COMMENT '政策地区',
  `attachments` LONGTEXT NULL COMMENT '政策附件文件的链接；字段中文名称：附件信息',
  `keywords` VARCHAR(1000) NULL COMMENT '政策内容关键词；字段中文名称：关键词',
  `abs` LONGTEXT NULL COMMENT '正文摘要；字段中文名称：摘要',
  `maelements` LONGTEXT NULL COMMENT '对政策背景、指导思想等政策内容进行标准化拆解与提炼；字段中文名称：政策主旨要素',
  `ma_keypoints` LONGTEXT NULL COMMENT '从政策全文中摘录、提炼章节标题、工作原则、发展现状、重点任务、细分产业、问题研判等内容。；字段中文名称：政策要点',
  `allfactors` LONGTEXT NULL COMMENT '含扶持分类、扶持门槛扶持力度。目的是提取政策中各类扶持、补助、优惠、激励类内容需满足的条件和对应的扶持信息；字段中文名称：政策扶持要素',
  `complextaginfojson` LONGTEXT NULL COMMENT '政策所有的标签（json格式）；字段中文名称：标签集',
  `pedigree` LONGTEXT NULL COMMENT '政策的上位政策和下位政策；字段中文名称：政策谱系',
  `ma_contenttypenew` VARCHAR(255) NULL COMMENT '用于区分政策文件的性质、发文类别、公文体裁，是政务数据基础分类字段；字段中文名称：文件类型；值域：纲要、规划、发展愿景、行动计划、实施方案、工作方案、指导意见、若干措施、实施细则、扶持计划、规定、法律法规、条例 、管理办法、要求、申报指南、 项目征集、资质认定、揭榜挂帅 、批复公示、通知公告、征求意见稿、决定、函',
  `pubdeptname` VARCHAR(255) NULL COMMENT '发布单位名称',
  `topic_type` VARCHAR(255) NULL COMMENT '政策主题分类；字段中文名称：主题分类',
  `expiration_date` DATE NULL COMMENT '失效日期',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci
  COMMENT='国内政策信息表';

SET FOREIGN_KEY_CHECKS = 1;

-- 建表后可执行以下检查：
-- USE gkx_element;
-- SHOW TABLES LIKE 'dws_zck_policy';
-- DESC dws_zck_policy;