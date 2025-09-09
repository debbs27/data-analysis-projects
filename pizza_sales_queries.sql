/*
  Project: Pizza Sales Data Analysis
  File: pizza_sales_queries.sql
  Description: This file contains all the SQL queries used for the analysis, including
               database setup, KPI calculations, and detailed trend analysis.
*/

-- ===================================================================
-- 1. Database & Table Setup
-- ===================================================================
-- Drop the table if it already exists to ensure a clean slate
drop table if exists pizza_sales;

-- Create the pizza_sales table with appropriate data types
create table pizza_sales
(
    pizza_id int primary key,
    order_id int,
    pizza_name_id varchar(50),
    quantity int,
    order_date date,
    order_time time,
    unit_price float,
    total_price float,
    pizza_size varchar(50),
    pizza_category varchar(50),
    pizza_ingredients varchar(200),
    pizza_name varchar(50)
);

-- ===================================================================
-- 2. Key Performance Indicators (KPIs)
-- ===================================================================

-- Total Revenue
select sum(total_price) as total_revenue
from pizza_sales;

-- Average Order Value
select sum(total_price) / count(distinct order_id) as avg_order_value
from pizza_sales;

-- Total Pizzas Sold
select sum(quantity) as total_pizza_sold
from pizza_sales;

-- Total Orders
select count(distinct order_id) as total_orders
from pizza_sales;

-- Average Pizzas Per Order
select cast(sum(quantity) as decimal(10,2)) / cast(count(distinct order_id) as decimal(10,2)) as avg_quantity_per_order
from pizza_sales;

-- ===================================================================
-- 3. Trend Analysis
-- ===================================================================

-- Daily Trend for Total Orders
select to_char(order_date,'day') as order_day,
       count(distinct order_id) as total_orders
from pizza_sales
group by order_day;

-- Monthly Trend for Orders
select to_char(order_date,'Month') as order_monthly,
       count(distinct order_id) as total_orders
from pizza_sales
group by order_monthly
order by min(order_date); -- Order by a time value to ensure correct chronological order

-- ===================================================================
-- 4. Sales & Performance Analysis
-- ===================================================================

-- Percentage of Sales by Pizza Category
with pizza_category_sales as (
    select
        pizza_category,
        sum(total_price) as total_sales
    from pizza_sales
    group by pizza_category
)
select
    pizza_category,
    cast((total_sales * 100 / sum(total_sales) over()) as decimal(10,4)) as sales_percentage
from pizza_category_sales
order by sales_percentage desc;

-- Percentage of Sales by Pizza Size
with pizza_size_sales as (
    select
        pizza_size,
        sum(total_price) as total_sales
    from pizza_sales
    group by pizza_size
)
select
    pizza_size,
    cast((total_sales * 100 / sum(total_sales) over()) as decimal(10,2)) as sales_percentage
from pizza_size_sales
order by sales_percentage desc;

-- Total Pizza Sold by Pizza Category
select
    pizza_category,
    sum(quantity) as total_qty
from pizza_sales
group by pizza_category
order by total_qty desc;

-- Top 5 Pizzas by Revenue
select
    pizza_name,
    sum(total_price) as total_revenue
from pizza_sales
group by pizza_name
order by total_revenue desc
limit 5;

-- Bottom 5 Pizzas by Revenue
select
    pizza_name,
    sum(total_price) as total_revenue
from pizza_sales
group by pizza_name
order by total_revenue asc
limit 5;

-- Top 5 Pizzas by Quantity
select
    pizza_name,
    sum(quantity) as total_qty
from pizza_sales
group by pizza_name
order by total_qty desc
limit 5;

-- Bottom 5 Pizzas by Quantity
select
    pizza_name,
    sum(quantity) as total_qty
from pizza_sales
group by pizza_name
order by total_qty asc
limit 5;

-- Top 5 Pizzas by Total Orders
select
    pizza_name,
    count(distinct order_id) as total_orders
from pizza_sales
group by pizza_name
order by total_orders desc
limit 5;

-- Bottom 5 Pizzas by Total Orders
select
    pizza_name,
    count(distinct order_id) as total_orders
from pizza_sales
group by pizza_name
order by total_orders asc
limit 5;