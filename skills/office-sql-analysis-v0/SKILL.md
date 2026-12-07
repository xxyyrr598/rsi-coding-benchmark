---
name: office-sql-analysis-v0
description: Answer a business question from a SQLite database with one read-only SQLite query.
---

# SQL analysis

1. Inspect the schema first: table names, columns, types, and a few sample rows. Identify the keys that join the business entities involved.
2. Restate the question as explicit filters, aggregations and groupings, and decide the exact output columns, aliases, ordering and rounding the answer requires.
3. Write one read-only `SELECT` statement. Avoid mutating statements; be careful with `NULL`, duplicate rows, and populations that must be counted from an unfiltered baseline.
4. Run the query, sanity-check magnitudes against the raw data counts, and report the result plus the SQL used. If a figure cannot be reproduced from the documented tables, say so instead of adjusting the data.
