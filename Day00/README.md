# Day 00 — SQL Bootcamp

## First Steps into SQL World

### Implementation 00: Basic Filtering
Created a SELECT statement to retrieve all person names and ages from the city 'Kazan'. This exercise focused on basic WHERE clause usage for data filtering.

### Implementation 01: Conditional Filtering with Sorting
Built a query to select names and ages for all women from 'Kazan', with results sorted by name. Practiced combining multiple conditions with ORDER BY clause.

### Implementation 02: Range Queries with Different Syntax
Implemented two different SELECT statements to retrieve pizzerias with ratings between 3.5 and 5:
- First query using comparison operators (<=, >=)
- Second query using BETWEEN keyword
Both results ordered by pizzeria rating.

### Implementation 03: Complex Conditions with Date Ranges
Created a query that returns unique person identifiers who visited pizzerias between January 6-9, 2022 OR visited pizzeria with ID 2. Used DISTINCT and ORDER BY with date range conditions.

### Implementation 04: String Formatting and Concatenation
Built a SELECT statement that formats person information into a single string field 'person_information' following the pattern: "Name (age:X,gender:'Y',address:'Z')". Practiced string concatenation and formatting.

### Implementation 05: Subquery in SELECT Clause (with Restrictions)
Implemented a query using subquery in SELECT clause to find people who ordered specific menu items (13, 14, 18) on January 7, 2022. Successfully avoided using IN and JOIN operations as restricted.

### Implementation 06: Conditional Logic in SELECT
Extended previous solution by adding a calculated column 'check_name' that returns boolean based on whether person name is 'Denis'. Used CASE statement for conditional logic.

### Implementation 07: Age Interval Categorization
Created a query that categorizes persons into age intervals:
- Interval #1: 10-20 years
- Interval #2: 21-23 years  
- Interval #3: all others
Results sorted by the calculated interval_info column.

### Implementation 08: Even Number Filtering
Built a SELECT statement that filters records from person_order table where identifier is an even number, using modulus operation. Results ordered by identifier.

### Implementation 09: Complex Subquery with Multiple Restrictions
Implemented a sophisticated query using subqueries in SELECT and FROM clauses to retrieve person and pizzeria names from visits between January 7-9, 2022. Successfully avoided JOIN operations while achieving the required result with proper ordering.