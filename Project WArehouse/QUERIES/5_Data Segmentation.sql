-- Segment the products into the cost ranges and count how many products fall into each segment 

with product_segments as(
select product_key,product_name,cost,
case 
	when cost<100 then 'Below 100'
	when cost between 100 and 500 then 'between 100 and 500'
	when cost between 500 and 1000 then 'between 500 and 1000'
	else 'Above 1000'
	end cost_range 

from [gold.dim_products]
)
select cost_range, count(*) as number_of_products
from product_segments
group by cost_range


-- Group Customers into three segments based on their spending behaviour 
-- VIP: spending > 5000 and from last 12 months 
-- Regular: spending <5000 but from 12 months 
-- New : spending from less than 12 months 


select *,datediff(MONTH, first_order,last_order) as span_months,
CASE 
	when datediff(MONTH, first_order,last_order)>12 and total_sales_by_customer>5000 then 'VIP'
	when datediff(MONTH, first_order,last_order)>12 and total_sales_by_customer<5000 then 'Regular'
	when datediff(MONTH, first_order,last_order)<12 then 'new'
	end customer_type
from(
select distinct cust.customer_key,concat(first_name,' ',last_name) as full_name,min(order_date)over(partition by cust.customer_key) as first_order,max(order_date)over(partition by cust.customer_key)as last_order, sum(sales_amount)over(partition by cust.customer_key) as total_sales_by_customer
from [gold.dim_customers] as cust right join [gold.fact_sales] as sales
on cust.customer_key=sales.customer_key 
where order_date is not null
)t 
