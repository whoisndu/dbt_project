{{ config(
    materialized='incremental',
    unique_key='deposit_date'
) }}

SELECT
    deposit_date,
    wallet_address,
    SUM(eth_amount) AS daily_staked_eth,
    COUNT(*) AS deposit_count
FROM {{ ref('stg_staking_deposits') }}

{% if is_incremental() %}
    WHERE deposit_date > (SELECT MAX(deposit_date) FROM {{ this }})
{% endif %}

GROUP BY 1, 2
