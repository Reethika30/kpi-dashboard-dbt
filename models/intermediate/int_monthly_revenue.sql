select
    transaction_month,
    count(distinct customer_id) as active_customers,
    sum(amount) as total_revenue,
    sum(amount) / nullif(count(distinct customer_id), 0) as arpu
from {{ ref('stg_transactions') }}
group by transaction_month
order by transaction_month
