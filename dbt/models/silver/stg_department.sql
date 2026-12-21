{{ config(materialized='view') }}

SELECT
    STORE::INT AS STORE_ID,
    DEPT::INT AS DEPT_ID,
    DATE AS SALES_DATE,
    WEEKLY_SALES::NUMBER(18, 2) AS WEEKLY_SALES,
    ISHOLIDAY AS IS_HOLIDAY

FROM {{ source('walmart_bronze', 'DEPARTMENT_RAW') }}
