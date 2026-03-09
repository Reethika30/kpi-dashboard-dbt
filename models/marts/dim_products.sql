select distinct
    plan_name, monthly_price,
    case
        when monthly_price >= 70 then 'Premium Tier'
        when monthly_price >= 40 then 'Standard Tier'
        else 'Basic Tier'
    end as price_tier
from {{ ref('stg_subscriptions') }}
