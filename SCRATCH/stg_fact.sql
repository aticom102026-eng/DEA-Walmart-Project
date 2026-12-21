{{ config(materialized='view') }}

SELECT
    STORE::INT AS STORE_ID,
    DATE AS FACT_DATE,
    TEMPERATURE,
    FUEL_PRICE,
    MARKDOWN1,
    MARKDOWN2,
    MARKDOWN3,
    MARKDOWN4,
    MARKDOWN5,
    CPI,
    UNEMPLOYMENT,
    ISHOLIDAY AS IS_HOLIDAY
FROM {{ source('walmart_bronze', 'FACT_RAW') }}
