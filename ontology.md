# 本体设计 (Ontology Schema)

> 设计原则：先设计本体（实体类型 / 关系类型 / 属性），再把 `gkx_element` 中的 SQL 表映射进图。
> 不做“SQL 表 → 图 Tag”的直接转换；关系必须显式建模为边。
> 源数据来自 `docs/要素库/*.sql`（13 个要素库，覆盖论文、学者、机构、专利、项目、政策、报告、产业链）。

## 1. 命名约定

| 对象 | 约定 | 示例 |
|------|------|------|
| Space | snake_case | `gkx_graph` |
| Tag | PascalCase | `Paper`, `Organization` |
| Edge | UPPER_SNAKE_CASE | `AUTHORED_BY`, `CITES` |
| VID | `{type}_{id}` | `paper_123`, `person_456`, `org_XY999` |
| 属性 | snake_case | `title_en`, `publication_year` |

## 2. 实体类型 (Tags)

| Tag | 来源 SQL 表 | VID 格式 | 说明 |
|-----|------------|---------|------|
| `Paper` | `dwd_zh_paper`, `dwd_en_paper` | `paper_{id}` | 中/外文论文。语言、标题、摘要、DOI、年份、卷期页等。 |
| `Person` | `dwd_scholar`, `dwd_zh_paper_author`, `dwd_en_paper_author` | `person_{author_id}` / `person_{scholar_id}` | 学者与论文作者统一为 Person。scholar_id 与 author_id 不一定一致，分别生成 VID。 |
| `Organization` | `dwd_org_reg_info`, `dwd_org_hels_info`, `dwd_forg_base_info` | `org_{org_id}` | 国内机构、高校/科研机构、海外机构统一为 Organization。 |
| `Journal` | `dwd_zh_journal`, `dwd_en_journal` | `journal_{journal_id}` | 期刊/会议/预印本载体。 |
| `Patent` | `dwd_patent` | `patent_{patent_id}` | 全球专利。 |
| `Project` | `dwd_zh_project`, `dwd_en_project` | `project_{id}` | 国内/国外项目。 |
| `Policy` | `dws_zck_policy`, `dwd_zck_intl_policy` | `policy_{id}` / `policy_{recordId}` | 国内/国外政策。 |
| `Report` | `dwd_zh_report`, `dwd_en_report` | `report_{report_id}` | 中/外文科技报告。 |
| `IndustryChain` | `dwd_industry_chain_info` | `chain_{chain_code}` | 产业链。 |
| `IndustryNode` | `dwd_industry_chain_info` | `node_{node_id}` | 产业链节点（大类/业务/展示节点）。 |
| `Product` | `dwd_org_industry_chain_prod_dtl.tech_product` | `product_{md5(name)}` | 主营产品 / 技术产品。 |
| `Keyword` | 各库 keywords / keywords_cn / keywords_en | `keyword_{md5(normalized)}` | 跨库关键词，做实体以支持主题聚合。 |
| `News` | `dwd_org_important_news_info`, `dwd_industry_chain_news_info` | `news_{news_id}` | 机构重点资讯、产业动态资讯。 |
| `Event` | 见 §4 | `event_{table}_{record_id}` | 机构相关事件（风险/司法/融资/招投标/招聘/工商变更等）的统一超类型。 |

## 3. 关系类型 (Edges)

### 3.1 论文—人—机构—期刊

| Edge | 方向 | 属性 | 来源 |
|------|------|------|------|
| `AUTHORED_BY` | Paper → Person | `author_order`, `is_corresponding` | `dwd_zh_paper_author`, `dwd_en_paper_author` |
| `AFFILIATED_WITH` | Person → Organization | `affiliation_name`, `source` | 论文作者 affiliation_name、学者 scholar_org_name |
| `PUBLISHED_IN` | Paper → Journal | `volume`, `issue`, `start_page`, `end_page`, `publication_year` | `dwd_zh_paper`/`dwd_en_paper` + journal 表 |
| `CITES` | Paper → Paper | `reference_identifier` | `dwd_zh_paper_reference`, `dwd_en_paper_reference` |
| `CITED_BY` | Paper → Paper | `citation_identifier` | `dwd_zh_paper_citation`, `dwd_en_paper_citation` |
| `RELATED_TO` | Paper → Paper | — | `dwd_zh_paper_related`, `dwd_en_paper_related` |
| `COAUTHOR_WITH` | Person → Person | `co_paper_count` | `dwd_scholar_coauthor` |
| `FUNDED_BY` | Project → Organization | `funded_amount`, `fund_category` | `dwd_zh_project.funded_institution`, `dwd_en_project.funded_institution` |

