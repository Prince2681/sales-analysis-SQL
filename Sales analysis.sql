select * from calender_file;
select * from sales;

update calender_file
SET DATE = str_to_date(Date,'%d-%m-%Y');

alter table calender_file
modify Date Date;

desc sales;

alter table sales
rename column ï»¿Row_ID to Row_ID;

select * from sales;

update sales 
SET Shipdate = str_to_date(Shipdate,'%d-%m-%Y');

alter table sales
modify Orderdate Date;

#Finding The NULL Values in the table 
SELECT * 
FROM calender_file
WHERE date IS NULL OR
      year IS NULL OR
      quarter IS NULL OR
      `Quarter(Q)` IS NULL OR
      `quarter_&_year` IS NULL OR
      month IS NULL OR
      Month_Name IS NULL OR
      `Month_&_year` IS NULL OR
      Week_of_Year IS NULL OR
      `Week_of_Year(W)` IS NULL OR
      Day_of_Week IS NULL OR
      Day_Name IS NULL;
      
#1 Year-over-Year sales and profit growth
select cf.year,round(sum(s.sales),2) as `Total Sales`,round(sum(s.profit),2) as `Total Profits`
from sales s 
inner join calender_file cf
on s.orderdate = cf.date
group by cf.year
order by cf.year;

#2 Seasonality (The Weekend Effect)
select c.day_name,round(sum(s.sales),2) as `Total Sales`,
sum(case when s.returned = 'Yes' THEN 1 ELSE 0 END) AS `Total Returns`
from sales s 
inner join calender_file c 
on s.Orderdate = c.date
group by c.Day_Name
order by `Total Sales` desc;   

#3 The Best Quarter 
select * from calender_file;
select * from sales;

select cf.year,(cf.quarter) as Quarter,round(sum(s.sales),2) as `Total Sales`
from sales s
inner join calender_file cf
on s.Orderdate = cf.date
group by cf.Year,Quarter
order by `Total Sales` desc;

#4 The Discount Trap - where are we bleeding money
select * from sales;

select category,`sub-category`,round(sum(sales),2) as `Total Sales`,round(avg(discount)*100,2) as `Average Discount`,
round(sum(profit),2) as `Total Profit`
from sales 
group by category, `sub-category`
order by `Total Sales` asc;

#5 The Return Problem - which region customer frequently returning the product ? Return rate (%) 
select * from sales;

select region,sum(case when returned = 'Yes' THEN 1 ELSE 0 END) AS `Returned`,
round((sum(case when returned = 'Yes' THEN 1 ELSE 0 END)/count(*))*100,2) as `Return Rate`,
sum(quantity) as `Total Quantity Returned`
from sales
group by region; 

#6 Top 10 Loss-Making Customers 
select * from sales;

select customer_id,customer_name,round(sum(sales),2) as `Total Sales`,round(sum(profit),2) as `Total Loss` 
from sales 
group by Customer_ID,Customer_Name
having `Total Loss` < 0
limit 10;

#7 Shipping Delay Analysis 
select * from sales;

select ship_mode,round(avg(datediff(orderdate,shipdate)),2) as `Average shipping Days` 
from sales
group by Ship_Mode
order by `Average shipping Days` desc;

#8 Late Delivery Impact 
select * from sales;

with shippingdata as 
(select order_id,returned,
datediff(shipdate,orderdate) as `Delivery Days` 
from sales)

select case when `delivery days` > 3 then 'late (>3 days)'
else 'on time (<=3 Days)' end as `Delivery Status`,
count(*) as `Total Orders`,
sum(case when returned = 'Yes' then 1 else 0 end) as `Returned Orders`,
round((sum(case when returned = 'Yes' then 1 else 0 end) / count(*)) * 100,2) as `Return Rate percentage`
from shippingdata
group by `Delivery Status`;

#9 Salesperson Performance 
select * from sales;

select retail_sales_people,round(sum(sales),2) as `Total Sales`,
round(sum(profit),2) as `Total Profit`,round((sum(profit)/sum(profit)) * 100/2) as `Profit Margin`
from sales
group by Retail_Sales_People
order by `Profit margin` desc;

#10 The Pareto Principle (80/20 Rule)
select * from sales;

with customer_sales as (select customer_id,sum(sales) as `Total Sales`
from sales
group by customer_id),

ranked_customers as (select customer_id,`total sales`,
sum(`total Sales`) over (order by `total sales` desc) as `Running Total`,
(select sum(sales) from sales) as `Grand Total`
from Customer_sales)

select count(customer_id) as `Top customers count`,
(select count(distinct customer_id) from sales) as `Total customers`,
round((count(customer_id)/(select count(distinct customer_id) from sales))*100,2)
as `Customers generating 80% sales`
from ranked_customers
where `Running Total` <= `Grand Total` * 0.80;

#11 Customer Churn 

select * from  sales;
select * from  calender_file;

with customer_years as (
select s.customer_id,c.year
from sales s 
inner join calender_file c
on c.date = s.Orderdate
group by s.Customer_ID,c.Year
)

select distinct customer_id from customer_years
where customer_id in (select customer_id from customer_years
where year in (2015,2016))
and customer_id not in (select customer_id from customer_years
where year = 2017);

#12 30-Day Moving Average Sale.
select * from sales;
select * from calender_file;

with `Daily Sales` as (select c.date as `order date`,sum(s.sales) as `Daily Sales` 
from sales s
inner join calender_file c
on c.date = s.Orderdate
group by `order date`)

select `Order date`,`Daily Sales`,round(avg(`daily sales`) 
over(order by `order date` rows between 29 preceding and current row),2) as `30 Day moving Average Sale`
from `daily sales` 
order by `order date`;

#13 Customer Segmentation (Mini RFM)

WITH Customers AS (
SELECT customer_name AS Buyers, COUNT(DISTINCT order_id) AS `Orders Placed`,round(SUM(sales),2) AS `Total Sales`
FROM sales
GROUP BY customer_name
order by `Orders Placed` desc)

SELECT 
Buyers,
`Orders Placed`,
`Total Sales`,
CASE
WHEN `Orders Placed` = 1
THEN 'One-Time Buyer'
WHEN `Total Sales` > 5000
THEN 'VIP Customer'
ELSE 'Regular Buyer'

END AS `Customer Type`
FROM Customers;

#14 Month-over-Month (MoM) Growth 

select * from sales;
select * from calender_file;

WITH `Monthly Sales` AS (SELECT c.year,c.month,SUM(s.sales) AS `Current Monthly Sales`
FROM sales s
INNER JOIN calender_file c
ON s.orderdate = c.date
GROUP BY c.year, c.month
)
SELECT year,month,
ROUND(`Current Monthly Sales`,2) AS `Active Sales`,
ROUND(LAG(`Current Monthly Sales`)OVER(ORDER BY year, month),2) AS `Last Month Sales`,
ROUND((`Current Monthly Sales`- LAG(`Current Monthly Sales`) OVER(ORDER BY year, month))/
LAG(`Current Monthly Sales`)
OVER(ORDER BY year, month)* 100,2
) AS `Month by Month Growth %`

FROM `Monthly Sales`;

#15 Most Profitable Route
 
select * from sales;
select * from calender_file; 

select state,city,count(distinct(order_id)) as `Total Orders`,
round(sum(profit),2) as `Total Profit`, round(sum(profit)/count(distinct(order_id)),2) as `Per order profit`
from sales
group by state, city
having `Total orders` > 10; 
