with customers as (
    select * from {{ ref('stg_customers') }}
),
subscriptions as (
    select * from {{ ref('stg_subscriptions') }}
),
transactions as (
    select
        customer_id,
        count(*) as total_transactions,
        sum(amount) as total_revenue,
        avg(amount) as avg_transaction_amount
    from {{ ref('stg_transactions') }}
    group by customer_id
)
select
    c.customer_id, c.customer_name, c.region, c.acquisition_channel, c.tenure_months,
    s.plan_name, s.monthly_price, s.status as subscription_status, s.is_churned,
    coalesce(t.total_transactions, 0) as total_transactions,
    coalesce(t.total_revenue, 0) as lifetime_revenue,
    coalesce(t.avg_transaction_amount, 0) as avg_transaction_amount
from customers c
left join subscriptions s on c.customer_id = s.customer_id
left join transactions t on c.customer_id = t.customer_id
