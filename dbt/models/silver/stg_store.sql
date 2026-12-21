{{ config(materialized='view') }}

SELECT
    STORE::INT AS STORE_ID,
    TYPE AS STORE_TYPE,
    SIZE AS STORE_SIZE

FROM {{ source('walmart_bronze', 'STORES_RAW') }}
