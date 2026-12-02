# Music Store Database

Oracle database for a music store (CDs, DVDs, vinyl, cassettes): products, stock, clients, employees and sales.
Semester project for the Databases course at TU-Varna.

## Data model

13 normalized tables:

- **Catalog:** `m_product`, `m_type`, `m_genre`, `m_artist`, `m_musiccompany`
- **Stock:** `Available_Product`
- **People:** `client`, `employee`, `position`
- **Address:** `City` → `Street` → `client`
- **Sales:** `sales` and `Sales_items` (junction table for the M:N relation between sales and products, composite primary key)

The model was designed in Oracle SQL Developer Data Modeler.

## Files

| File | Contents |
|---|---|
| `sql/01_create_tables.sql` | DDL: tables, primary and foreign keys |
| `sql/02_sample_data.sql` | Sample data (15 products, 30 sales, 53 sale items) |
| `sql/03_reports.sql` | Searches and reports (JOIN, WHERE, ORDER BY, GROUP BY, top-N with ROWNUM) |
| `sql/04_plsql.sql` | Trigger that checks and reduces stock on each sale; procedure `add_sale`; cursor-based report `client_sales_report` |
| `sql/05_plsql_tests.sql` | Tests for the trigger and the procedures (sales are rolled back) |
| `sql/00_reset_data.sql` | Deletes all rows so the sample data can be reloaded |

## How to run

Fresh schema: `01` → `02` → `04` → `03`  
Reload data: `00` → `02`

Compatible with Oracle 11g and later (all identifiers ≤ 30 characters).
