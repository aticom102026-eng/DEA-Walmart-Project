# Walmart Analysis

## Objective

Build dimension and fact tables in Snowflake using dbt and use Python for data visualization.

## Source Files

-   fact.csv
-   stores.csv
-   department.csv

## Architecture

CSV Files ↓ Snowflake Raw Tables ↓ DBT Transformations ↓ Dimension Tables Fact Tables ↓ Python Visualizations

An end-to-end analytics engineering project built natively inside **Snowflake (Snowsight)** using **dbt Projects on Snowflake** and Python for data visualization.  **Streamlit in Snowflake** is viable for data visualization also . Raw Walmart retail data is transformed into a validated Gold star schema (`SNOWFLAKE_LEARNING_DB.WALMART_GOLD`), Python and pyplot, seaborn libraries help with rendering sales reports.

## Architecture Overview

![Architecture](images/architecture.png)

```text
Raw CSV Files (data/)
        │
        ▼
Staging Views (dbt - models/staging/)
  ├── STG_DEPARTMENT
  ├── STG_STORE
  └── STG_FACT
        │
        ▼
Gold Star Schema Tables (dbt - models/gold/ -> SNOWFLAKE_LEARNING_DB.WALMART_GOLD)
  ├── WALMART_DATE_DIM      (Dimension)
  ├── WALMART_STORE_DIM     (Dimension)
  └── WALMART_FACT_TABLE    (Fact)
        │
        ▼
Automated Data Quality Tests (dbt test via models/gold/schema.yml)
        │
        ▼
Python Notebook for Reporting - the charts.ipynb file is in \charts folder

Successfully Investigated Interactive Python Reporting (Streamlit in Snowflake - reporting/streamlit_app.py)
```

## Project Structure

```text
walmart-project/
├── data/
│   ├── department.csv
│   ├── stores.csv
│   └── fact.csv
├── dbt/
│   ├── dbt_project.yml
│   └── models/
│       ├── silver/
│       │   ├── STG_DEPARTMENT.sql
│       │   ├── STG_STORE.sql
│       │   └── STG_FACT.sql
│       └── gold/
│           ├── WALMART_DATE_DIM.sql
│           ├── WALMART_STORE_DIM.sql
│           ├── WALMART_FACT_TABLE.sql
│           └── schema.yml
├── reporting/
│   └── streamlit_app.py
├── images/
│   ├── dbt_dag.png
│   └── dashboard.png
├── .gitignore
└── README.md
```

## Tech Stack

* **Cloud Data Platform:** Snowflake (`SNOWFLAKE_LEARNING_DB`, schema `WALMART_GOLD`)
* **Transformation & Testing:** dbt Projects on Snowflake (Snowsight Workspaces)
* **Reporting & Visualization:** Python, pandas, and mapplotlib, pyplot, and seaborn libraries.
* **Version Control:** Git & GitHub

## Data Model (Gold Star Schema)

All Gold layer models are materialized as physical tables inside `SNOWFLAKE_LEARNING_DB.WALMART_GOLD` via `dbt/dbt_project.yml`:

| Table | Role | Purpose |
| :--- | :--- | :--- |
| `WALMART_DATE_DIM` | Dimension | Calendar attributes keyed by `DATE_KEY` for time-series and holiday slicing |
| `WALMART_STORE_DIM` | Dimension | Store-level attributes keyed by `STORE_ID` |
| `WALMART_FACT_TABLE` | Fact | Weekly sales metrics (`STORE_ID`, `DEPT_ID`, `DATE_KEY`, `WEEKLY_SALES`, `IS_HOLIDAY`) |

## Data Quality & Validation

Before powering downstream reports, the `WALMART_GOLD` star schema is verified with both Snowflake reconciliation queries and automated dbt generic tests defined in `dbt/models/gold/schema.yml`:

| Validation Check | Target Table(s) | Method | Expected Result |
| :--- | :--- | :--- | :--- |
| **Row Count Reconciliation** | Staging views vs. Gold tables | Snowflake `COUNT(*)` comparison | Matching record counts |
| **Primary Key Uniqueness** | `WALMART_DATE_DIM`, `WALMART_STORE_DIM` | dbt `unique` & `not_null` tests | 0 duplicate or null keys |
| **Referential Integrity** | `WALMART_FACT_TABLE` -> Dimensions | dbt `relationships` test (`LEFT JOIN`) | 0 orphan foreign keys |

## Python Reporting (using mapplotlib.pyplot, seaborn libraries)

Python code in charts/charts.ipynb renders data visualizations.  Also, `reporting/streamlit_app.py` connects directly through Snowflake's active Snowpark session (`get_active_session()`) with no hardcoded credentials. It joins `WALMART_FACT_TABLE` with `WALMART_DATE_DIM` and `WALMART_STORE_DIM` to display:

* Total weekly sales, active store count, and holiday record KPIs
* Total sales breakdown by store
* Holiday vs. non-holiday sales comparison

![Walmart Sales Data Visualizations](https://github.com/aticom102026-eng/DEA-Walmart-Project/blob/main/images/data-visualizations.png)

## How to Reproduce in Snowsight

1. **Load Source Data:** Upload the CSV files from `data/` into tables inside `SNOWFLAKE_LEARNING_DB`.
2. **Open dbt Workspace:** Open the project in Snowsight under **Workspaces**, ensuring `dbt_project.yml` and a workspace `profiles.yml` (targeting `SNOWFLAKE_LEARNING_DB.WALMART_GOLD`) sit in the dbt root folder.
3. **Build Models:** Open any `.sql` model file to reveal the bottom dbt command bar, select **`Run`**, and execute to build the staging views and Gold tables.
4. **Run Validation Tests:** Switch the bottom dbt command dropdown to **`Test`** and execute to run all `unique`, `not_null`, and `relationships` checks in `dbt/models/gold/schema.yml`. Inspect results in the **Output** and **DAG** tabs.
5. **Launch the Report:** Navigate to **charts folder, and click **Run**.
6. The \images folder will show images of the architecture and data visualizations.


-- End --
