select churn_rate from {{ ref('fct_kpis') }} where churn_rate < 0 or churn_rate > 1
