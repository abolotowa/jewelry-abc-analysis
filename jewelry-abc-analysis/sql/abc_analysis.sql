select * from jewelry_sales js 


-- ABC analysis 
with year_2021 as(
-- Define the start date of the latest 12-month period in the dataset
	select max(purchase_datetime) - interval '1 year' as latest_date
	from jewelry_sales 
),
revenue_last_year as(
-- Aggregate total revenue by subcategory for 2021, order by total revenue descending to see top subcategories
	select 
		js.subcategory,
		sum(js.price * js.quantity) as revenue_last_year
	from jewelry_sales js 
	cross join year_2021 
	where js.purchase_datetime >= year_2021.latest_date 
	group by js.subcategory 
	order by revenue_last_year desc
),
abc_base as(
-- Сalculate revenue share and cumulative share
	select 
		subcategory,
		revenue_last_year,
		revenue_last_year / sum (revenue_last_year) over () as revenue_share,
		sum(revenue_last_year) over (
            order by revenue_last_year desc
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        )/ sum(revenue_last_year) over () AS cumulative_share
	from revenue_last_year
)
-- Final calculation of percentages and assignment of A,B,C letetrs
select 
	subcategory as category,
	revenue_last_year,
	round (revenue_share * 100, 2) as revenue_share_pct,
	round (cumulative_share * 100, 2) as cum_share_pct,
	case
		when cumulative_share <= 0.8 then 'A'
		when cumulative_share <= 0.95 then 'B'
		else 'C'
	end as abc_category
from abc_base 
order by revenue_share_pct desc

--KPI Table

with year_2021 as(
-- Define the start date of the latest 12-month period in the dataset
	select max(purchase_datetime) - interval '1 year' as latest_date
	from jewelry_sales 
)
select 
	count(distinct order_id) as total_orders,
	sum(price * quantity) as total_revenue,
	sum(price * quantity) / count(distinct order_id) as avg_order_value,
	count(distinct product_id) as total_products
from jewelry_sales
cross join year_2021
where purchase_datetime >= year_2021.latest_date

