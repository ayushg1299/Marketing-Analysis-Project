-- Aggreagate the data progressively over time 
-- Help to understand whether the business is growing or declining 
--Running Total of Sales by Year/ Month
use Data_Warehouse;
select *, sum(total_sales)over(partition by year(in_the_month) order by in_the_month) as running_total_sales from 
(
-- in the window function, the frame will be automatically used(default one) from the unbounded preceding to the current row 
select sum(sales_amount) as total_sales,datetrunc(month,order_date) as in_the_month
from [gold.fact_sales] 
where order_date is not null
group by datetrunc(month,order_date)
)t

---- ###  THIS IS THE RESULT WHEN THE RUNNING TOTAL IS BEING CALCULATED FOR EACH YEAR'S MONTHS ##### ----
---- ###  THE VALUE RESETS WHEN THEIR BEGINS A NEW YEAR ---- ###