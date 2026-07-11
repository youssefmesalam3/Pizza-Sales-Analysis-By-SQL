create database sales_pizza_online;

use sales_pizza_online;

select top 10 * from pizza_data_table;

alter table pizza_data_table add Total_Sales float;
update pizza_data_table set Total_Sales = unit_price * quantity;

-- ******************** KPIs ********************

-- 1 Total Revenue
create view Revenue as
select sum(Total_Sales) as Total_Revenue from pizza_data_table;

-- 2 Average Order Value
create view avg_order_value as
select sum(Total_Sales)/count(distinct order_id) as order_value from pizza_data_table;

-- 3 Total Pizzas Sold
create view total_pizza_sold as 
select sum(quantity) as total_quantity from pizza_data_table;

-- 4 total Orders
create view total_orders as 
select count(distinct order_id) as total_orders from pizza_data_table;

-- 5 Average Pizzas Per Order
create view avg_pizzas_Per_Order as

select cast(
cast(sum(quantity) as decimal(10,2))/
cast(count(distinct order_id) as decimal(10,2))
as decimal(10,2))
as avg_pizzas_PerOrder 
from pizza_data_table;

-- ******************** Daily Trend for Total Orders ********************
create view Daily_Total_Orders as
select DATENAME(DW , order_date) as day_name , count(distinct order_id) as Total_orders
from pizza_data_table
group by DATENAME(DW , order_date); 

-- ******************** Monthly Trend for Total Orders ********************
create view Monthly_Total_Orders as
select DATENAME(MONTH , order_date) as month_name , count(distinct order_id) as Total_orders
from pizza_data_table
group by DATENAME(MONTH , order_date); 

-- ******************** % of Sales by Pizza Category ********************
create view sales_per_pizza_category as
select pizza_category , 
cast(sum(total_price) as decimal(10,2)) as Total_Revenue,
cast(sum(total_price) * 100 / (select sum(total_price) from pizza_data_table) as decimal(10,2)) as PCT
from pizza_data_table
group by pizza_category;

select * from sales_per_pizza_category order by PCT DESC;

-- ******************** % of Sales by Pizza Size ********************
create view sales_per_pizza_size as
select pizza_size , 
cast(sum(total_price) as decimal(10,2)) as Total_Revenue,
cast(sum(total_price) * 100 / (select sum(total_price) from pizza_data_table) as decimal(10,2)) as PCT
from pizza_data_table
group by pizza_size;

-- ******************** Total Pizzas Sold by Pizza Category ********************
create view Total_Pizza_Sold_By_Category as
select pizza_category , 
sum(quantity) as Total_Quantity_Sold
from pizza_data_table
group by pizza_category;

-- ******************** Top 5 Pizzas by Revenue ********************
create view Top_5_Pizzas_By_Revenue as
select top 5 pizza_name , sum(total_price) as Total_Revenue
from pizza_data_table
group by pizza_name
order by Total_Revenue DESC ;

-- ******************** Botton 5 Pizzas by Revenue ********************
create view Button_5_Pizzas_By_Revenue as
select top 5 pizza_name , sum(total_price) as Total_Revenue
from pizza_data_table
group by pizza_name
order by Total_Revenue ASC ;

-- ******************** Top 5 Pizzas by Quantity ********************
create view Top_5_Pizzas_By_Quantity as
select top 5 pizza_name , sum(quantity) as Total_Pizza_Sold
from pizza_data_table
group by pizza_name
order by Total_Pizza_Sold DESC;

-- ******************** Button 5 Pizzas by Quantity ********************
create view Button_5_Pizzas_By_Quantity as
select top 5 pizza_name , sum(quantity) as Total_Pizza_Sold
from pizza_data_table
group by pizza_name
order by Total_Pizza_Sold ASC;

-- ******************** Top 5 Pizzas by Total Orders ********************
create view Top_5_Pizzas_By_Total_Orders as
select top 5 pizza_name , count(distinct order_id) as Total_Orders
from pizza_data_table
group by pizza_name
order by Total_Orders DESC;

-- ******************** Button 5 Pizzas by Total Orders ********************

create view Button_5_Pizzas_By_Total_Orders as
select top 5 pizza_name , count(distinct order_id) as Total_Orders
from pizza_data_table
group by pizza_name
order by Total_Orders ASC;