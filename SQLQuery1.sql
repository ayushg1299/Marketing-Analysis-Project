-- Query to categories each product based on their price 
select ProductID,ProductName,Price, case
				when Price<50 then 'Low'
				when Price between 50 and 200 then 'Medium'
				else 'High'
				end as PriceCategory
from dbo.products