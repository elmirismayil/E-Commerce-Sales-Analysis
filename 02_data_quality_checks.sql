select order_status, count(order_id) as total_orders
from orders
group by order_status
order by total_orders desc

select payment_type, count(order_id) as total_orders
from payments
group by payment_type
order by total_orders desc

--min max date

select min(order_purchase_timestamp) as first_order,
max(order_purchase_timestamp) as last_order
from orders

--row count
select 'orders' as table_name , count(*) as row_count from orders
union all
select 'payments' as table_name , count(*) as row_count from payments
union all
select 'sellers' as table_name , count(*) as row_count from sellers
union all
select 'customers' as table_name , count(*) as row_count from customers

select * from products
select count(*)-count(product_category_name) from products
--610 products do not have category name

select * from reviews
where review_score>5 or review_score<1
--all review scores are valid

select * from payments
where payment_value<=0

select o.order_id, o.order_status, p.payment_type, p.payment_value 
from payments p
left join orders o on o.order_id=p.order_id
where p.payment_value<=0
--9 zero payments had 'voucher' or 'not defined' payment type, not data errors 


select * from orders
where order_purchase_timestamp>order_delivered_customer_date
--0 orders

select order_status, count(*) from orders
where order_purchase_timestamp>order_delivered_carrier_date
group by order_status
--166 orders show order_purchase_timestamp later than order_delivered_carrier_date, they are unreliable

select * from order_items
where price<=0 or freight_value<0
--0 orders

select * from orders
where order_status = 'delivered' and order_delivered_customer_date is null
--8 orders were labelled as delivered but they do not have delivery date