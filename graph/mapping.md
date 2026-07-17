# SQL → Graph 映射 (SQL Mapping)

> 每条记录按下列规则从 `gkx_element` 的 SQL 表映射到 `gkx_graph` 的顶点/边。
> JSON 数组字段（authors / inventors / applicants / participants / keywords / *_citations 等）需在 ETL 中 UNWIND 展开后逐元素生成边。

## 0. 溯源映射（通用规则，适用于所有表）

每个顶点/边除业务属性外，统一附加标准溯源块。下表为源 SQL 字段 → 图溯源属性的通用映射；除非另有说明，每张表都遵循。

### 0.1 顶点溯源块（7 字段，加到每个 Tag）

| 溯源属性 | 来源 SQL 字段（按优先级取首个非空） |
|----------|-----------------------------------|
| `source_system` | 固定 `gkx_element`（要素库入图）；若来自 `gkx_local` 则 `gkx_local` |
| `source_table` | 该记录所属表名；若表内有 `data_source` / `db_source` 字段则取该字段值 |
| `source_record_id` | 该表主键：`id` / `patent_id` / `scholar_id` / `org_id` / `journal_id` / `report_id` / `recordId` / `node_id` / `chain_code` / 事件表各类 `*_id` |
| `source_url` | `source_url` / `paper_url` / `project_page_url` / `url` / `original_link` / `original_url` / `journal_url` |
| `ingest_batch` | ETL 批次号（运行时注入，如 `BATCH_20260716_01`） |
| `ingest_time` | ETL 执行时间（运行时注入） |
| `source_update_time` | `updated_time` / `update_time` / `updated_time` |

> 原 `data_source`/`db_source`/`created_time`/`updated_time` 等字段统一并入此块，不再单独映射为业务属性。

### 0.2 边溯源块（4 字段，加到每条 Edge）

| 溯源属性 | 来源 |
|----------|------|
| `source_table` | 生成该边的关系表名（注意：通常 ≠ 端点顶点的来源表） |
| `source_record_id` | 该关系表的逻辑主键 `logic_id` / `id` / 组合键 |
| `ingest_batch` | ETL 批次号 |
| `ingest_time` | ETL 执行时间 |

**关键点**：边的 `source_table` 独立于端点。例：`AUTHORED_BY` 边来自 `dwd_zh_paper_author`，而 Paper 端点来自 `dwd_zh_paper`、Person 端点可能来自 `dwd_scholar`。

### 0.3 DataSource 顶点 + SOURCED_FROM / DERIVED_FROM 边

每张入图的源表预生成一个 `DataSource` 顶点：

1. `source_table` → VID `ds_{source_table}`
2. `source_table` → DataSource.source_table
3. `table_cn_name` → DataSource.table_cn_name（取表 COMMENT）
4. `tier` = `element`（要素库表）；`gkx_local` 贴源表 `tier` = `raw`
5. `library` = `gkx_element` / `gkx_local`

**SOURCED_FROM 边（实体 → DataSource）**：每个业务顶点生成一条
1. `{entity_vid}` → `ds_{source_table}`
2. `source_record_id` → SOURCED_FROM.source_record_id
3. `ingest_batch` → SOURCED_FROM.ingest_batch
4. `ingest_time` → SOURCED_FROM.ingest_time

**DERIVED_FROM 边（DataSource → DataSource，跨层血缘）**：要素表 → 其贴源表
1. `ds_{element_table}` → `ds_{raw_table}`
2. `transform` → 转换说明（如 `element_extract`）

### 0.4 非标准源字段对照

部分表的溯源字段名不标准，按此对照：

