---
name: database-design
description: Design database schemas, optimize queries, and plan data infrastructure
parameters:
  - name: db_type
    description: Type of database (postgresql, mysql, mongodb, sqlite)
    required: true
  - name: project_type
    description: Project context for naming conventions
    default: "app"
  - name: normalization_level
    description: Database normalization level (1nf, 2nf, 3nf, bcnf)
    default: "3nf"
---
Design a database schema for {{db_type}}:
## Entities & Relationships
- Define entities/collections needed
- Specify attributes/fields for each entity
- Identify primary keys and foreign keys
- Map relationships (1:1, 1:N, N:M)

## Schema Design
- Tables/collections structure
- Data types for each column/field
- Constraints (NOT NULL, UNIQUE, CHECK, DEFAULT)
- Indexes for query optimization
- Partitioning strategy if applicable

## Normalization
Target: {{normalization_level}}
- Eliminate redundant data
- Ensure data integrity
- Balance normalization with performance

## Query Optimization
- Identify frequently queried fields
- Plan appropriate indexes
- Consider query patterns from the application
- Optimize for read/write ratios

## Security
- Access control and row-level security
- Encryption at rest and in transit
- Backup and recovery strategy
- Data retention policies

Output schema as:
- ERD or relationship diagram description
- DDL/DML statements for {{db_type}}
- Migration script format
- Documentation of relationships and constraints
