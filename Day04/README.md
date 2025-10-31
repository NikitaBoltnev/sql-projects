# Day 04 — SQL Bootcamp

## Snapshots, Virtual Tables… What is Going On?

### Implementation 00: Gender-Based Database Views
Created two database views `v_persons_female` and `v_persons_male` that filter and separate person data by gender, demonstrating basic view creation for data segmentation.

### Implementation 01: Unified View Querying
Used the previously created gender-based views in a UNION operation to combine female and male person names into a single sorted list, showing how views can simplify complex queries.

### Implementation 02: Date Generation View
Implemented a view `v_generated_dates` using generate_series to store a sequence of dates from January 1-31, 2022, creating a reusable date dimension for temporal analysis.

### Implementation 03: Missing Date Analysis Using Views
Leveraged the date generation view to identify days in January 2022 when no visits occurred, demonstrating how views enable complex temporal gap analysis.

### Implementation 04: Symmetric Set Operations
Created a view `v_symmetric_union` implementing the mathematical formula (R - S)∪(S - R) using EXCEPT and UNION operations on person_visits data from different dates, showcasing advanced set theory applications.

### Implementation 05: Discount Calculation View
Built a comprehensive view `v_price_with_discount` that joins multiple tables and calculates discounted prices with proper type conversion, demonstrating business logic encapsulation in views.

### Implementation 06: Materialized View for Performance
Created a materialized view `mv_dmitriy_visits_and_eats` that pre-computes and stores query results for Dmitriy's affordable pizza visits, optimizing performance for frequently accessed data.

### Implementation 07: Materialized View Refresh
Implemented a data modification scenario where new visit data is added, followed by refreshing the materialized view to maintain data consistency, demonstrating view maintenance procedures.

### Implementation 08: Database Cleanup
Executed DROP operations to remove all created views and materialized views, practicing proper database object management and cleanup procedures.