| 表 | `source_table` 取自 | `source_update_time` 取自 |
|----|--------------------|--------------------------|
| `dwd_patent` | `db_source` | `update_time` |
| `dwd_patent_title/abstract/legal/family` | `db_source` | `update_time` |
| `dwd_scholar*` | 固定表名（无 data_source 字段） | `update_time` |
| `dwd_zck_intl_policy` | 固定 `dwd_zck_intl_policy`（无字段） | 无（置空） |
| `dwd_forg_*` | 固定表名（无 data_source 字段） | 无（置空） |
| `dwd_industry_chain_*` | `data_source` | `updated_time` |
| `dwd_org_*` | `data_source` | `updated_time` |

---

## 1. 论文

### 1.1 dwd_zh_paper → Tag: Paper
1. `id` → VID，格式 `paper_{id}`
2. `title_en` → Paper.title_en
3. `title_zh` → Paper.title_zh
4. `paper_identifier` → Paper.doi
5. `publication_year` → Paper.publication_year
6. `publication_date` → Paper.publication_date
7. `language` → Paper.language（0=英文/1=中文/2=中英文）
8. `document_type` → Paper.document_type
9. `publication_type` → Paper.publication_type
10. `volume` → Paper.volume
11. `issue` → Paper.issue
12. `start_page` → Paper.start_page
13. `end_page` → Paper.end_page
14. `is_oa` → Paper.is_oa
15. `source_url` → Paper.source_url
16. `data_source` → Paper.source = `zh_paper`
17. `created_time` → Paper.created_time
18. `updated_time` → Paper.updated_time
- `journal_id` → 用于生成 `PUBLISHED_IN` 边（见 1.4）

### 1.2 dwd_en_paper → Tag: Paper
同 1.1，差异：
1. `id` → VID `paper_{id}`
2. `paper_unique_id` → Paper.doi（样例为 DOI）
3. `journal_name_en` → 仅用于生成 Journal 顶点/边，不落 Paper
4. `data_source` → Paper.source = `en_paper`

### 1.3 dwd_zh_paper_author / dwd_en_paper_author → Edge: AUTHORED_BY + Tag: Person + Edge: AFFILIATED_WITH
**作者 → Person 顶点：**
1. `author_id` → VID `person_{author_id}`
2. `author_en_name` → Person.name_en
3. `author_zh_name` / `author_name_cn` → Person.name_zh
4. `author_email` (JSON) → Person.email（取第一个）

**AUTHORED_BY 边 Paper → Person：**
1. `paper_id` → 起点 `paper_{paper_id}`
2. `author_id` → 终点 `person_{author_id}`
3. `author_order` → AUTHORED_BY.author_order
4. `is_corresponding_author` → AUTHORED_BY.is_corresponding

**AFFILIATED_WITH 边 Person → Organization：**
1. `affiliation_name` → 机构名；通过名称匹配 Organization 顶点（生成/查找 `org_{credit_code 或 name_hash}`）
2. `affiliation_name` → AFFILIATED_WITH.affiliation_name

### 1.4 dwd_zh_journal / dwd_en_journal → Tag: Journal + Edge: PUBLISHED_IN
**Journal 顶点：**
1. `journal_id` → VID `journal_{journal_id}`
2. `journal_en_name` / `journal_zh_name` → Journal.name_en / name_zh
3. `abbreviation` → Journal.abbreviation
4. `issn` / `eissn` → Journal.issn / eissn
5. `country` / `country_region` → Journal.country
6. `founded_year` → Journal.founded_year
7. `impact_index` → Journal.impact_index
8. `quartile` → Journal.quartile
9. `is_sci` / `is_warning` / `is_review_journal` → Journal.is_sci / is_warning / is_review
10. `publication_cycle` → Journal.publication_cycle
11. `sponsor` → Journal.sponsor
12. `citation_count` → Journal.citation_count

**PUBLISHED_IN 边 Paper → Journal：**
1. `paper_id` → 起点 `paper_{paper_id}`
2. `journal_id` → 终点 `journal_{journal_id}`
3. `volume` → PUBLISHED_IN.volume
4. `issue` → PUBLISHED_IN.issue
5. `start_page` → PUBLISHED_IN.start_page
6. `end_page` → PUBLISHED_IN.end_page
7. `publication_year` → PUBLISHED_IN.publication_year

