/*create table*/
CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(100),
email VARCHAR(150),
signup_date DATE,
country VARCHAR(50)
);

CREATE TABLE products (
product_id INT PRIMARY KEY,
product_name VARCHAR(100),
category VARCHAR(50),
price NUMERIC(10,2)
);

CREATE TABLE orders (
order_id INT,
customer_id INT,
order_date DATE,
sales_rep_id INT,
status VARCHAR(30)
);

CREATE TABLE order_items (
order_item_id INT PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT,
unit_price NUMERIC(10,2)

);

CREATE TABLE sales_reps (
sales_rep_id INT PRIMARY KEY,
rep_name VARCHAR(100),
region VARCHAR(50)
);

CREATE TABLE spotify_tracks (
track_id VARCHAR(50),
track_name VARCHAR(200),
artist_name VARCHAR(150),
album_name VARCHAR(150),
release_date DATE,
popularity INT,
duration_ms INT,
explicit BOOLEAN
);