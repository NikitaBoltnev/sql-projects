# Day 05 — SQL Bootcamp

## I Improved My SQL Query! Please, Provide Proof!

### Implementation 00: Foreign Key Indexing Strategy
Created B-Tree indexes for all foreign key columns in the database following the naming convention `idx_{table_name}_{column_name}`. This improves join performance and maintains referential integrity.

### Implementation 01: Index Performance Validation
Executed a join query between menu and pizzeria tables and used EXPLAIN ANALYZE to demonstrate index usage. Provided evidence of index scans replacing sequential scans, proving index effectiveness.

### Implementation 02: Functional Index Implementation
Created a functional B-Tree index `idx_person_name` that stores person names in uppercase. Demonstrated its usage with EXPLAIN ANALYZE showing index scans for uppercase name queries.

### Implementation 03: Multi-Column Composite Index
Built a composite B-Tree index `idx_person_order_multi` on (person_id, menu_id) columns to optimize queries filtering on both fields. Provided proof of "Index Only Scan" for the target query.

### Implementation 04: Unique Constraint Enforcement
Implemented a unique B-Tree index `idx_menu_unique` on (pizzeria_id, pizza_name) to enforce data uniqueness. Demonstrated constraint validation and query performance improvement.

### Implementation 05: Partial Unique Index
Created a partially unique index `idx_person_order_order_date` that enforces uniqueness on (person_id, menu_id) only for orders placed on '2022-01-01'. Showcased conditional uniqueness constraints.

### Implementation 06: Query Performance Optimization
Analyzed a complex window function query and designed an optimal covering index `idx_1` to improve execution time. Provided before/after EXPLAIN ANALYZE output showing significant performance gains from index-only scans and reduced sorting operations.
