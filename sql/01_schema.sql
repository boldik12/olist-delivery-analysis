-- =====================================================================
-- 01_schema.sql – vytvoření databáze a tabulek (MySQL 8)
-- Projekt: Olist – doručení vs. spokojenost a retence
-- =====================================================================
-- TODO:
--   [ ] CREATE DATABASE olist; USE olist;
--   [ ] tabulky: customers, orders, order_items, order_payments,
--       order_reviews, products, sellers, product_category_name_translation
--   [ ] datové typy (DATETIME pro časy, DECIMAL pro ceny)
--   [ ] primární klíče – pozor: review_id NENÍ unikátní
--   [ ] (volitelně) cizí klíče / indexy na join sloupce
-- =====================================================================

-- 01_schema.sql
CREATE DATABASE IF NOT EXISTS olist;
USE olist;

DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
  customer_id VARCHAR(32) PRIMARY KEY,
  customer_unique_id VARCHAR(32),
  customer_zip_code_prefix VARCHAR(5),
  customer_city VARCHAR(100),
  customer_state CHAR(2)
);

DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
  order_id VARCHAR(32) PRIMARY KEY,
  customer_id VARCHAR(32),
  order_status VARCHAR(20),
  order_purchase_timestamp DATETIME,
  order_approved_at DATETIME NULL,
  order_delivered_carrier_date DATETIME NULL,
  order_delivered_customer_date DATETIME NULL,
  order_estimated_delivery_date DATETIME NULL,
  INDEX idx_orders_customer (customer_id)
);

DROP TABLE IF EXISTS order_items;
CREATE TABLE order_items (
  order_id VARCHAR(32),
  order_item_id INT,
  product_id VARCHAR(32),
  seller_id VARCHAR(32),
  shipping_limit_date DATETIME,
  price DECIMAL(10,2),
  freight_value DECIMAL(10,2),
  PRIMARY KEY (order_id, order_item_id),
  INDEX idx_order_items_product (product_id),
  INDEX idx_order_items_seller (seller_id)
);

DROP TABLE IF EXISTS order_payments;
CREATE TABLE order_payments (
  order_id VARCHAR(32),
  payment_sequential INT,
  payment_type VARCHAR(20),
  payment_installments INT,
  payment_value DECIMAL(10,2),
  INDEX idx_order_payments_order (order_id)
);

-- review_id schválně NENÍ primární klíč – zjistíš proč
DROP TABLE IF EXISTS order_reviews;
CREATE TABLE order_reviews (
  review_id VARCHAR(32),
  order_id VARCHAR(32),
  review_score TINYINT,
  review_comment_title TEXT,
  review_comment_message TEXT,
  review_creation_date DATETIME,
  review_answer_timestamp DATETIME,
  INDEX idx_order_reviews_order (order_id)
);

DROP TABLE IF EXISTS products;
CREATE TABLE products (
  product_id VARCHAR(32) PRIMARY KEY,
  product_category_name VARCHAR(100),
  product_name_length INT NULL,
  product_description_length INT NULL,
  product_photos_qty INT NULL,
  product_weight_g INT NULL,
  product_length_cm INT NULL,
  product_height_cm INT NULL,
  product_width_cm INT NULL
);

DROP TABLE IF EXISTS sellers;
CREATE TABLE sellers (
  seller_id VARCHAR(32) PRIMARY KEY,
  seller_zip_code_prefix VARCHAR(5),
  seller_city VARCHAR(100),
  seller_state CHAR(2)
);

DROP TABLE IF EXISTS category_translation;
CREATE TABLE category_translation (
  product_category_name VARCHAR(100) PRIMARY KEY,
  product_category_name_english VARCHAR(100)
);