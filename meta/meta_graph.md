# 映射元图 (Meta-Graph) 设计

> 元图描述「SQL 源表 → 图谱 schema」的映射本身。它是一个独立的图空间 `gkx_meta`，
> 用来让映射可查询、可影响分析（改一个 SQL 列，图谱哪里受影响）。
>
> 核心思想：**列为中心 (column-centric)**。
>
> - 顶点 = SQL 表 / SQL 列 / 图 Tag / 图 EdgeType(再具化)
> - 映射 = 从 SqlColumn 出发、带角色类型的边 (AS_VID / AS_VERTEX_PROP / AS_EDGE_SOURCE / AS_EDGE_TARGET / AS_EDGE_PROP)
> - 边的端点类型用**方向**表达：`GraphTag(src) -ENDPOINT-> GraphEdgeType -ENDPOINT-> GraphTag(dst)`

## 1. 为什么 EdgeType 必须再具化 (reify) 为顶点

属性图（NebulaGraph/Neo4j）不能让一条边指向另一条边。
而 `AS_EDGE_PROP` 要表达「某 SQL 列 → 某图边类型的某属性」，目标必须是个顶点。
所以每个图边类型再具化为一个 `GraphEdgeType` 顶点，列映射指向它。
这是属性图下唯一正规的做法。

## 2. 顶点 (Tags)

| Tag | 关键属性 | 说明 |
|-----|---------|------|
| `SqlTable` | `table_name`, `table_cn_name`, `library`, `tier` | 源 SQL 表 |
| `SqlColumn` | `col_name`, `col_type`, `nullable`, `is_pk`, `comment` | 源列（一等公民，可多角色） |
| `GraphTag` | `tag_name`, `vid_format` | 图顶点类型 |
| `GraphEdgeType` | `edge_name` | 图边类型（再具化顶点） |

> 不设 `GraphProperty` 顶点：属性名作为映射边上的 `target_prop` 携带；属性的类型/可空等元数据以 `ddl.ngql` 为权威，构建时校验。

## 3. 边 (Edges)

| Edge | 方向 | 边属性 | 作用 |
|------|------|-------|------|
| `HAS_COLUMN` | SqlTable → SqlColumn | — | 源表结构 |
| `ENDPOINT` | GraphTag → GraphEdgeType → GraphTag | — | 用方向声明边的端点：src Tag → EdgeType → dst Tag |
| `AS_VID` | SqlColumn → GraphTag | `vid_template`, `transform` | 列 → 顶点身份 |
| `AS_VERTEX_PROP` | SqlColumn → GraphTag | `target_prop`, `transform` | 列 → Tag 属性 |
| `AS_EDGE_SOURCE` | SqlColumn → GraphEdgeType | `vid_template`, `transform` | 列 → 边的起点 |
| `AS_EDGE_TARGET` | SqlColumn → GraphEdgeType | `vid_template`, `transform` | 列 → 边的终点 |
| `AS_EDGE_PROP` | SqlColumn → GraphEdgeType | `target_prop`, `transform` | 列 → 边属性 |

### 3.1 ENDPOINT 方向约定

- 起点 Tag：`GraphTag -ENDPOINT-> GraphEdgeType`（指向边类型顶点）
- 终点 Tag：`GraphEdgeType -ENDPOINT-> GraphTag`（边类型顶点指向）

例：`Paper -ENDPOINT-> AUTHORED_BY -ENDPOINT-> Person` 表示 `AUTHORED_BY` 的起点是 Paper、终点是 Person。
对自环边（如 `COAUTHOR_WITH` Person→Person、`CITES` Paper→Paper），两端 Tag 相同，方向仍成立。

### 3.2 删除的冗余

- `GraphProperty` / `TAG_HAS_PROP` / `EDGE_HAS_PROP` —— 属性名走 `target_prop`，简化。
- `GENERATES_VERTEX` / `GENERATES_EDGE` —— 可派生：产生某 Tag 的表 = 持有 `AS_VID`→该 Tag 的列所在表；产生某 EdgeType 的表 = 持有 `AS_EDGE_SOURCE/TARGET`→该 EdgeType 的列所在表。故不单列。
- `EDGE_ENDPOINT_FROM` / `EDGE_ENDPOINT_TO` —— 合并为单一 `ENDPOINT`，用方向区分起终点。

