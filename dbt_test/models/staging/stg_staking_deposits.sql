{{ config(materialized='view') }}

SELECT
    DATE_TRUNC(block_time, DAY) AS deposit_date,
    tx_from AS wallet_address,
    amount_staked AS eth_amount,
    validator_pubkey
FROM {{ source('ethereum', 'staking_deposits') }}
WHERE tx_from IS NOT NULL
