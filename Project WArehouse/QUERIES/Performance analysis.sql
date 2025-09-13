-- analyse the yearly performance of the products by comparing each product's sales to both it's avergae sales performance and the previous year's sales
-- performance: Current[Measure] - Target[Measure]
-- eg. current sales - average sales  or  current year sales - previous year sales, etc.

/*
with average_of_all_products as (
select product_key, sum_of_sales /number_of_sales  as average_sales from (
select product_key,sum(sales_amount) as sum_of_sales, count(distinct year(order_date)) as number_of_sales 
from [gold.fact_sales]
group by product_key  
)t
),

average_yearly as (
select distinct product_key, year(order_date) in_the_year, avg(sales_amount)over(partition by product_key, year(order_date)) average_sales
from [gold.fact_sales] 
where order_date is not null

)

select ay.*,p.product_name,coalesce( lag(ay.average_sales)over(partition by ay.product_key order by ay.in_the_year),0 )as prev_year_sale
from average_yearly as ay left join [gold.dim_products] as p
on ay.product_key=p.product_key
order by product_name
*/


with yearly_products_sales as(
select year(f.order_date) as order_year, p.product_name,sum( f.sales_amount) as current_sales
from [gold.fact_sales] f
left join [gold.dim_products] p
on f.product_key=p.product_key
where order_date is not null
group by year(f.order_date), p.product_name 
)
select 
order_year, product_name,current_sales, avg(current_sales)over(partition by product_name)as avg_sales,current_sales-avg(current_sales)over(partition by product_name) as diff_avg,
CASE 
	when current_sales-avg(current_sales)over(partition by product_name)>0 then 'Above Avg'
	when current_sales-avg(current_sales)over(partition by product_name)<0 then 'Below Avg'
	else 'Average'
	end as avg_change,
coalesce(lag(current_sales)over(partition by product_name order by order_year ),0 )as prev_sales,
CASE 
	when current_sales-coalesce(lag(current_sales)over(partition by product_name order by order_year ),0 )>0 then 'More than last year !! '
	when current_sales-coalesce(lag(current_sales)over(partition by product_name order by order_year ),0 )<0 then 'Less than last year !!'
	else 'Same as last year !!'
	end py_change

from yearly_products_sales
order by product_name, order_year 