## 4. 可派生但保留的查询能力

- 「改/删 SQL 列 X，影响哪些图元素」：从 `SqlColumn(X)` 沿所有 `AS_*` 出边遍历。
- 「哪些图属性没有数据源」：`ddl.ngql` 声明的属性 ∖ 被 `AS_*` 覆盖的 `target_prop`。
- 「哪些 SQL 列未被使用」：`SqlColumn` 无任何 `AS_*` 出边。
- 「重建 Tag Paper 的完整配方」：`AS_VID` + 所有 `AS_VERTEX_PROP` 入边。
- 「某图边类型如何生成」：`AS_EDGE_SOURCE` + `AS_EDGE_TARGET` + `AS_EDGE_PROP` + `ENDPOINT` 端点。

## 5. 项目实例（见下方 mermaid）

以 `dwd_zh_paper` / `dwd_zh_paper_author` → `Paper` / `Person` / `Journal` + `AUTHORED_BY` / `PUBLISHED_IN` 为例。
注意 `dwd_zh_paper.id` 同时承担 `AS_VID`(Paper) 与 `AS_EDGE_SOURCE`(PUBLISHED_IN) 两个角色——列为一等顶点天然支持。

## 6. Mermaid

```mermaid
graph LR
  %% ---- 源 SQL ----
  T1["SqlTable<br/>dwd_zh_paper"]
  T2["SqlTable<br/>dwd_zh_paper_author"]

  T1 -- HAS_COLUMN --> C1["SqlColumn: id (PK)"]
  T1 -- HAS_COLUMN --> C2["SqlColumn: title_en"]
  T1 -- HAS_COLUMN --> C3["SqlColumn: journal_id"]
  T1 -- HAS_COLUMN --> C4["SqlColumn: volume"]

  T2 -- HAS_COLUMN --> C5["SqlColumn: paper_id"]
  T2 -- HAS_COLUMN --> C6["SqlColumn: author_id"]
  T2 -- HAS_COLUMN --> C7["SqlColumn: author_order"]

  %% ---- 目标图 schema ----
  GP(("GraphTag<br/>Paper"))
  GPe(("GraphTag<br/>Person"))
  GJ(("GraphTag<br/>Journal"))
  E1{{"GraphEdgeType<br/>AUTHORED_BY"}}
  E2{{"GraphEdgeType<br/>PUBLISHED_IN"}}

  %% ---- ENDPOINT: src Tag -> EdgeType -> dst Tag ----
  GP -- ENDPOINT --> E1 -- ENDPOINT --> GPe
  GP -- ENDPOINT --> E2 -- ENDPOINT --> GJ

  %% ---- 列 -> 顶点 ----
  C1 -->|"AS_VID  paper_{id}"| GP
  C2 -->|"AS_VERTEX_PROP  title_en"| GP

  %% ---- 列 -> PUBLISHED_IN 边 ----
  C1 -->|"AS_EDGE_SOURCE  paper_{id}"| E2
  C3 -->|"AS_EDGE_TARGET  journal_{journal_id}"| E2
  C4 -->|"AS_EDGE_PROP  volume"| E2

  %% ---- 列 -> AUTHORED_BY 边 ----
  C5 -->|"AS_EDGE_SOURCE  paper_{paper_id}"| E1
  C6 -->|"AS_EDGE_TARGET  person_{author_id}"| E1
  C7 -->|"AS_EDGE_PROP  author_order"| E1
```

**读图要点**

- 矩形 = SQL 表/列；圆 = GraphTag；六边形 = 再具化的 GraphEdgeType。
- `ENDPOINT` 的方向即边的方向：`Paper → AUTHORED_BY → Person`。
- 同一列 `id` 有两条 `AS_*` 出边（`AS_VID` 到 Paper、`AS_EDGE_SOURCE` 到 PUBLISHED_IN），体现一列多角色。
- 边属性 `vid_template` / `target_prop` / `transform` 标在 `AS_*` 边的标签里。

