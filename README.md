# 📊 KPI Dashboard with dbt Semantic Layer

![dbt](https://img.shields.io/badge/dbt-FF694B?style=for-the-badge&logo=dbt&logoColor=white)
![Snowflake](https://img.shields.io/badge/Snowflake-29B5E8?style=for-the-badge&logo=snowflake&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-336791?style=for-the-badge&logo=postgresql&logoColor=white)

## 🎯 Problem Statement
Cross-functional teams often define the same metric differently — finance calculates churn one way, product calculates it another. This creates conflicting numbers in executive reviews and erodes trust in data.

## 💡 Solution
A **dbt-managed semantic layer** in Snowflake that enforces consistent KPI definitions (churn rate, ARPU, retention rate, LTV) across all downstream dashboards and reports. One source of truth, governed centrally.

## 🏗 Architecture
```
Raw Data (Seeds/Sources)
    │
    ▼
┌─────────────┐
│  Staging     │  ← stg_customers, stg_subscriptions, stg_transactions
└──────┬──────┘
       ▼
┌─────────────┐
│ Intermediate │  ← int_customer_metrics, int_monthly_revenue
└──────┬──────┘
       ▼
┌─────────────┐
│    Marts     │  ← fct_kpis, dim_customers, dim_products
└──────┬──────┘
       ▼
┌─────────────┐
│  Power BI    │  ← Executive KPI Dashboard
└─────────────┘
```

## 📁 Project Structure
```
├── models/
│   ├── staging/          # Raw → cleaned
│   │   ├── stg_customers.sql
│   │   ├── stg_subscriptions.sql
│   │   └── stg_transactions.sql
│   ├── intermediate/     # Business logic
│   │   ├── int_customer_metrics.sql
│   │   └── int_monthly_revenue.sql
│   └── marts/            # Final KPI layer
│       ├── fct_kpis.sql
│       ├── dim_customers.sql
│       └── dim_products.sql
├── seeds/                # Sample CSV data
│   ├── raw_customers.csv
│   ├── raw_subscriptions.csv
│   └── raw_transactions.csv
├── tests/                # Data quality tests
│   ├── test_churn_rate_bounds.sql
│   └── test_arpu_not_negative.sql
├── docs/
│   └── metrics_glossary.md
├── dashboards/
│   └── kpi_dashboard_specs.md
├── dbt_project.yml
└── README.md
```

## 📐 KPI Definitions (Governed)
| Metric | Definition | Source |
|--------|-----------|--------|
| **Churn Rate** | Customers who cancelled / Total active customers at period start | fct_kpis |
| **ARPU** | Total revenue / Count of active customers in period | fct_kpis |
| **Retention Rate** | 1 - Churn Rate | fct_kpis |
| **Customer LTV** | ARPU × Average customer lifespan in months | fct_kpis |

## 🚀 How to Run
```bash
# Clone the repo
git clone https://github.com/Reethika30/kpi-dashboard-dbt.git
cd kpi-dashboard-dbt

# Load seed data
dbt seed

# Run transformations
dbt run

# Run tests
dbt test

# Generate docs
dbt docs generate
dbt docs serve
```

## 🔑 Key Takeaways
- Eliminated "my number doesn't match yours" problem across 4 teams
- Single governed metrics glossary documented in `docs/`
- dbt tests ensure KPIs stay within expected bounds
- Power BI dashboard connects directly to mart layer

## 📜 License
MIT
