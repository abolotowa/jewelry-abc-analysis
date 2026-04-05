
-- TABLE CREATION AND IMPORT DATA --

CREATE TABLE jewelry_sales (
    purchase_datetime TEXT,
    order_id BIGINT,
    product_id BIGINT,
    quantity INT,
    category_id BIGINT,
    category_name TEXT,
    brand TEXT,
    price NUMERIC,
    user_id BIGINT,
    product_gender TEXT,
    color TEXT,
    metal TEXT,
    gem TEXT
);


select * from jewelry_sales

alter table jewelry_sales
add column id SERIAL

--	DATA CLEANING --

--checking for EMPTY LINES
 select 
    count(*) filter (where price is null) as null_price,
    count(*) filter (where order_id is null) as null_order,
    count(*) filter (where product_id is null) as null_product
FROM jewelry_sales

--cleaning data where rows are empty
delete from jewelry_sales
where order_id is null or price is null or product_id is null


--checking the total number of DUPLICATE LINES
select count(*)
from (select 
			purchase_datetime,
			order_id, 
			product_id, 
			count(*)
		from jewelry_sales js 
		group by 
			purchase_datetime,
			order_id, 
			product_id
		having count(*) > 1
	)
	
--cleaning duplicate lines with CTE and Window Funstion
with duplicates as (
	select 
		id,
		row_number() over (partition by purchase_datetime, order_id, product_id) as rn
	from jewelry_sales
)	
delete from jewelry_sales
where id in (
	select id 
	from duplicates
	where rn > 1
)

select count(*) from jewelry_sales js 

--anomaly detection
select 
	min(price) as minimal_price,
	max(price) as maximum_price
from jewelry_sales js

--minimal price is 0.99 (likely represents low-cost accessories or promotional items)
--and the maximum is 34,448.6 (indicates presence of high-value jewelry items)
--further validation required to distinguish real luxury items from data errors
select * 
from jewelry_sales
where price < 5

select * 
from jewelry_sales js
where price > 20000

--a price distribution table based on minimum and maximum prices.
select
	case 
		when price < 100 then '0 - 100'
		when price < 500 then '100 - 500'
		when price < 1000 then '500 - 1000'
		when price < 5000 then '1000 - 5000'
		when price < 10000 then '5000 - 10000'
		else '10000 and more'
	end as price_range,
	case 
		when price < 100 then '1'
		when price < 500 then '2'
		when price < 1000 then '3'
		when price < 5000 then '4'
		when price < 10000 then '5'
		else '6'
	end as range_id,
	count (*) as cnt
from jewelry_sales js 
group by price_range, range_id
order by range_id

--converting field "purchase_datetime" from text into timestamp
alter table jewelry_sales 
alter column purchase_datetime type timestamptz
using purchase_datetime::timestamptz

select column_name, data_type
from information_schema.columns
where table_name = 'jewelry_sales'
  and column_name = 'purchase_datetime';

select * from jewelry_sales js 

--check for empty lines
select distinct brand from jewelry_sales js 

select distinct category_name from jewelry_sales js --this column consists of 2 entities, it's better to split it into 2 columns

select distinct product_gender from jewelry_sales

select distinct metal from jewelry_sales js 

--create new column
alter table jewelry_sales 
add column category text,
add column subcategory text


--handled missing and malformed category values by assigning 'unknown' labels to preserve dataset integrity
update jewelry_sales js 
set category_name = 'unknown.unknown'
where  category_name is null or category_name = ''

update jewelry_sales js 
set brand = 'unknown'
where brand = '' or brand is null

update jewelry_sales  
set product_gender = 'unknown'
where product_gender is null or product_gender = ''

update jewelry_sales  
set color = 'unknown'
where color is null or color = ''

update jewelry_sales  
set metal = 'unknown'
where metal is null or metal = ''

update jewelry_sales  
set gem = 'unknown'
where gem is null or gem = ''

--fill in the column
update jewelry_sales 
set category = split_part(category_name, '.', 1),
subcategory = split_part(category_name, '.', 2)
































	





