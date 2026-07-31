USE supply_chain_analytics;

SHOW TABLES;

SELECT COUNT(*) FROM customers;

SELECT COUNT(*) FROM products;

SELECT COUNT(*) FROM orders;

SELECT COUNT(*) FROM shipping;

SELECT COUNT(*) FROM location;

select round(sum(sales),2) as revenue 
from orders

select round(sum(profit),2) as total_profit 
from orders 

select c.customer_id,concat(c.customer_fname,' ',c.customerslname) as customer_name,
round(sum(sales),2) as revenue  
from customers as c join orders as o 
on c.customer_id=o.customer_id  
group by c.customer_id,customer_name 
order by revenue desc 
limit 10  


SELECT
c.customer_segment,
ROUND(SUM(o.sales),2) AS sales
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
GROUP BY c.customer_segment
ORDER BY sales DESC;

select p.product_name,round(sum(o.sales),2) as sales 
from products as p join orders as o 
on p.product_id=o.product_id 
group by p.product_name 
order by sales desc 
limit 10
 
select p.product_name,round(sum(o.profit),2) as profit 
from  products as p join orders as o 
group by p.product_name
order by profit desc 
limit 10

SELECT
cat.category_name,
ROUND(SUM(o.sales),2) AS sales
FROM categories cat
JOIN products p
ON cat.category_id=p.category_id
JOIN orders o
ON p.product_id=o.product_id
GROUP BY cat.category_name
ORDER BY sales DESC;

select d.department_name,round(sum(o.sales),2) as sales 
from departments as d join products as p 
on d.department_id=p.department_id
join orders as o 
on p.product_id=o.product_id 
group by d.department_name 
order by sales desc

select l.order_country,round(sum(o.sales),2) as revenue 
from location as l join orders as  o 
on l.location_id=o.location_id 
group by order_country 
order by revenue desc  

select * from orders
select * from location

SELECT
l.order_region,
ROUND(SUM(o.sales),2) AS revenue
FROM location l
JOIN orders o
ON l.location_id=o.location_id
GROUP BY l.order_region
ORDER BY revenue DESC;



SELECT
ROUND(AVG(days_shipping_real),2)
FROM shipping;

SELECT
shipping_mode,
COUNT(*) AS total
FROM shipping
GROUP BY shipping_mode;

SELECT
delivery_status,
COUNT(*) AS orders
FROM shipping
GROUP BY delivery_status;


select year(order_date) as year,month(order_date) as month,round(sum(sales),2) as revenue 
from orders 
group by year(order_date),month(order_date) 
order by year,month

		
select * from shipping
