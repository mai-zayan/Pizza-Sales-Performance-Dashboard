use pizza
go

create or alter view Total_Revenue As
select sum (total_price) As Total_Revenue
from pizza_sales
go
create or alter view Average_Order_Value As
select (sum(total_price)/COUNT(distinct order_id)) As Avg_order_value
from pizza_sales
go
create or alter view Total_Pizzas_Sold As
select sum (quantity) As Total_pizza_sold
from pizza_sales
go
create or alter view Total_Orders As
select count (distinct order_id) As Total_orders
from pizza_sales
go
create or alter view Average_Pizzas_Per_Order As
select cast(cast(sum(quantity) As decimal(10,2)) /
cast(count(distinct order_id) As decimal(10,2)) As decimal(10,2))
As Avg_pizzas_per_order
from pizza_sales
go
create or alter view Daily_Trend_for_Total_Orders As
select DATENAME(DW,order_date) As order_day,
count (distinct order_id) As total_orders
from pizza_sales
GROUP BY DATENAME(DW,order_date)
go
create or alter view Monthly_Trend_for_Orders As
select DATENAME(MONTH,order_date) As Month_Name,
count (distinct order_id) as Total_Orders
from pizza_sales
GROUP BY DATENAME(MONTH,order_date)
go
create or alter view PCT_of_Sales_by_Pizza_Category As
select pizza_category, CAST(sum(total_price) as decimal(10,2)) as total_revenue,
CAST(sum(total_price) * 100 / (select SUM(total_price) from pizza_sales) as decimal(10,2)) as PCT
from pizza_sales 
GROUP BY pizza_category
go
create or alter view PCT_of_Sales_by_Pizza_Size As
select pizza_size, CAST(sum(total_price) as decimal(10,2)) as total_revenue,
CAST(sum(total_price) * 100.0 / (select SUM(total_price) from pizza_sales) as decimal(10,2)) As PCT
from pizza_sales
GROUP BY pizza_size

go
create or alter view Total_Pizzas_Sold_by_Pizza_Category As
select pizza_category, SUM(quantity) as Total_quantity_sold
from pizza_sales
GROUP BY pizza_category

go
create or alter view Top_5_Pizzas_by_Revenue As
select top 5 pizza_name, SUM(total_price) as Total_revenue
from pizza_sales
GROUP BY pizza_name
ORDER BY Total_revenue DESC
go
create or alter view Bottom_5_Pizzas_by_Revenue As
select top 5 pizza_name, sum(total_price) as Total_revenue
from pizza_sales
GROUP BY pizza_name
ORDER BY Total_revenue ASC
go
create or alter view Top_5_Pizzas_by_Quantity As
select top 5 pizza_name, sum (quantity) as Total_pizza_sold
from pizza_sales
GROUP BY pizza_name
ORDER BY Total_pizza_sold DESC
go
create or alter view Bottom_5_Pizzas_by_Quantity As
select top 5 pizza_name, sum (quantity) as Total_pizza_sold
from pizza_sales
GROUP BY pizza_name
ORDER BY Total_pizza_sold ASC
go 
create or alter view Top_5_Pizzas_by_Total_Orders As
select top 5 pizza_name, count (distinct order_id) as Total_orders
from pizza_sales
GROUP BY pizza_name
ORDER BY Total_orders DESC
go
create or alter view Bottom_5_pizzas_by_Total_Orders As
select top 5 pizza_name, count (distinct order_id) as Total_orders
from pizza_sales
GROUP BY pizza_name
ORDER BY Total_orders ASC
go
create or alter view Bottom_5_pizzas_by_Total_Orders_and_Pizza_Category As
select top 5 pizza_name, count (distinct order_id) as Total_orders
from pizza_sales
where pizza_category = 'Classic'
GROUP BY pizza_name
ORDER BY Total_orders ASC
