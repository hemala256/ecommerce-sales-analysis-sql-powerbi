CREATE DATABASE ecommerce_project;
USE ecommerce_project;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  gender VARCHAR(10),
  age INT,
  city VARCHAR(50),
  state VARCHAR(50),
  signup_date DATE
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  category VARCHAR(50),
  unit_price DECIMAL(10,2),
  cost_price DECIMAL(10,2)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  product_id INT,
  order_date DATE,
  quantity INT,
  discount_percent INT,
  order_status VARCHAR(20),
  payment_method VARCHAR(30),
  rating INT NULL
);


                                                                    