select * from olist.orders;

select customer_id, count(customer_id) as customer_id_count from olist.orders group by customer_id having count(customer_id) > 1;
select count(distinct order_id) from olist.orders;
use olist;

select c.customer_id,c.customer_zip_code_prefix,o.order_id
from customers c join orders o on c.customer_id = o.customer_id;


with cust as (select c.customer_id,c.customer_zip_code_prefix,o.order_id
from customers c join orders o on c.customer_id = o.customer_id)
select COUNT(DISTINCT customer_id) from cust;

create table olist_silver.order_silver 
select * from olist.orders;

update olist.orders 
set order_delivered_carrier_date = Null
where cast(order_delivered_carrier_date as char) = '0000-00-00 00:00:00';



