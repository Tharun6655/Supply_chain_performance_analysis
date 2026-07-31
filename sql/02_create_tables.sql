CREATE TABLE customers
(
    customer_id INT PRIMARY KEY,

    customer_fname VARCHAR(100),

    customer_lname VARCHAR(100),

    customer_email VARCHAR(255),

    customer_segment VARCHAR(100)
);

select * from customers 

CREATE TABLE products
(
    product_id INT PRIMARY KEY,

    product_name VARCHAR(255),

    category_id INT,

    department_id INT,

    product_price DECIMAL(10,2)
);


CREATE TABLE categories
(
    category_id INT PRIMARY KEY,

    category_name VARCHAR(100)
);


CREATE TABLE departments
(
    department_id INT PRIMARY KEY,

    department_name VARCHAR(100)
);

CREATE TABLE shipping
(
    shipping_id INT PRIMARY KEY,

    shipping_mode VARCHAR(50),

    delivery_status VARCHAR(100),

    shipping_days INT,

    scheduled_days INT
);


CREATE TABLE location
(
    location_id INT PRIMARY KEY,

    country VARCHAR(100),

    state VARCHAR(100),

    city VARCHAR(100),

    market VARCHAR(100),

    region VARCHAR(100)
);


CREATE TABLE orders
(
    order_id VARCHAR(50) PRIMARY KEY,

    customer_id INT,

    product_id INT,

    shipping_id INT,

    location_id INT,

    order_date DATE,

    shipping_date DATE,

    quantity INT,

    sales DECIMAL(10,2),

    profit DECIMAL(10,2)
);


ALTER TABLE orders

ADD CONSTRAINT fk_customer

FOREIGN KEY(customer_id)

REFERENCES customers(customer_id);




SHOW TABLES;


DESCRIBE location 
DESCRIBE orders 
DESCRIBE products 

--Total tables -- 
select * from products
select * from customers
select * from location
SELECT * from orders 
select * from shipping 
select * from departments
select * from categories 