### 1.5 dwd_zh_paper_reference / dwd_en_paper_reference → Edge: CITES
1. `paper_id` → 起点 `paper_{paper_id}`
2. `reference_identifier` / `reference_unique_id` → 终点 `paper_{identifier}`（若文献不存在则建桩 Paper 顶点）
3. `reference_identifier` → CITES.ref_identifier
- `reference_publication_year` / `volume` / `issue` / 页码 → 若终点为桩顶点可写入其 Paper 属性

### 1.6 dwd_zh_paper_citation / dwd_en_paper_citation → Edge: CITED_BY
1. `paper_id` → 起点 `paper_{paper_id}`
2. `citation_identifier` / `citation_unique_id` → 终点 `paper_{identifier}`
3. `citation_identifier` → CITED_BY.citation_identifier

### 1.7 dwd_zh_paper_related / dwd_en_paper_related → Edge: RELATED_TO
1. `paper_id` → 起点 `paper_{paper_id}`
2. `related_paper_identifier` / `related_paper_unique_id` → 终点 `paper_{identifier}`

### 1.8 dwd_zh_paper_category / dwd_en_paper_category → Tag: Keyword + Edge: HAS_KEYWORD
1. `paper_keywords` / `keywords` (文本/JSON) → UNWIND 每个关键词 → VID `keyword_{md5(normalized)}` → Keyword.keyword
2. `paper_id` → 起点 `paper_{paper_id}` → HAS_KEYWORD → `keyword_*`

## 2. 学者（人才要素库）

### 2.1 dwd_scholar → Tag: Person
1. `scholar_id` → VID `person_{scholar_id}`
2. `name_en` → Person.name_en
3. `name_zh` → Person.name_zh
4. `avatar` → Person.avatar
5. `bio` / `bio_zh` → Person.bio
6. `scholar_org_name_en` / `scholar_org_name_zh` → Person.scholar_org（同时生成 AFFILIATED_WITH 边）
7. `paper_nums` → Person.paper_nums
8. `citation_nums` → Person.citation_nums
9. `h_index` → Person.h_index
10. `status` → Person.status

### 2.2 dwd_scholar_talent_flag → 更新 Person
1. `scholar_id` → 定位 `person_{scholar_id}`
2. `academician` → Person.is_academician（是/否）

### 2.3 dwd_scholar_research_direction → 更新 Person
1. `scholar_id` → 定位 `person_{scholar_id}`
2. `fields` → Person.bio（追加研究方向，或拆为 HAS_KEYWORD 关键词）

### 2.4 dwd_scholar_coauthor → Edge: COAUTHOR_WITH
1. `scholar_id` → 起点 `person_{scholar_id}`
2. `co_scholar_id` → 终点 `person_{co_scholar_id}`
3. `co_paper_count` → COAUTHOR_WITH.co_paper_count

### 2.5 dwd_scholar_paper_relation → Edge: AUTHORED_BY
> `paper_id` 取 1.x 论文库 id 空间（与 `dwd_zh_paper.id` / `dwd_en_paper.id` 一致），故边终点 `paper_{paper_id}` 直接连到 1.x 已建好的 Paper 顶点，无需建桩、无需 SAME_AS。
1. `paper_id` → 起点 `paper_{paper_id}`（1.x 论文库 id）
2. `scholar_id` → 终点 `person_{scholar_id}`
3. `citations` → 暂存（可写为 AUTHORED_BY 的扩展属性；本设计未单列，按需加边属性）

> **⚠ 待数据确认**："`paper_id` = 1.x 论文库 id"系据兄弟字段（`publication_id`→`dwd_en_journal.id`、`related_paper_id`→"关联论文库"）推断，源表注释写的是"关联 `dwd_scholar_papers.id`"（该列当前缺失）。接数后须核对：抽样 `paper_id` 去 `dwd_zh_paper` / `dwd_en_paper` 按 `id` 查，命中即坐实；若查不到则需回退为建桩 `paper_{paper_id}` 并保留 SAME_AS 对齐。

