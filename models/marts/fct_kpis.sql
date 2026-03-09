with cm as (select * from {{ ref('int_customer_metrics') }})
select
    count(case when is_churned = 1 then 1 end)::float / nullif(count(*), 0) as churn_rate,
    1 - (count(case when is_churned = 1 then 1 end)::float / nullif(count(*), 0)) as retention_rate,
    sum(lifetime_revenue)::float / nullif(count(case when subscription_status = 'active' then 1 end), 0) as arpu,
    (sum(lifetime_revenue)::float / nullif(count(case when subscription_status = 'active' then 1 end), 0)) * avg(tenure_months) as estimated_ltv,
    count(*) as total_customers,
    count(case when subscription_status = 'active' then 1 end) as active_customers,
    count(case when is_churned = 1 then 1 end) as churned_customers,
    sum(lifetime_revenue) as total_revenue,
    current_timestamp() as calculated_at
from cm
