-- Joining the customers and geography tables to enrich the data with geographic information 

select c.CustomerID,
c.CustomerName,
c.Email,
c.Gender,
c.Age,
c.Age,
g.Country
,g.City 
from customers c 
left join 
geography g 
on c.GeographyID = g.GeographyID