### 3.2 项目—论文—专利

| Edge | 方向 | 属性 | 来源 |
|------|------|------|------|
| `OUTPUT_OF` | Paper → Project | — | `dwd_rel_project_paper` |
| `OUTPUT_OF` | Patent → Project | — | `dwd_rel_project_patent` |
| `LEADS` | Project → Person | — | `project_host` |
| `HAS_PARTICIPANT` | Project → Person | — | `participants` (JSON) |
| `PARTICIPATES_IN` | Organization → Project | — | `participating_institution` (JSON) |

### 3.3 专利

| Edge | 方向 | 属性 | 来源 |
|------|------|------|------|
| `INVENTED_BY` | Patent → Person | `sequence` | `dwd_patent.inventors` (JSON) |
| `APPLIED_BY` | Patent → Organization | `role`(applicant/assignee), `sequence` | `dwd_patent.applicants` / `assignees` (JSON) |
| `CITES` | Patent → Patent | `publication_number` | `dwd_patent.patent_citations` (JSON) |
| `CITED_BY` | Patent → Patent | — | `dwd_patent.cited_by` (JSON) |

### 3.4 产业链

| Edge | 方向 | 属性 | 来源 |
|------|------|------|------|
| `HAS_NODE` | IndustryChain → IndustryNode | — | `dwd_industry_chain_info` |
| `CHILD_OF` | IndustryNode → IndustryNode | — | `parent_id` |
| `DOWNSTREAM_OF` | IndustryNode → IndustryNode | — | `downstream_link_code` |
| `BELONGS_TO_NODE` | Organization → IndustryNode | `chain_score` | `dwd_org_industry_chain_dtl` |
| `PRODUCES` | Organization → Product | `tech_product_seq` | `dwd_org_industry_chain_prod_dtl` |
| `COVERS_CHAIN` | News → IndustryChain | — | `dwd_industry_chain_news_info` |

### 3.5 机构—机构 / 机构—人（股权与治理）

| Edge | 方向 | 属性 | 来源 |
|------|------|------|------|
| `SHAREHOLDER_OF` | Organization → Organization / Person | `ownership_percentage` | `dwd_org_shareholder_info`, `dwd_forg_shareholder_info` |
| `INVESTS_IN` | Organization → Organization | `investment_amount`, `investment_ratio` | `dwd_org_invest_info` |
| `ACQUIRES` | Organization → Organization | `ma_amount`, `currency_code` | `dwd_org_merger_acquisition_info` |
| `SUBSIDIARY_OF` | Organization → Organization | — | `dwd_forg_subsidiary_info` |
| `EXECUTIVE_OF` | Person → Organization | `position` | `dwd_org_executive_info`, `dwd_forg_executive_info` |
| `LEGAL_REP_OF` | Person → Organization | — | `dwd_org_reg_info.lerep` |
| `BENEFICIAL_OWNER_OF` | Person → Organization | `direct_percent`, `indirect_percent`, `total_percent` | `dwd_forg_beneficiary_info` |
| `ACTUAL_CONTROLLER_OF` | Person → Organization | `direct_pct`, `total_pct` | `dwd_forg_act_contro_info` |
| `HAS_NEWS` | Organization → News | — | `dwd_org_important_news_info` |

### 3.6 政策 / 报告

