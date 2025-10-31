# Day 01 — SQL Bootcamp

## First Steps Working with Sets and JOINs in SQL

### Implementation 00: UNION Operation
Created a SQL statement that combines menu and person data into a single result set using UNION. Practiced combining different tables with consistent column naming and ordering by multiple columns.

### Implementation 01: UNION with Custom Ordering
Modified the previous UNION query by removing object_id column and implementing custom ordering logic - first sorting person names, then pizza names. Maintained duplicate records as required.

### Implementation 02: Unique Values without DISTINCT
Implemented a query to retrieve unique pizza names in descending order without using DISTINCT, GROUP BY, HAVING, or JOIN operations. Demonstrated alternative approaches to deduplication.

### Implementation 03: Intersection with INTERSECT
Used INTERSECT operation to find common rows between person_order and person_visits tables where persons both visited pizzerias and ordered pizza on the same day. Applied multi-column ordering.

### Implementation 04: Set Difference with EXCEPT
Implemented set difference operation using EXCEPT to find person_id values present in person_order but not in person_visits for January 7, 2022, while preserving duplicates.

### Implementation 05: Cartesian Product
Created a CROSS JOIN between person and pizzeria tables to generate all possible combinations. Demonstrated understanding of Cartesian product and multi-column ordering.

### Implementation 06: Enhanced Intersection with Person Names
Extended Exercise #03 solution by replacing person identifiers with actual person names using JOIN operations. Modified ordering to use person names instead of IDs.

### Implementation 07: Formatted JOIN Results
Implemented INNER JOIN between person_order and person tables with formatted output combining name and age. Practiced string formatting and multi-column sorting.

### Implementation 08: NATURAL JOIN Conversion
Rewrote the JOIN query from Exercise #07 using NATURAL JOIN syntax, demonstrating equivalent results with more concise syntax while understanding its limitations.

### Implementation 09: Alternative Subquery Approaches
Created two different SQL statements to find pizzerias not visited by people:
- First using IN with subquery
- Second using EXISTS with correlated subquery
Demonstrated understanding of different subquery approaches.

### Implementation 10: Multi-Table JOIN
Built a comprehensive three-table JOIN query connecting person, menu, and pizzeria tables to show who ordered which pizza from which pizzeria. Applied complex multi-column ordering across all result columns.