--1. Monthly revenue trend (chronological)--

select  year(o.order_purchase_timestamp) as order_year,
month(o.order_purchase_timestamp) as order_month, 
count(distinct o.order_id) as total_orders,
sum(oi.price+oi.freight_value) as total_income
from orders o 
left join order_items oi on oi.order_id=o.order_id
where o.order_status='delivered'
group by year(o.order_purchase_timestamp), month(o.order_purchase_timestamp)
order by order_year, order_month

--2. Top 5 best-performing months by revenue--

select top 5 year(o.order_purchase_timestamp) as order_year,
month(o.order_purchase_timestamp) as order_month, 
count(distinct o.order_id) as total_orders,
sum(oi.price+oi.freight_value) as total_income
from orders o 
left join order_items oi on oi.order_id=o.order_id
where o.order_status='delivered'
group by year(o.order_purchase_timestamp), month(o.order_purchase_timestamp)
order by total_income desc

--3. Daily breakdown for Nov 2017 to investigate the spike
-- Finding: Nov 24 shows 1,147 orders vs ~180/day average — aligns with Black Friday 2017--

select day(o.order_purchase_timestamp) as order_day,
count(distinct o.order_id) as total_orders,
sum(oi.price+oi.freight_value) as total_income
from orders o 
left join order_items oi on oi.order_id=o.order_id
where o.order_status='delivered' and year(o.order_purchase_timestamp)=2017 and month(o.order_purchase_timestamp)=11
group by day(o.order_purchase_timestamp)
order by day(o.order_purchase_timestamp)


