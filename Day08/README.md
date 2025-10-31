# Day 08 — SQL Bootcamp

## Isolation is One of ACID Properties

### Implementation 00: Basic Transaction Visibility
Demonstrated transaction isolation by showing that changes in one session are not visible to other sessions until COMMIT is executed. Used two parallel psql sessions to prove that uncommitted changes remain private to the transaction.

### Implementation 01: Lost Update Anomaly in Read Committed
Reproduced the Lost Update anomaly where two concurrent transactions overwrite each other's changes. Under READ COMMITTED isolation, both sessions successfully updated the same row, with the second update overwriting the first, demonstrating the lost update problem.

### Implementation 02: Lost Update Prevention in Repeatable Read
Tested the same Lost Update scenario under REPEATABLE READ isolation level. Observed that PostgreSQL prevents the anomaly by throwing a serialization error when the second transaction tries to update the same row, thus maintaining data consistency.

### Implementation 03: Non-Repeatable Reads in Read Committed
Demonstrated Non-Repeatable Reads anomaly where a transaction sees different data when reading the same row twice due to concurrent updates. Under READ COMMITTED, the second read within the same transaction returned updated data from another session.

### Implementation 04: Non-Repeatable Read Prevention in Serializable
Tested Non-Repeatable Reads under SERIALIZABLE isolation level. Observed that this highest isolation level maintains consistent reads within a transaction by preventing visibility of concurrent changes from other sessions.

### Implementation 05: Phantom Reads in Read Committed
Reproduced Phantom Reads anomaly where new rows inserted by concurrent transactions become visible within an ongoing transaction. Under READ COMMITTED, aggregate queries returned different results when repeated due to newly inserted data.

### Implementation 06: Phantom Read Prevention in Repeatable Read
Tested Phantom Reads under REPEATABLE READ isolation level. Verified that this isolation level prevents phantom reads by maintaining a consistent snapshot of the database throughout the transaction, ensuring repeatable aggregate results.

### Implementation 07: Deadlock Reproduction and Resolution
Intentionally created a deadlock scenario by having two sessions acquire locks in reverse order. Demonstrated how PostgreSQL automatically detects and resolves deadlocks by aborting one of the transactions with a deadlock detection error message.