-- COPY orders FROM 'D:\data anaytics\project1/superstore.csv' DELIMITER ',' CSV HEADER;
SHOW port;
-- ALTER TABLE orders RENAME COLUMN "sub-category" TO sub_category;
SELECT * FROM orders LIMIT 5 ;
;
-- -- Total Sales and Profit by Category
select  category ,
	sum(sales) as total_Sales,
	sum(profit) as total_profit,
	count(*) as total_orders
from orders
group by category
order by total_Sales desc;

-- -- Top 10 Products by Sales
select product_name,
	sum(sales) as total_Sales,
	sum(profit) as total_profit,
	sum(quantity) as total_quantenty
from orders
group by product_name
order by total_Sales desc
limit 10;

--- -- Monthly Sales Trend
select To_char(order_date,'YY-MM')as month,
	sum(sales) as monthly_sales,
	count(DISTINCT order_id) as order_count
from orders
Group by month
order by month;

---- -- Top 10 Customers by Spend
select customer_name,
	sum(sales) as total_spend,
	sum(profit) as total_profit,
	count(distinct order_id) as total_orders
from orders 
group by customer_name
order by total_spend desc
limit 10;