### 2.6 dwd_scholar_papers → 更新 Paper（按 DOI 对齐，不另起 VID）
> `dwd_scholar_papers` 是论文补充信息表，**不新建顶点、不生成 `paper_{doi}` VID**。其 `doi` 与 1.x 的 `paper_identifier` / `paper_unique_id` 同属 DOI 命名空间，按归一化 DOI 匹配到已存在的 `paper_{id}` 顶点后 UPSERT 补充属性（优先保留 1.x 已有值，仅填补空缺）。
1. `doi`（归一化：小写 + 去 `https://doi.org/` / `doi.org/` 前缀 + trim）→ 匹配 1.x `dwd_zh_paper.paper_identifier` / `dwd_en_paper.paper_unique_id`，定位 `paper_{id}`
   - **⚠ 归一化规则待补**：当前规则覆盖 `https://doi.org/` / `doi.org/` 前缀与大小写、首尾空格。若源数据出现 `urn:doi:`、全角字符、中间含空格、或带 query/fragment 的变体，须在 ETL 中扩展归一化逻辑后再匹配，否则同篇论文会因 DOI 字面不一致而漏匹配。
2. `zh_name` / `en_name` → Paper.title_zh / title_en（coalesce，不覆盖已有非空值）
3. `zh_abstract` / `en_abstract` → Paper.abstract（coalesce）
4. `cover_date_start` → Paper.publication_date（coalesce）
5. `paper_url` → Paper.source_url（coalesce）
6. `publication_en_name` → 仅用于生成/匹配 Journal 顶点与 PUBLISHED_IN 边，不落 Paper
7. `data_source` → Paper.source 追加标记 `scholar_paper`（表示曾被学者库补充）

**未匹配兜底**：若归一化 DOI 在 1.x 中查不到（论文仅存在于学者库），建 `paper_{doi}` 桩顶点、`source = scholar_paper`；后续若该论文出现在 1.x，用 `SAME_AS` 边将 `paper_{doi}` 与 `paper_{id}` 合并。此为窄口径例外，不作为默认 VID 体系。

## 3. 机构（国内）

### 3.1 dwd_org_reg_info → Tag: Organization + Edge: LEGAL_REP_OF
1. `org_id` → VID `org_{org_id}`
2. `name_cn` → Organization.name_cn
3. `external_id` → Organization.external_id（统一社会信用代码）
4. `province` / `city` / `address` → Organization.province / city / address
5. `addr_lng` / `addr_lat` → 暂不入图（可后续加地理属性）
6. `postal_code` / `phone` / `email` → 同名属性
7. `lerep` → Organization.legal_rep；并生成 `person_{hash(lerep)}` + LEGAL_REP_OF 边
8. `org_type` / `org_size` → Organization.org_type / org_size
9. `incorporation_year` / `incorporation_date` → Organization.founded_year
10. `listing_status` / `listing_date` → Organization.listing_status / listed_date
11. `registered_capital_value` / `capital_currency_code` → Organization.registered_capital / capital_currency
12. `org_kind` = `domestic`

### 3.2 dwd_org_hels_info → Tag: Organization（合并）
1. `org_id` → VID `org_{org_id}`（与 3.1 同 VID 即合并）
2. `org_name` / `org_name_en` → Organization.name_cn / name_en
3. `univ_type` → Organization.org_type
4. `est_year` → Organization.founded_year
5. `org_kind` = `hels`

### 3.3 dwd_org_shareholder_info → Edge: SHAREHOLDER_OF
1. `org_id` → 终点 `org_{org_id}`
2. `inv_org_id` → 起点：若股东为机构 → `org_{inv_org_id}`；若为自然人 → `person_{hash(owners_name)}`
3. `owners_type` → 决定起点类型
4. `ownership_percentage` → SHAREHOLDER_OF.ownership_percentage

