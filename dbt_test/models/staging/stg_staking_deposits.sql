{{ config(materialized='view') }}

select
  current_date() as deposit_date,
  'demo_wallet' as wallet_address,
  32 as eth_amount,
  'demo_validator' as validator_pubkey