| Edge | 方向 | 属性 | 来源 |
|------|------|------|------|
| `ISSUED_BY` | Policy → Organization | — | `dws_zck_policy.pubdeptname` |
| `PARENT_POLICY` | Policy → Policy | — | `dws_zck_policy.pedigree`（上位/下位政策） |
| `REPORTED_BY` | Report → Organization | — | `dwd_zh_report.organization` / `source_org` |

### 3.7 跨域主题

| Edge | 方向 | 属性 | 来源 |
|------|------|------|------|
| `HAS_KEYWORD` | Paper/Patent/Project/Policy/Report → Keyword | — | 各库 keywords 字段 |

## 4. Event 超类型映射

机构相关的事件型 SQL 表（风险、司法、融资、招投标、招聘、工商变更、股权出质/冻结等）不逐表建 Tag，统一为 `Event` 顶点，用 `event_type` 区分，并通过 `INVOLVED_IN` 边挂到 Organization（必要时多角色多边）。

| event_type | 来源表 |
|-----------|--------|
| `abnormal` | `dwd_org_company_abnormal` |
| `punish` | `dwd_org_company_punish` |
| `illegal` | `dwd_org_company_illegal` |
| `tax_punish` | `dwd_org_risk_tax_punish` |
| `judicial_case` | `dwd_org_opt_judicial_case` |
| `shixin` | `dwd_org_risk_shixin` |
| `zhixing` | `dwd_org_risk_zhixing` |
| `xianxiao` | `dwd_org_risk_xianxiao` |
| `lawsuit` | `dwd_org_risk_lawsuit` |
| `court_filed_case` | `dwd_org_risk_court_filed_case` |
| `court_notice` | `dwd_org_risk_court_notice` |
| `court_announcement` | `dwd_org_risk_court_announcement` |
| `pledge` | `dwd_org_company_pledge` |
| `chattel` | `dwd_org_company_chattel` |
| `equity_freeze` | `dwd_org_company_justice` |
| `judicial_sale` | `dwd_org_tb_judicial_sale` |
| `bankruptcy` | `dwd_org_bankruptcy_public_cases` |
| `change_record` | `dwd_org_changerecord_info` |
| `recruit` | `dwd_org_recruit_info` |
| `financing` | `dwd_org_financing_info` |
| `bid` | `dwd_org_bid_info`（tender + winner 两条 INVOLVED_IN 边） |
| `news` | `dwd_org_important_news_info` |

## 5. 溯源与血缘 (Provenance & Lineage)

图谱需支持双向溯源：**正向**（图节点 → 源系统/源表/源记录/批次）与**反向**（源表 → 图中所有节点），并贯穿三层架构 `gkx_local`(贴源) → `gkx_element`(要素库) → `gkx_graph`(图谱)。

### 5.1 标准溯源属性块

每个业务 Tag 末尾统一附加 7 字段溯源块：

| 属性 | 含义 | 取值来源 |
|------|------|---------|
| `source_system` | 源系统 | `gkx_local` / `gkx_element` / `external` |
| `source_table` | 源表名 | SQL 表的 `data_source` / `db_source` 字段，缺省取表名本身 |
| `source_record_id` | 源记录主键 | SQL 表主键（`id`/`patent_id`/`logic_id`/`recordId`…） |
| `source_url` | 原文链接 | `source_url` / `paper_url` / `url` / `original_link` |
| `ingest_batch` | 入图批次号 | ETL 运行 id（如 `BATCH_20260716_01`） |
| `ingest_time` | 入图时间 | ETL 执行时间 |
| `source_update_time` | 源记录更新时间 | SQL 表 `updated_time` / `update_time` |

> 注：原散落的 `data_source`/`db_source`/`created_time`/`updated_time` 字段统一并入此块，不再单列。

### 5.2 边级溯源

**边的溯源 ≠ 端点的溯源。** 一条 `AUTHORED_BY` 边来自 `dwd_zh_paper_author`，而其端点 Paper 来自 `dwd_zh_paper`、Person 可能来自 `dwd_scholar`。因此每条边附加 4 字段溯源块：

`source_table`、`source_record_id`（关系表逻辑主键 `logic_id` 等）、`ingest_batch`、`ingest_time`。

