# Walmart Analysis Project

## Requirements Overview


## Architecture

You have received three CSV source files. Treat them as files another team dropped into an AWS S3 bucket. Your tasks are:

1. Upload the CSV files to AWS S3.
2. Move them from S3 into Snowflake, using either the `COPY` command or dbt. dbt is recommended.
3. Transform the data according to the requirements below.

## Data Layers

- **Bronze (raw):** The three CSVs, once loaded into Snowflake, become raw tables. They are an exact copy of what was in S3.
- **Target:** From the three raw tables, build three target tables: two dimensions and one fact.

| Target table | SCD type |
|---|---|
| `Walmart_Date_Dim` | Type 1 |
| `Walmart_Store_Dim` | Type 1 |
| `Walmart_Fact` | Type 2 |

You will implement SCD Type 1 and Type 2 in dbt, as covered earlier in the course. The `insert_date` and `update_date` columns, highlighted in yellow in the document, are audit columns. You create them manually to track the SCD logic.

## Table Requirements

### Walmart_Store_Dim

**Columns:** `store_id`, `department_id`, `store_type`, `store_size`, `insert_date`, `update_date`

- `stores.csv` has `store_id`, `type` and `size`, but no `department_id`.
- Get `department_id` from the department table by joining it to the stores table in Snowflake.

### Walmart_Date_Dim

**Columns:** `date_id`, `store_date`, `is_holiday`, `insert_date`, `update_date`

- The source department file has no `date_id`, so generate a surrogate key with `ROW_NUMBER()`, `MD5`, or a similar function.
- Each date has an `is_holiday` flag (true or false).
- Keep exactly one unique row per date.

### Walmart_Fact

- Join the new `Walmart_Store_Dim` and `Walmart_Date_Dim` tables with the raw fact data from the source files.
- Build the table using SCD Type 2.

## Reporting Layer

Use Python for reporting instead of Tableau. Connecting Python directly to Snowflake teaches you more. Resources on setting up the connection are already provided.

## Support

If you have questions, reach out directly or join the group calls. Any Subject Matter Expert (SME) can explain these projects further.
