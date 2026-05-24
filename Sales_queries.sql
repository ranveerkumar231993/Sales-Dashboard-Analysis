-- *Total Order In Sales
SELECT count(Order_ID) as totals_orders
from sales;

-- 1. REGION BY SALES
SELECT Region, sum(sales) as Totals_sales
FROM sales
group by Region;

-- 2. Top 5 profitable product
SELECT category, sum(profit)
FROM sales
group by category
limit 5;

-- 3.Monthly sales trend
SELECT MONTH(order_date) as month,
sum(sales) as total_sales
FROM sales 
group by month
order by total_sales desc;

-- 4.highest Discount impact
SELECT Discount , AVG(profit) as Avg_profit
FROM sales
group by Discount;

-- 5.Total quantity sales  by region and category
SELECT region, category, count(quantity)
as Total_quantity
FROM sales
group by region,Category
order by region desc,total_quantity desc;



