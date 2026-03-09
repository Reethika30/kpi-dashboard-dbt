with source as (
    select * from {{ ref('raw_transactions') }}
)
select
    transaction_id,
    customer_id,
    cast(transaction_date as date) as transaction_date,
    amount,
    transaction_type,
    date_trunc('month', cast(transaction_date as date)) as transaction_month
from source
