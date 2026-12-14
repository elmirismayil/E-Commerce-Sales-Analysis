
select * from customers;
select * from orders;
select * from order_items;

with customer_rfm as (
    select c.customer_unique_id, max(o.order_purchase_timestamp) as last_order, 
    sum(oi.price) as total_spending, 
    count(distinct o.order_id) as total_orders,
    datediff(day, max(o.order_purchase_timestamp), (select max(order_purchase_timestamp) from orders)) as recency_days
    from customers c
    inner join orders o on o.customer_id=c.customer_id
    inner join order_items oi on oi.order_id=o.order_id
    where o.order_status='delivered'
    group by c.customer_unique_id
),
rfm_scores as (
    select *,
           -- most recent customers get the highest score (5)
           ntile(5) over (order by recency_days desc) as r_score,
           -- most customers ordered only once, so frequency uses fixed rules instead of NTILE
           case when total_orders = 1 then 1
                when total_orders = 2 then 3
                else 5 end as f_score,
           ntile(5) over (order by total_spending asc) as m_score
    from customer_rfm
),
rfm_segments as (
    select *,
           case
               when f_score >= 3 and r_score >= 4 then 'Champions'
               when f_score >= 3 then 'Loyal'
               when r_score >= 4 and f_score = 1 then 'New Customers'
               when r_score <= 2 and m_score >= 4 then 'At Risk (High Value)'
               when r_score <= 2 then 'Lost'
               else 'Needs Attention'
           end as segment
    from rfm_scores
)
-- Segment summary
select segment,
       count(*) as customers,
       cast(count(*) * 100.0 / sum(count(*)) over () as decimal(10,2)) as pct_customers,
       cast(sum(total_spending) as decimal(12,2)) as revenue,
       cast(sum(total_spending) * 100.0 / sum(sum(total_spending)) over () as decimal(10,2)) as pct_revenue,
       cast(avg(total_spending) as decimal(10,2)) as avg_spending,
       avg(recency_days) as avg_recency_days
from rfm_segments
group by segment
order by revenue desc;
