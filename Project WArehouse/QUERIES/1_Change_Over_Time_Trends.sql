-- Analyse the Sales Performance over time Using the fact_sales table 
use Data_Warehouse;
select datetrunc(month,order_date)as order_year_month, sum(sales_amount)as total_Sales, count(distinct customer_key) as total_customers,sum(quantity) as total_quantity
from [gold.fact_sales] 
where order_date is not null 
group by datetrunc(month,order_date) 
order by datetrunc(month,order_date) 

-- We will also see all the analysis based on the months, because the total foot fall can also depend on the how much new or old is the store
