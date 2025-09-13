-- Clean and normalize the query data

select 
EngagementID,
ContentID,
CampaignID,
ProductID,
UPPER(replace(ContentType,'Socialmedia','Social Media')) as ContentType,
LEFT(ViewsClicksCombined,charindex('-',ViewsClicksCombined)-1) as Views,
RIGHT(ViewsClicksCombined,len(ViewsClicksCombined)-CHARINDEX('-',ViewsClicksCombined)) as Clicks,
Likes,
FORMAT(CONVERT(date,EngagementDate),'dd.MM.yyyy') as EngagementDate
from  dbo.engagement_data
where 
ContentType!='Newsletter'
