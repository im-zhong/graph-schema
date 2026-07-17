# Knowledge Graph Schema Design Rules

## Goal

Define a unified specification for designing a large-scale knowledge graph system.

The design process is:

SQL Schema -> Graph Schema -> nGQL Data Loading

## 1. Schema Layers

Use three layers:

1. Data Schema
   - Relational database schema
   - Table, Column, Primary Key, Foreign Key

2. Ontology Schema
   - Entity Type
   - Relation Type
   - Property

3. Graph Schema
   - Space
   - Tag
   - Edge
   - Property

## 2. SQL to Graph Mapping

Mapping rules:

- Table -> Tag
  - Only entity tables become Tags.

- Row -> Vertex
  - Each entity instance becomes a Vertex.

- Column -> Property
  - Simple attributes become Vertex Properties.

- Primary Key -> VID
  - Generate stable VID:
    {entity_type}_{id}

  Examples:
    paper_123
    person_456

- Foreign Key -> Edge
  - Relationships between entities become Edges.

- Join Table -> Edge
  - Many-to-many relationship tables become Edge types.

- Join Table Columns -> Edge Properties

## 3. Entity Design Rules

Create a Vertex when an object:

- Has independent identity
- Needs to be queried independently
- Can be referenced by multiple objects
- Participates in graph relationships

Examples:

Vertex:

- Paper
- Person
- Organization
- Patent
- Project
- Technology
- Policy
- Event

Do not store independent entities as properties.

Bad:

Paper.author = "John"

Good:

Paper - AUTHORED_BY -> Person

## 4. Property Design Rules

Properties describe attributes of an entity.

Examples:

Paper:

- title
- abstract
- year
- doi

Do not use properties for objects that require relationships.

## 5. Edge Design Rules

Relationships must be explicit.

Examples:

Paper - AUTHORED_BY -> Person

Paper - CITES -> Paper

Organization - PARTICIPATES_IN -> Project

Edge properties store relationship-specific information.

Example:

AUTHORED_BY:

- author_order
- corresponding

## 6. Graph Schema Document Format

Every graph schema definition must contain:

### A. Graph DDL

Contains only:

- CREATE SPACE
- CREATE TAG
- CREATE EDGE
- CREATE INDEX

### B. SQL Mapping

Describe:

- Source table
- Target Tag/Edge
- Field mappings

Use concise numbered lists.

Example:

for each attr in table: use a line describe the mapping from sql to graph.

such as:

1. paper_id -> VID
   Format: paper_{paper_id}

2. title -> Paper.title

3. year -> Paper.year

### C. nGQL Loading

Provide:

- INSERT VERTEX
- INSERT EDGE
- UPDATE

## 7. Naming Convention

Tag:

PascalCase

Examples:

Paper
Person
Organization

Edge:

UPPER_SNAKE_CASE

Examples:

AUTHORED_BY
PUBLISHED_IN
CITES

VID:

{type}_{id}

Examples:

paper_001
person_001

## 8. Core Principle

Do not directly convert SQL tables into graph schema.

SQL describes data storage.

Graph schema describes knowledge structure.

Design the ontology first, then map SQL data into the graph.
