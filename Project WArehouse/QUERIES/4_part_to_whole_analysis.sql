-- PART TO WHOLE ANALYSIS 
-- ANALYSE HOW AN INDIVIDUAL PART IS PERFORMING COMPARED TO THE OVERALL, ALLOWING US TO UNDERSTAND WHICH CATEGORY HAS THE BEST IMPACT ON THE BUSINESS 
--- ([MEASURE / TOTAL MEASURE ]) * 100  BY [DIMENSION]
--- (SALES / TOTAL SALES) * 100  BY CATEGORY 
--- (QUANTITY / TOTAL QUANTITY) * 100  BY COUNTRY 
 -- Que. Which categories contribute most to the overall sales 
with category_sales as(
select category,sum( sales_amount ) as total_sales
from [gold.fact_sales] f  left join [gold.dim_products] p 
on p.product_key=f.product_key
group by category
)
select *, sum(total_sales)over() as overall_sales,concat(cast(round( (cast(total_sales as float)/sum(total_sales)over())*100,2 )as nvarchar),' ','%')as percentage_of_contribution
from category_sales
order by percentage_of_contribution desc
