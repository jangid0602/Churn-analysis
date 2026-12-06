create database db_churn

use db_churn

select * from stg_churn

select Gender,
count(Gender) as total,
(count(Gender) *0.1/(select count(*) from stg_churn))*100 as percentage
from stg_churn
group by Gender

select Contract,
count(Contract) as total,
(count(Contract) *0.1/(select count(*) from stg_churn))*100 as percentage
from stg_churn
group by Contract

select Customer_Status,
count(Customer_Status) as total,
sum(Total_Revenue) as total_revenue,
sum(Total_Revenue)/(select sum(Total_Revenue) from stg_churn) * 100 as percentage
from stg_churn
group by Customer_Status


select State,
count(State) as total,
(count(State) *100.0/(select count(*) from stg_churn)) as percentage
from stg_churn
group by State
order by percentage desc

select distinct Internet_Type from stg_churn


----checking null 


select  
   sum(case when Customer_ID is null then 1 else 0 end) as customer_id
  --check for all columns 
from stg_churn

--removing nulls 

SELECT 
    Customer_ID,
    Gender,
    Age,
    Married,
    State,
    Number_of_Referrals,
    Tenure_in_Months,
    ISNULL(Value_Deal, 'None') AS Value_Deal,
    Phone_Service,
    ISNULL(Multiple_Lines, 'No') As Multiple_Lines,
    Internet_Service,
    ISNULL(Internet_Type, 'None') AS Internet_Type,
    ISNULL(Online_Security, 'No') AS Online_Security,
    ISNULL(Online_Backup, 'No') AS Online_Backup,
    ISNULL(Device_Protection_Plan, 'No') AS Device_Protection_Plan,
    ISNULL(Premium_Support, 'No') AS Premium_Support,
    ISNULL(Streaming_TV, 'No') AS Streaming_TV,
    ISNULL(Streaming_Movies, 'No') AS Streaming_Movies,
    ISNULL(Streaming_Music, 'No') AS Streaming_Music,
    ISNULL(Unlimited_Data, 'No') AS Unlimited_Data,
    Contract,
    Paperless_Billing,
    Payment_Method,
    Monthly_Charge,
    Total_Charges,
    Total_Refunds,
    Total_Extra_Data_Charges,
    Total_Long_Distance_Charges,
    Total_Revenue,
    Customer_Status,
    ISNULL(Churn_Category, 'Others') AS Churn_Category,
    ISNULL(Churn_Reason , 'Others') AS Churn_Reason

INTO [db_churn].[dbo].[prod_Churn]
FROM [db_churn].[dbo].[stg_churn];

drop table [dbo].[prod_churned]


select * from [dbo].[prod_Churn]


--creating views 

create view vw_churndata as
  select * from prod_Churn where Customer_Status in ('Stayed','Churned')

create view vw_joinedndata as
 select * from prod_Churn where Customer_Status in ('Joined')
