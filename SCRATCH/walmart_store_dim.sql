{{ config(materialized='table', schema='gold') }}

SELECT DISTINCT
    STORE_ID,
    STORE_TYPE,
    STORE_SIZE
FROM {{ ref('stg_store') }}