```mermaid

%% 项目知识图谱拓扑 (gkx_graph) — 15 Tag + 36 Edge Type
%% 方向 = 边方向：src -->|EDGE_NAME| dst
%% 同名边用于多对 Tag 时分别画出（如 CITES / HAS_KEYWORD / OUTPUT_OF / SHAREHOLDER_OF）
graph LR

  subgraph 论文域["论文 / 学者 / 期刊"]
    Paper[Paper]
    Person[Person]
    Journal[Journal]
  end

  subgraph 专利域["专利"]
    Patent[Patent]
  end

  subgraph 项目域["项目"]
    Project[Project]
  end

  subgraph 机构域["机构 / 事件 / 资讯 / 产品"]
    Organization[Organization]
    Event[Event]
    News[News]
    Product[Product]
  end

  subgraph 产业链域["产业链"]
    Chain[IndustryChain]
    Node[IndustryNode]
  end

  subgraph 政策报告域["政策 / 报告"]
    Policy[Policy]
    Report[Report]
  end

  subgraph 主题溯源["关键词 / 溯源"]
    Keyword[Keyword]
    DataSource[DataSource]
  end

  %% ---- 论文—人—机构—期刊 ----
  Paper -->|AUTHORED_BY| Person
  Person -->|AFFILIATED_WITH| Organization
  Paper -->|PUBLISHED_IN| Journal
  Paper -->|CITES| Paper
  Paper -->|CITED_BY| Paper
  Paper -->|RELATED_TO| Paper
  Person -->|COAUTHOR_WITH| Person

  %% ---- 项目 ----
  Project -->|FUNDED_BY| Organization
  Paper -->|OUTPUT_OF| Project
  Patent -->|OUTPUT_OF| Project
  Project -->|LEADS| Person
  Project -->|HAS_PARTICIPANT| Person
  Organization -->|PARTICIPATES_IN| Project

  %% ---- 专利 ----
  Patent -->|INVENTED_BY| Person
  Patent -->|APPLIED_BY| Organization
  Patent -->|CITES| Patent
  Patent -->|CITED_BY| Patent

  %% ---- 产业链 ----
  Chain -->|HAS_NODE| Node
  Node -->|CHILD_OF| Node
  Node -->|DOWNSTREAM_OF| Node
  Organization -->|BELONGS_TO_NODE| Node
  Organization -->|PRODUCES| Product
  News -->|COVERS_CHAIN| Chain

  %% ---- 机构股权与治理 ----
  Organization -->|SHAREHOLDER_OF| Organization
  Person -->|SHAREHOLDER_OF| Organization
  Organization -->|INVESTS_IN| Organization
  Organization -->|ACQUIRES| Organization
  Organization -->|SUBSIDIARY_OF| Organization
  Person -->|EXECUTIVE_OF| Organization
  Person -->|LEGAL_REP_OF| Organization
  Person -->|BENEFICIAL_OWNER_OF| Organization
  Person -->|ACTUAL_CONTROLLER_OF| Organization
  Organization -->|HAS_NEWS| News

  %% ---- 政策 / 报告 ----
  Policy -->|ISSUED_BY| Organization
  Policy -->|PARENT_POLICY| Policy
  Report -->|REPORTED_BY| Organization

  %% ---- 跨域主题 ----
  Paper -->|HAS_KEYWORD| Keyword
  Patent -->|HAS_KEYWORD| Keyword
  Project -->|HAS_KEYWORD| Keyword
  Policy -->|HAS_KEYWORD| Keyword
  Report -->|HAS_KEYWORD| Keyword

  %% ---- 事件 / 溯源 ----
  Organization -->|INVOLVED_IN| Event
  Paper -->|SOURCED_FROM| DataSource
  Organization -->|SOURCED_FROM| DataSource
  Patent -->|SOURCED_FROM| DataSource
  Event -->|SOURCED_FROM| DataSource
  DataSource -->|DERIVED_FROM| DataSource

  %% 图例：其余业务 Tag (Person/Journal/Project/Policy/Report/Chain/Node/Product/Keyword/News)
  %%       均有 SOURCED_FROM -> DataSource，此处只画代表，完整见 project_meta.ngql §3。


```
