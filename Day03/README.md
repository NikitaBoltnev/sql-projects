# Day 03 — SQL Bootcamp

## Continuing to JOIN and Make Changes in Data

### Implementation 00: Person-Specific Price Range Analysis
Created a multi-table query to find Kate's pizza visits within a specific price range (800-1000 rubles), joining person, visit, menu, and pizzeria tables with precise filtering and multi-column sorting.

### Implementation 01: Anti-Join for Unordered Menu Items
Used NOT EXISTS to identify menu items that have never been ordered, demonstrating anti-join patterns without using explicit JOIN syntax as restricted.

### Implementation 02: Extended Unordered Items Analysis
Built upon the previous query to display detailed information about unordered pizzas including names, prices, and pizzeria names, with proper sorting.

### Implementation 03: Gender-Based Visit Analysis with Duplicates
Implemented a complex analysis comparing male vs female visits to pizzerias using UNION ALL to preserve duplicates, with gender-based counting and comparison logic.

### Implementation 04: Exclusive Gender-Based Order Analysis
Used EXCEPT operations to find pizzerias ordered exclusively by women or exclusively by men, then combined results with UNION while eliminating duplicates.

### Implementation 05: Visit vs Order Discrepancy Analysis
Created a query to find pizzerias that Andrey visited but never ordered from, using EXCEPT to identify the gap between visits and orders.

### Implementation 06: Cross-Pizzeria Price Comparison
Implemented a self-join on the menu table to find identical pizzas with the same price at different pizzerias, demonstrating advanced comparison techniques.

### Implementation 07: Basic Data Insertion
Performed INSERT operation to add a new "greek pizza" to the menu with fixed identifiers, practicing basic data modification.

### Implementation 08: Dynamic Data Insertion with Calculated Values
Enhanced the insertion pattern by dynamically calculating the new pizza ID using maximum value + 1 formula and retrieving pizzeria ID via subquery.

### Implementation 09: Multiple Record Insertion
Inserted multiple visit records for Denis and Irina using a single INSERT statement with value lists, practicing efficient batch operations.

### Implementation 10: Related Data Insertion with Subqueries
Implemented complex INSERT using subqueries to retrieve person IDs and menu ID dynamically, ensuring data integrity across related tables.

### Implementation 11: Data Update with Percentage Calculation
Performed UPDATE operation to modify pizza price using mathematical calculation (-10%), demonstrating data manipulation with expressions.

### Implementation 12: Bulk Insertion with Generate Series
Used advanced INSERT-SELECT pattern with generate_series to create orders for all persons on a specific date, practicing large-scale data operations without atomic inserts.

### Implementation 13: Data Cleanup Operations
Implemented DELETE operations to remove recently added orders and menu items, demonstrating proper data cleanup and maintenance procedures.