# Day 09 — SQL Bootcamp

## RDBMS is Not Just Tables

### Implementation 00: INSERT Operation Auditing
Created a comprehensive audit system for INSERT operations by implementing:
- `person_audit` table with timestamp tracking and event type classification
- Database trigger function `fnc_trg_person_insert_audit` to capture new row data
- Database trigger `trg_person_insert_audit` configured for AFTER INSERT on person table
Successfully tested with INSERT statement, proving audit trail functionality

### Implementation 01: UPDATE Operation Auditing
Extended the audit system to handle UPDATE operations by creating:
- Trigger function `fnc_trg_person_update_audit` to capture OLD state values before changes
- Trigger `trg_person_update_audit` for AFTER UPDATE events
Verified functionality with multiple UPDATE statements, demonstrating complete change history tracking

### Implementation 02: DELETE Operation Auditing
Completed the audit framework by adding DELETE operation tracking:
- Trigger function `fnc_trg_person_delete_audit` to preserve deleted row data
- Trigger `trg_person_delete_audit` for AFTER DELETE events
Tested with DELETE statement, ensuring no data loss for removed records

### Implementation 03: Consolidated Audit System
Refactored the audit implementation into a unified approach:
- Single trigger function `fnc_trg_person_audit` with IF-ELSE logic for I/U/D events
- Consolidated trigger `trg_person_audit` handling all DML operations
- Cleaned up previous implementation by removing old triggers and functions
- Verified comprehensive audit trail across INSERT, UPDATE, DELETE operations

### Implementation 04: SQL Function-Based Data Segmentation
Replaced database views with SQL functions for gender-based data separation:
- `fnc_persons_female()` returning female persons as virtual table
- `fnc_persons_male()` returning male persons as virtual table
Demonstrated function-based data access patterns

### Implementation 05: Parameterized SQL Function
Created a generic parameterized function `fnc_persons()` with:
- IN parameter pgender with default value 'female'
- Flexible querying supporting both specified and default parameters
- Elimination of redundant gender-specific functions

### Implementation 06: PL/pgSQL Function with Business Logic
Implemented a sophisticated PL/pgSQL function `fnc_person_visits_and_eats_on_date()` featuring:
- Multiple IN parameters with default values (person, price, date)
- Complex business logic combining visit history and price filtering
- JOIN operations across multiple tables (person, visit, menu, pizzeria)
- Flexible parameter usage supporting various query scenarios

### Implementation 07: Array Processing Function
Developed a mathematical function `func_minimum()` that:
- Accepts VARIADIC array parameter of numbers
- Calculates and returns the minimum value from the array
- Demonstrates advanced parameter handling and array operations

### Implementation 08: Algorithmic Function with Table Return
Created a Fibonacci sequence generator `fnc_fibonacci()` featuring:
- Input parameter pstop with default value 10
- Returns a table of Fibonacci numbers less than the stopping value
- Implements mathematical algorithm within database function
- Supports both parameterized and default invocations