### 3.4 dwd_org_executive_info / dwd_forg_executive_info → Edge: EXECUTIVE_OF
1. `executives_name` → `person_{hash(name)}`
2. `org_id` → `org_{org_id}`
3. `executives_position` → EXECUTIVE_OF.position

### 3.5 dwd_org_invest_info → Edge: INVESTS_IN
1. `org_id` → 起点 `org_{org_id}`
2. `inv_org_id` → 终点 `org_{inv_org_id}`
3. `investment_amount` → INVESTS_IN.investment_amount
4. `investment_ratio` → INVESTS_IN.investment_ratio

### 3.6 dwd_org_merger_acquisition_info → Edge: ACQUIRES
1. `acquiring_org_id` → 起点 `org_{acquiring_org_id}`
2. `acquired_org_id` → 终点 `org_{acquired_org_id}`
3. `ma_amount` → ACQUIRES.ma_amount
4. `currency_code` → ACQUIRES.currency_code

### 3.7 dwd_org_important_news_info → Tag: News + Edge: HAS_NEWS
1. `news_title` → News.title；`news_content` → News.content；`news_date` → News.release_date
2. VID `news_{org_id}_{hash(news_title)}` 或 `news_{hash}`
3. `org_id` → 起点 `org_{org_id}` → HAS_NEWS → `news_*`

### 3.8 风险/司法/融资/招投标等事件表 → Tag: Event + Edge: INVOLVED_IN
通用规则：每行 → 一个 Event 顶点（VID `event_{table}_{raw_id}`，`event_type` 见 ontology §4），关键属性映射：
1. `{table}_id` / `penalty_id` / `case_id` / `notice_id` / `dishonest_id` / `sv_id` / `tax_vio_id` / `judgment_doc_id` / `case_unique_id` / `pledge_id` / `xhfgk_id` / `official_id` / `bankruptcy_party_id` / `abnormal_id` → Event.raw_id
2. 标题类字段 → Event.title；内容类字段 → Event.content；案号 `case_no` → Event.case_no；案由 `case_cause` → Event.case_cause
3. 日期类（`penalty_date`/`filing_date`/`publish_date`/`notice_date`/`pledge_reg_date`/`reg_date`/`completion_date` 等）→ Event.occur_date
4. 金额类（`ma_amount`/`fine_amount`/`exec_target_amount`/`guarantee_amount`/`funding_amount`）→ Event.amount
5. `org_id` → 起点 `org_{org_id}` → INVOLVED_IN(role=`subject`) → `event_*`

**特殊两方事件（多角色边）：**
- `dwd_org_bid_info`：`tender_org_id` → INVOLVED_IN(role=`tender`)；`winner_org_id` → INVOLVED_IN(role=`winner`)，指向同一 Event。
- `dwd_org_company_pledge`：`pledgor_company_id`(role=`pledgor`)、`pledgee_company_id`(role=`pledgee`)。
- `dwd_org_company_justice`（股权冻结）、`dwd_org_bankruptcy_public_cases`（含 `admin_org_id`）等按当事人表多挂边。

### 3.9 dwd_org_stock_base → 更新 Organization
1. `org_id` → 定位 `org_{org_id}`
2. `stock_code` / `stock_noun` / `stock_type` → Organization 扩展属性（或新建 ListedStock 顶点，本设计并入 Organization）

### 3.10 dwd_org_annual_financial_info / dwd_org_stock_finance_info → Event(financial) 或属性
- 作为 `event_type=annual_finance` 的 Event 顶点，`year`/`occur_period` → Event.occur_date，财务金额 → Event.amount（汇总）；细项保留在 Event.content(JSON)。

## 4. 机构（海外）

