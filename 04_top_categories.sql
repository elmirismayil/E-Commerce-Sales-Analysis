select * from order_items
select * from products
select * from category_name
--Top 10 categories by revenue
--While health_beauty leads in total revenue, watches_gifts has the highest average order value ($212 vs $143) — 

select top 10 c.product_category_name_english, 
count(distinct oi.order_id) as total_orders,
sum(oi.price) as total_income,
cast(round(sum(oi.price)/count(distinct oi.order_id),2) as decimal(10,2)) as average_order_value
from orders o
inner join order_items oi on o.order_id=oi.order_id
inner join products p on oi.product_id=p.product_id
inner join category_name c on c.product_category_name=p.product_category_name
where o.order_status='delivered'
group by c.product_category_name_english
order by total_income desc


-- Bottom 10 categories by revenue
-- Finding: security_and_services has only 2 orders — likely a niche/newly listed category

select top 10 c.product_category_name_english,
count(distinct oi.order_id) as total_orders,
sum(oi.price) as total_income,
cast(round(sum(oi.price)/count(distinct oi.order_id),2) as decimal(10,2)) as average_order_value
from orders o
inner join order_items oi on o.order_id=oi.order_id
inner join products p on oi.product_id=p.product_id
inner join category_name c on c.product_category_name=p.product_category_name
where o.order_status='delivered'
group by c.product_category_name_english
order by total_income asc

--Top 10 categories by review score (at least 100 orders)

select top 10 c.product_category_name_english,
count(distinct o.order_id) as total_orders,
cast(avg(cast(r.review_score as decimal(10,2))) as decimal(10,2)) as average_review 
from orders o
inner join order_items oi on o.order_id=oi.order_id
inner join products p on p.product_id=oi.product_id
inner join category_name c on c.product_category_name=p.product_category_name
inner join reviews r on r.order_id=o.order_id
where o.order_status='delivered'
group by c.product_category_name_english
having count(distinct o.order_id)>100
order by average_review desc

--Average review scores of top 10 categories by revenue

select top 10 c.product_category_name_english,
count(distinct o.order_id) as total_orders,
cast(avg(cast(r.review_score as decimal(10,2))) as decimal(10,2)) as average_review 
from orders o
inner join order_items oi on o.order_id=oi.order_id
inner join products p on p.product_id=oi.product_id
inner join category_name c on c.product_category_name=p.product_category_name
inner join reviews r on r.order_id=o.order_id
where o.order_status='delivered' and c.product_category_name_english in
(
	select top 10 c2.product_category_name_english
	from orders o2
	inner join order_items oi2 on o2.order_id=oi2.order_id
	inner join products p2 on oi2.product_id=p2.product_id
	inner join category_name c2 on c2.product_category_name=p2.product_category_name
	where o2.order_status='delivered'
	group by c2.product_category_name_english
	order by sum(oi2.price) desc
)
group by c.product_category_name_english
order by total_orders desc


