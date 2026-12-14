

select * from customers;
select * from orders;
select * from order_items;

with customer_rfm as(
    select c.customer_unique_id, max(o.order_purchase_timestamp) as last_order, 
    sum(oi.price) as total_spending, 
    count(distinct o.order_id) as total_orders,
    datediff(day, max(o.order_purchase_timestamp), (select max(order_purchase_timestamp) from orders)) as recency_days
    from customers c
    inner join orders o on o.customer_id=c.customer_id
    inner join order_items oi on oi.order_id=o.order_id
    where o.order_status='delivered'
    group by c.customer_unique_id
)
select * from customer_rfm
order by recency_days asc;

select max(order_purchase_timestamp) from orders;