### 5.3 DataSource 顶点与溯源边

为支撑反向查询与跨层血缘，增设：

| Tag/Edge | 说明 |
|----------|------|
| `DataSource` | 每张源表一个顶点，VID `ds_{source_table}`，含 `tier`(raw/element)、`library`、`table_cn_name` |
| `SOURCED_FROM` | 实体 → DataSource；属性 `source_record_id`/`ingest_batch`/`ingest_time` |
| `DERIVED_FROM` | DataSource → DataSource；跨层血缘（`gkx_local.t_xxx` → `gkx_element.dwd_xxx`），属性 `transform` |

### 5.4 典型溯源查询

- **节点 → 源**：`FETCH PROP ON Paper "paper_123" YIELD Paper.source_table, Paper.source_record_id;`
- **源表 → 节点**：`MATCH (ds:DataSource)-[:SOURCED_FROM]-(v) WHERE ds.source_table="dwd_patent" RETURN v;`
- **跨层血缘**：`MATCH (raw:DataSource)-[:DERIVED_FROM]->(elt:DataSource)-[:SOURCED_FROM]->(v) WHERE raw.source_table="t_patent_raw" RETURN elt, v;`
- **批次回滚**：`MATCH (v)-[:SOURCED_FROM]->(ds) WHERE ds.ingest_batch="BATCH_20260716_01" RETURN v;`

### 5.5 取舍

采用 **Tier 1（属性块）+ Tier 2（DataSource 顶点）**。未引入 W3C PROV 的 Activity/Agent 全套本体，避免过度复杂；批次以属性 `ingest_batch` 记录，未单独建 `LoadBatch` 顶点（如需强审计可后续升级）。

## 6. 核心取舍说明

- **JSON 字段中的数组**（authors / inventors / applicants / participants / keywords / patent_citations 等）需在 ETL 阶段展开（UNWIND），为每个元素生成一条边。本设计文档给出 nGQL INSERT 模板，实际批量装载建议用 NebulaGraph Exchange / Spark，详见 `graph/loading.ngql`。
- **学者与作者未对齐**：`dwd_scholar.scholar_id` 与论文作者 `author_id` 不保证一致，分别生成 `person_{scholar_id}`、`person_{author_id}`；后续若有对齐表，用 `SAME_AS` 边合并。
- **论文两套来源按 id/DOI 对齐，不另起 VID**：学者侧 `dwd_scholar_paper_relation.paper_id` 取 1.x 论文库 id 空间，其 `AUTHORED_BY` 边直接连 `paper_{id}`，不再悬空；`dwd_scholar_papers` 作为补充信息表，按归一化 DOI 匹配 1.x `paper_identifier`/`paper_unique_id` 后 UPSERT 补属性，不再默认生成 `paper_{doi}` 顶点。仅当 DOI 在 1.x 查不到时才建 `paper_{doi}` 桩顶点，后续用 `SAME_AS` 合并。
- **⚠ 两个待确认点（影响落地 ETL）**：
  1. `paper_id` 归属：源表注释称其关联 `dwd_scholar_papers.id`（该列缺失），但兄弟字段指向论文库，故按"= 1.x 论文库 id"设计。接数后须抽样核对（`paper_id` → `dwd_zh_paper/dwd_en_paper.id`），不命中则回退建桩 + `SAME_AS`。详见 `graph/mapping.md` 2.5。
  2. DOI 归一化：当前规则为"小写 + 去 `https://doi.org/`/`doi.org/` 前缀 + trim"；若源数据含 `urn:doi:`、全角、中间空格、带 query/fragment 等变体，须扩展归一化后再匹配，否则同篇论文漏匹配。详见 `graph/mapping.md` 2.6。
- **关键词做实体**：关键词跨论文/专利/项目/政策/报告复用，建模为 `Keyword` 顶点以支撑主题图谱与跨域检索。
- **事件聚合为 Event**：避免为 40+ 张风险/司法表各建一个 Tag，统一 `Event` + `INVOLVED_IN`，保持图结构简洁。
