-- Month-over-month revenue growth
with monthly as (
    select ym, sum(revenue) as revenue
    from {{ ref('mart_monthly_revenue') }}
    group by ym
)
select
    ym,
    revenue,
    lag(revenue) over (order by ym) as previous_revenue,
    round(
        100.0 * (revenue - lag(revenue) over (order by ym))
        / nullif(lag(revenue) over (order by ym), 0), 2
    ) as growth_pct
from monthly
order by ym
