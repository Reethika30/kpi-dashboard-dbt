select
    customer_id, customer_name, region, acquisition_channel, tenure_months,
    plan_name, subscription_status, is_churned, lifetime_revenue, total_transactions,
    case
        when lifetime_revenue >= 500 then 'High Value'
        when lifetime_revenue >= 200 then 'Medium Value'
        else 'Low Value'
    end as customer_segment
from {{ ref('int_customer_metrics') }}