### 4.1 dwd_forg_base_info → Tag: Organization
1. `org_id` → VID `org_{org_id}`
2. `name_en` → Organization.name_en；`name_alias` → Organization.name_cn（本地名）
3. `country_code` / `country` → Organization.country
4. `external_id` → Organization.external_id
5. `city` / `address` / `postal_code` / `phone` / `email` → 同名
6. `company_type` → Organization.org_type
7. `incorporation_year` / `incorporation_date` → Organization.founded_year
8. `listing_status` → Organization.listing_status
9. `registered_capital_value` / `registered_capital_currency_code` → registered_capital / capital_currency
10. `industry_class` → Organization.industry_class
11. `org_kind` = `foreign`

### 4.2 dwd_forg_shareholder_info → Edge: SHAREHOLDER_OF
1. `org_id` → 终点 `org_{org_id}`；`owners_name` → 起点 `person_{hash(owners_name)}` 或 `org_{hash}`（按 owners_country 判断）
2. `ownership_percentage` → SHAREHOLDER_OF.ownership_percentage

### 4.3 dwd_forg_subsidiary_info → Edge: SUBSIDIARY_OF
1. `org_id` → 起点 `org_{org_id}`
2. `affiliate` → 终点 `org_{affiliate}`
3. `affiliates_name` / `affiliates_country` → 终点 Organization 属性

### 4.4 dwd_forg_beneficiary_info → Edge: BENEFICIAL_OWNER_OF
1. `bo_name` → `person_{hash(bo_name)}`
2. `org_id` → `org_{org_id}`
3. `direct_percent` / `indirect_percent` / `total_percent` → 同名边属性

### 4.5 dwd_forg_act_contro_info → Edge: ACTUAL_CONTROLLER_OF
1. `entity_name` → `person_{hash(entity_name)}`（或 `org_{entity_eid}`，按 entity_type）
2. `org_id` → `org_{org_id}`
3. `direct_pct_num` / `total_pct_num` → direct_pct / total_pct

### 4.6 dwd_forg_stock_fin_info → Event(financial)
同 3.10。

## 5. 专利

### 5.1 dwd_patent → Tag: Patent
1. `patent_id` → VID `patent_{patent_id}`
2. `publication_number` → Patent.publication_number
3. `application_kind` → Patent.application_kind
4. `country_code` / `country` → Patent.country_code / country
5. `language` → Patent.language
6. `status` → Patent.status
7. `granted_number` → Patent.granted_number
8. `application_reference`(JSON).date → Patent.application_date
9. `publication_reference`(JSON).date → Patent.publication_date
10. `anticipated_expiration` → Patent.anticipated_expiration
11. `citation_nums` / `cited_by_nums` → Patent.citation_nums / cited_by_nums
12. `db_source` → Patent.db_source
- `title_localized`（dwd_patent_title）→ Patent.title；`abstract_localized`（dwd_patent_abstract）→ Patent.abstract

### 5.2 dwd_patent.inventors (JSON) → Edge: INVENTED_BY + Tag: Person
1. 每个 inventor → `person_{hash(name)}`
2. `patent_id` → `patent_{patent_id}` → INVENTED_BY(sequence) → `person_*`

### 5.3 dwd_patent.applicants / assignees (JSON) → Edge: APPLIED_BY + Tag: Organization
1. 每个 applicant/assignee name → `org_{hash(name)}`
2. `patent_id` → APPLIED_BY(role=`applicant`/`assignee`, sequence) → `org_*`

### 5.4 dwd_patent.patent_citations / cited_by (JSON) → Edge: CITES / CITED_BY
1. 每条引用的 `publication_number` → 终点 `patent_{publication_number}`（不存在则建桩）
2. `patent_id` → CITES → `patent_*`；cited_by → CITED_BY

### 5.5 dwd_patent.keywords (JSON) → Tag: Keyword + Edge: HAS_KEYWORD
1. 每个 keyword → `keyword_{md5}`；`patent_{patent_id}` → HAS_KEYWORD → `keyword_*`

## 6. 项目

