# Day 06 — SQL Bootcamp

## Let's Improve Customer Experience

### Implementation 00: Discount System Database Design
Designed and implemented a new relational table `person_discounts` to store personalized discount information. Created proper primary key, foreign key constraints with standardized naming convention (`fk_person_discounts_person_id`, etc.), and appropriate numeric data type for discount percentages.

### Implementation 01: Dynamic Discount Calculation and Population
Developed an INSERT-SELECT statement using window functions (ROW_NUMBER) to generate primary keys while calculating personalized discounts based on order frequency:
- 1 order: 10.5% discount
- 2 orders: 22% discount  
- 3+ orders: 30% discount
Used aggregate counting and conditional logic to determine discount tiers.

### Implementation 02: Discount-Aware Order Reporting
Created a comprehensive SQL query that joins multiple tables (person, menu, pizzeria, person_discounts) to display order history with both original prices and discounted prices. Implemented proper price calculation with percentage discounts and sorted results for readability.

### Implementation 03: Data Integrity with Unique Index
Built a multi-column unique index `idx_person_discounts_unique` on (person_id, pizzeria_id) to prevent duplicate discount entries. Provided EXPLAIN ANALYZE proof demonstrating index usage for constraint enforcement.

### Implementation 04: Comprehensive Constraint System
Enhanced table structure with multiple constraints:
- NOT NULL constraints for critical columns (person_id, pizzeria_id, discount)
- Default value of 0% for discounts
- Range validation ensuring discounts stay between 0-100%
Used standardized constraint naming for maintainability.

### Implementation 05: Data Documentation and Governance
Added comprehensive comments to both the `person_discounts` table and its columns, documenting the business purpose (personalized customer discount system) and explaining each attribute's role in the discount management process.

### Implementation 06: Automated Primary Key Management
Implemented a database sequence `seq_person_discounts` to automate primary key generation. Configured the sequence to start at the appropriate value (current max ID + 1) and set it as the default value for the id column, ensuring seamless future inserts without primary key conflicts.