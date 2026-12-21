{{ config(materialized='table', schema='gold') }}

SELECT
    STORE_ID,
    DEPT_ID,
    SALES_DATE AS DATE_KEY,
    WEEKLY_SALES,
    IS_HOLIDAY
FROM {{ ref('stg_department') }}