### 6.1 dwd_zh_project / dwd_en_project → Tag: Project
1. `id` → VID `project_{id}`
2. `project_number` / `title` → Project.project_number / title
3. `project_source` → Project.project_source
4. `project_level` → Project.project_level
5. `funded_amount` → Project.funded_amount
6. `discipline` / `discipline_code` → Project.discipline / discipline_code
7. `fund_category` → Project.fund_category
8. `funded_province` / `funded_region` → Project.funded_region
9. `approval_year` / `approval_time` → Project.approval_year / approval_time
10. `research_period` → Project.research_period
11. `abstract` / `final_report_abstract` → Project.abstract / final_report_abstract
12. `project_page_url` → Project.project_page_url
13. `source` = `zh_project` / `en_project`

### 6.2 funded_institution → Edge: FUNDED_BY
1. `funded_institution`（机构名）→ `org_{hash(name)}`（建桩 Organization）
2. `project_{id}` → FUNDED_BY(funded_amount, fund_category) → `org_*`

### 6.3 project_host → Edge: LEADS
1. `project_host`（人名）→ `person_{hash(name)}`
2. `project_{id}` → LEADS → `person_*`

### 6.4 participating_institution (JSON) → Edge: PARTICIPATES_IN
1. 每个参与机构 → `org_{hash(name)}` → PARTICIPATES_IN → `project_{id}`

### 6.5 participants (JSON) → Edge: HAS_PARTICIPANT
1. 每个参与人 → `person_{hash(name)}`；`project_{id}` → HAS_PARTICIPANT → `person_*`

### 6.6 keywords (JSON) → Tag: Keyword + Edge: HAS_KEYWORD
1. `project_{id}` → HAS_KEYWORD → `keyword_*`

### 6.7 dwd_rel_project_paper → Edge: OUTPUT_OF
1. `project_id` → `project_{project_id}`（终点）
2. `paper_id` → `paper_{paper_id}`（起点）；`paper_{paper_id}` → OUTPUT_OF → `project_{project_id}`

### 6.8 dwd_rel_project_patent → Edge: OUTPUT_OF
1. `patent_id` → `patent_{patent_id}`（起点）
2. `project_id` → `project_{project_id}`（终点）
3. `patent_*` → OUTPUT_OF → `project_*`

### 6.9 dwd_zh_project_output / dwd_en_project_output
- 计数字段（`*_count`）→ 可写为 Project 属性或 Event(产出统计)。
- JSON 产出（`output_journal_articles`/`output_patents`/...）→ UNWIND 后用 OUTPUT_OF / AUTHORED_BY 补边，与论文/专利顶点对齐（按 doi / patent_number 匹配）。

## 7. 政策

### 7.1 dws_zck_policy → Tag: Policy
1. `id` → VID `policy_{id}`
2. `title` → Policy.title；`content` → Policy.content；`abs` → Policy.abstract
3. `keywords` → Policy.keywords（同时 HAS_KEYWORD）
4. `pubtime` → Policy.pubtime；`pubyear` → Policy.pubyear
5. `policylevel` → Policy.policylevel
6. `region` / `area` → Policy.region
7. `pubdeptname` → Policy.pubdeptname（并生成 ISSUED_BY 边）
8. `topic_type` → Policy.topic_type
9. `ma_contenttypenew` → Policy.doc_type
10. `issueno` → Policy.issueno
11. `url` → Policy.url
12. `is_domestic` = true
13. `expiration_date` → Policy.expiration_date

### 7.2 dws_zck_policy.pubdeptname → Edge: ISSUED_BY
1. `policy_{id}` → ISSUED_BY → `org_{hash(pubdeptname)}`（建桩 Organization）

### 7.3 dws_zck_policy.pedigree → Edge: PARENT_POLICY
1. 解析上位/下位政策 id → `policy_{id}` → PARENT_POLICY → `policy_{parent_id}`

