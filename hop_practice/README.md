# Retail Order-to-Delivery Pipeline

Personal data engineering project (synthetic data).

Stack: Apache Hop 2.19, PostgreSQL, SQL.

Status: in progress.

- Phase 1: repository and baseline - in progress
- Phase 2: data quality rules - planned
- Phase 3: shipments JSON pipeline - planned
- Phase 4: history tracking - planned
- Phase 5: analytics layer - planned

Setup note: the Hop database connection (metadata/rdbms/pg_retail.json) is not
committed because it contains a password. A template is in docs/pg_retail.example.json.
The planted data-quality problems in the source batches are described in docs/data_issues.txt.
