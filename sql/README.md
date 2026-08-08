# SQL Business Analytics Module

This folder contains the PostgreSQL assets for Phase 4 of the digital payment analytics project.

## Database Overview

- Database name: `digital_payment_db`
- Primary table: `public.transactions`
- Source file: `data/processed/payment_transactions_processed.csv`

## Folder Structure

- `schema/` - database, table, and index creation scripts
- `data_loading/` - CSV import scripts
- `validation/` - data quality checks
- `business_queries/` - KPI and business analytics queries
- `advanced_queries/` - CTE and window function practice
- `views/` - reusable reporting views
- `stored_procedures/` - optional helper functions

## Suggested Run Order

1. Run `schema/01_create_database.sql` from a PostgreSQL session connected to the `postgres` database.
2. Connect to `digital_payment_db`.
3. Run `schema/02_create_tables.sql`.
4. Run `schema/03_indexes.sql`.
5. Run `data_loading/04_import_data.sql`.
6. Run `validation/01_validation.sql`.
7. Run the business query scripts in `business_queries/`.
8. Run `advanced_queries/01_advanced_queries.sql`.
9. Run `views/create_views.sql`.
10. Optionally run `stored_procedures/create_procedures.sql`.

## Notes

- The cleaned CSV includes derived columns such as `sender_balance_change`, `receiver_balance_change`, `hour`, `day`, `large_transaction`, `zero_origin_balance`, and `zero_destination_balance`.
- The scripts are written for PostgreSQL and use standard analytic SQL patterns that work well in pgAdmin or `psql`.

## Key Business Questions Covered

- What are the core KPI totals?
- Which transaction types dominate volume and value?
- How do fraud patterns vary by type, time, and sender?
- Which customers are most active or highest value?
- How do balances behave across transaction types and customer groups?

