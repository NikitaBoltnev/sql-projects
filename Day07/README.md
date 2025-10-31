# Day 07 — SQL Bootcamp

## Aggregated Data is More Informative, Isn't It?

### Implementation 00: Basic Visit Count Aggregation
Created a SQL query that counts visits per person using GROUP BY and COUNT aggregation. Implemented multi-column sorting with visits in descending order and person_id in ascending order for clear data presentation.

### Implementation 01: Top Visitor Identification with Name Resolution
Enhanced the visit count query to display actual person names instead of IDs and limited results to top 4 visitors using LIMIT. Combined aggregation with JOIN operations to enrich data with meaningful identifiers.

### Implementation 02: Dual-Metric Restaurant Popularity Analysis
Developed a UNION-based query that combines restaurant popularity metrics from both visits and orders data sources. Added action_type column to distinguish between visit-based and order-based counts, with appropriate sorting.

### Implementation 03: Comprehensive Restaurant Performance Metrics
Created a sophisticated query that merges visit and order statistics using FULL JOIN to ensure all pizzerias are represented. Calculated total engagement metrics and implemented complex multi-column sorting.

### Implementation 04: Conditional Aggregation with HAVING Clause
Implemented filtering at the aggregation level using HAVING clause to identify frequent visitors (>3 visits), demonstrating the difference between WHERE (row-level) and HAVING (group-level) filtering.

### Implementation 05: Distinct Customer Identification
Used DISTINCT to identify unique customers who placed orders, avoiding GROUP BY as restricted. Combined JOIN operations with DISTINCT to resolve person names from order data.

### Implementation 06: Comprehensive Business Intelligence Metrics
Built a multi-faceted aggregation query calculating order volume, price statistics (average, max, min) for each pizzeria. Applied ROUND function for clean financial reporting and comprehensive sorting.

### Implementation 07: Global Performance Benchmarking
Calculated overall average rating across all pizzerias using AVG aggregation with precise rounding to 4 decimal places, providing a high-level performance indicator.

### Implementation 08: Geographic Business Analysis
Created a location-based analysis linking person addresses with their local pizzeria visit patterns. Used JOINs across multiple tables to connect geographic and business data with proper multi-level sorting.

### Implementation 09: Advanced Demographic Calculations
Implemented complex mathematical formulas involving multiple aggregation functions (MAX, MIN, AVG) with arithmetic operations. Added conditional logic to compare calculated formula results against averages, demonstrating advanced analytical capabilities.
