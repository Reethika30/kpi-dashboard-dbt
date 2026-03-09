with source as (
    select * from {{ ref('raw_customers') }}
)
select
    customer_id,
    customer_name,
    email,
    cast(signup_date as date) as signup_date,
    region,
    acquisition_channel,
    datediff('month', cast(signup_date as date), current_date()) as tenure_months
from source
