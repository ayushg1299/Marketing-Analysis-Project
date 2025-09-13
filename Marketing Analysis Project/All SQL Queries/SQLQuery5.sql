-- CTE to identify and tag duplicate records 
with DuplicateRecords as(
	select 
	JourneyID,
	CustomerID,
	ProductID,
	VisitDate,
	Stage,
	Action,
	Duration,
	ROW_NUMBER()Over(partition by CustomerID,ProductID,VisitDate,Stage,Action Order by JourneyID) as row_num
	from customer_journey
)
select * from DuplicateRecords
where row_num>1
Order by JourneyID

select JourneyID,CustomerID,ProductID,VisitDate,Stage,Action,
Coalesce(Duration,avg_duration) as duration
from(
	select 
	JourneyID,CustomerID,ProductID,VisitDate,UPPER(Stage) as Stage, Action, Duration, Avg(Duration)over(partition by VisitDate) as avg_duration,
	ROW_NUMBER()over(partition by CustomerID,ProductID,VisitDate,UPPER(Stage),Action Order by JourneyID) as row_num
	from customer_journey) as sub_query
where row_num=1
