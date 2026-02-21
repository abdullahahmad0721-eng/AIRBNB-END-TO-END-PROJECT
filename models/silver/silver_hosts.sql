{{ config(
    materialized = 'incremental',
    unique_key = 'host_id',
) }}

SELECT 
    host_id,
    host_name,
    host_since,
    is_superhost,
    TRY_TO_NUMBER(response_rate) as response_rate,
      CASE
        WHEN TRY_TO_NUMBER(response_rate) < 20 THEN '★'
        WHEN TRY_TO_NUMBER(response_rate) < 40 THEN '★★'
        WHEN TRY_TO_NUMBER(response_rate) < 60 THEN '★★★'
        WHEN TRY_TO_NUMBER(response_rate) < 80 THEN '★★★★'
        ELSE '★★★★★'
    END AS response_rate_stars,
    created_at

    FROM {{ ref("bronze_hosts") }}