### 7.4 dwd_zck_intl_policy → Tag: Policy
1. `recordId` → VID `policy_{recordId}`
2. `SY_URLTITLE` → Policy.title（原文）；`FY_URLTITLE` → Policy.title（译文，可覆盖/追加）
3. `SY_CONTENT` → Policy.content；`SY_ABSTRACT` → Policy.abstract
4. `IR_URLDATE` → Policy.pubtime / pubyear
5. `SY_MEDIA_AREA` → Policy.region
6. `SY_MEDIA_PRODUCT_NAME` → Policy.pubdeptname（媒体名作发布方）
7. `is_domestic` = false

## 8. 报告

### 8.1 dwd_zh_report → Tag: Report
1. `report_id` → VID `report_{report_id}`
2. `title_cn` → Report.title
3. `abstract_cn` → Report.abstract
4. `keywords_cn` (JSON) → Report.keywords（同时 HAS_KEYWORD）
5. `report_type` → Report.report_type
6. `page_count` → Report.page_count
7. `preparation_time` → Report.preparation_time
8. `report_category` → 暂存 Report.report_type 之外，并入 abstract 或加属性
9. `organization` / `source_org` (JSON) → 生成 REPORTED_BY 边
10. `is_domestic` = true

### 8.2 dwd_en_report → Tag: Report
1. `report_id` → VID `report_{report_id}`
2. `title_en` → Report.title
3. `abstract_en` → Report.abstract
4. `keywords_en` (JSON) → Report.keywords + HAS_KEYWORD
5. `publication_date` → Report.publication_date
6. `source_agency` → REPORTED_BY 边
7. `is_domestic` = false

### 8.3 dwd_zh_report.related_scholars / related_institutions / related_projects / related_literature (JSON)
- UNWIND 后生成 RELATED_TO / AFFILIATED_WITH / PARTICIPATES_IN 等关联边（建桩顶点）。

## 9. 产业链

### 9.1 dwd_industry_chain_info → Tag: IndustryChain + Tag: IndustryNode + Edges
**IndustryChain 顶点：**
1. `chain_code` → VID `chain_{chain_code}`
2. `chain_name` → IndustryChain.chain_name

**IndustryNode 顶点：**
1. `node_id` → VID `node_{node_id}`
2. `node_name` → IndustryNode.node_name
3. `node_type` → IndustryNode.node_type
4. `level` → IndustryNode.level
5. `node_seq` → IndustryNode.node_seq
6. `node_imp_level` → IndustryNode.node_imp_level
7. `node_stage` → IndustryNode.node_stage
8. `node_path` → IndustryNode.node_path

**HAS_NODE 边：** `chain_{chain_code}` → HAS_NODE → `node_{node_id}`
**CHILD_OF 边：** `node_{node_id}` → CHILD_OF → `node_{parent_id}`
**DOWNSTREAM_OF 边：** `node_{node_id}` → DOWNSTREAM_OF → `node_{downstream_link_code}`

### 9.2 dwd_org_industry_chain_dtl → Edge: BELONGS_TO_NODE
1. `antitypic`（企业id）→ `org_{antitypic}`
2. `node_id` → `node_{node_id}`
3. `chain_score` → BELONGS_TO_NODE.chain_score
- `org_*` → BELONGS_TO_NODE → `node_*`

### 9.3 dwd_org_industry_chain_prod_dtl → Tag: Product + Edge: PRODUCES
1. `tech_product` → VID `product_{md5(tech_product)}` → Product.name
2. `antitypic` → `org_{antitypic}`
3. `org_*` → PRODUCES(tech_product_seq) → `product_*`

### 9.4 dwd_industry_chain_news_info → Tag: News + Edge: COVERS_CHAIN
1. `news_id` → VID `news_{news_id}`
2. `title` / `summary` / `source` / `relaese_date` → News.*
3. `chain_{chain_code}` ← COVERS_CHAIN ← `news_*`（或 News → IndustryChain）
