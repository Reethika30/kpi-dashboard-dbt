with source as (
    select * from {{ ref('raw_subscriptions') }}
)
select
    subscription_id,
    customer_id,
    plan_name,
    monthly_price,
    cast(start_date as date) as start_date,
    cast(end_date as date) as end_date,
    status,
    case when status = 'cancelled' then 1 else 0 end as is_churned
from source
