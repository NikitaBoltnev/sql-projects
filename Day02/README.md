# Day 02 — SQL Bootcamp

## Deep Diving into JOINs in SQL

### Implementation 00: Outer Joins for Missing Data
Used LEFT JOIN to identify pizzerias that have not been visited by people, demonstrating how to find gaps in relationships between tables without using restricted clauses like IN or EXISTS.

### Implementation 01: Date Range Gap Analysis
Implemented generate_series to create a date sequence and identified missing visit dates for specific persons between January 1-10, 2022. Practiced date generation and anti-join patterns.

### Implementation 02: Comprehensive FULL JOIN with NULL Handling
Created a FULL JOIN between persons and pizzerias with visit date filtering, demonstrating complete relationship analysis. Used COALESCE for NULL value replacement with '-' and complex multi-column ordering.

### Implementation 03: CTE Pattern Conversion
Rewrote the date gap analysis using Common Table Expressions (CTE), separating the date generation logic into a named subquery for better readability and maintainability.

### Implementation 04: Multi-Table Filtering with Specific Conditions
Built a query to find all pizzerias offering mushroom or pepperoni pizzas, joining menu and pizzeria tables with specific product filtering and sorted output.

### Implementation 05: Basic Demographic Filtering
Implemented simple filtering for females over age 25 with alphabetical sorting, focusing on clean data selection from a single table.

### Implementation 06: Person-Specific Order History
Created a multi-table join to find pizza orders specifically by Denis or Anna, connecting person, order, menu, and pizzeria tables with precise filtering.

### Implementation 07: Complex Multi-Table Query with Multiple Conditions
Built an advanced query joining four tables (person, visit, menu, pizzeria) to find where Dmitriy visited on a specific date with price constraints, demonstrating complex business logic.

### Implementation 08: Geographic and Product-Based Filtering
Combined geographic filtering (Moscow/Samara) with product preferences (pepperoni/mushroom) across multiple tables, using IN clauses for efficient multi-value matching.

### Implementation 09: Set-Based Analysis with Multiple Conditions
Used INTERSECT to find women who ordered both pepperoni AND cheese pizzas, demonstrating set operations for complex conditional requirements.

### Implementation 10: Self-Join for Relationship Discovery
Implemented a self-join on the person table to find people sharing addresses, with careful handling to avoid duplicate pairs and proper multi-column ordering.