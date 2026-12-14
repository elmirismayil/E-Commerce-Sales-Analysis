--Review score by delivery duration bucket
select 
case
	when datediff(day, o.order_purchase_timestamp, o.order_delivered_customer_date)<=3 then '0-3 days'
	when datediff(day, o.order_purchase_timestamp, o.order_delivered_customer_date)<=7 then '4-7 days'
	when datediff(day, o.order_purchase_timestamp, o.order_delivered_customer_date)<=14 then '8-14 days'
	else '14+ days'
end as delivery_bucket,
count(distinct o.order_id) as total_orders,
cast(avg(cast(r.review_score as decimal(10,2))) as decimal(10,2)) as average_review
from orders o
inner join reviews r on r.order_id=o.order_id
where o.order_delivered_customer_date is not null
group by case
	when datediff(day, o.order_purchase_timestamp, o.order_delivered_customer_date)<=3 then '0-3 days'
	when datediff(day, o.order_purchase_timestamp, o.order_delivered_customer_date)<=7 then '4-7 days'
	when datediff(day, o.order_purchase_timestamp, o.order_delivered_customer_date)<=14 then '8-14 days'
	else '14+ days'
end

-- Review score: on-time vs late delivery
select 
case 
	when o.order_estimated_delivery_date>=o.order_delivered_customer_date then 'On-time'
	else 'Late'
end as 'Delivery_status',
count(distinct o.order_id) as total_orders,
cast(avg(cast(r.review_score as decimal(10,2))) as decimal(10,2)) as average_review
from orders o
inner join reviews r on r.order_id=o.order_id
where o.order_status='delivered' and o.order_delivered_customer_date is not null
group by case
	when o.order_estimated_delivery_date>=o.order_delivered_customer_date then 'On-time'
	else 'Late'
end

--% of orders delivered late

select
cast(count(case when order_estimated_delivery_date<order_delivered_customer_date then 1 end)
*100.0/count(order_id) as decimal(10,2)) as late_percent
from orders
where order_status='delivered' and order_delivered_customer_date is not null