select arpu from {{ ref('fct_kpis') }} where arpu < 0
