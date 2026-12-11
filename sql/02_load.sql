-- =====================================================================
-- 02_load.sql – načtení CSV z ../data (LOAD DATA LOCAL INFILE)
-- =====================================================================
-- TODO:
--   [ ] povolit local_infile
--   [ ] LOAD DATA pro každou tabulku (FIELDS TERMINATED BY ',',
--       ENCLOSED BY '"', IGNORE 1 LINES)
--   [ ] prázdné řetězce v datumech → NULL (NULLIF)
--   [ ] kontrola počtů řádků po načtení:
--       orders 99 441 | customers 99 441 | order_items 112 650
--       payments 103 886 | reviews ~99 200 | products 32 951 | sellers 3 095
-- =====================================================================
USE olist;

-- sellers
TRUNCATE TABLE sellers;
LOAD DATA LOCAL INFILE '/Users/bold/Documents/olist-delivery-analysis/data/olist_sellers_dataset.csv'
INTO TABLE sellers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM sellers;
-- customers
TRUNCATE TABLE customers;
LOAD DATA LOCAL INFILE '/Users/bold/Documents/olist-delivery-analysis/data/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM customers;

-- order_items
TRUNCATE TABLE order_items;
LOAD DATA LOCAL INFILE '/Users/bold/Documents/olist-delivery-analysis/data/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM order_items;

-- order_payments
TRUNCATE TABLE order_payments;
LOAD DATA LOCAL INFILE '/Users/bold/Documents/olist-delivery-analysis/data/olist_order_payments_dataset.csv'
INTO TABLE order_payments
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM order_payments;

-- orders (prázdná data → NULL)
TRUNCATE TABLE orders;
LOAD DATA LOCAL INFILE '/Users/bold/Documents/olist-delivery-analysis/data/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, customer_id, order_status, order_purchase_timestamp,
 @approved, @carrier, @delivered, order_estimated_delivery_date)
SET order_approved_at             = NULLIF(@approved, ''),
    order_delivered_carrier_date  = NULLIF(@carrier, ''),
    order_delivered_customer_date = NULLIF(@delivered, '');

SELECT COUNT(*) FROM orders;

SELECT COUNT(*) FROM olist.orders WHERE order_delivered_customer_date IS NULL;
-- products (prázdné hodnoty → NULL; 610 produktů bez kategorie, 2 bez rozměrů)
TRUNCATE TABLE products;
LOAD DATA LOCAL INFILE '/Users/bold/Documents/olist-delivery-analysis/data/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(product_id, @cat, @name_len, @desc_len, @photos, @weight, @length, @height, @width)
SET product_category_name      = NULLIF(@cat, ''),
    product_name_length        = NULLIF(@name_len, ''),
    product_description_length = NULLIF(@desc_len, ''),
    product_photos_qty         = NULLIF(@photos, ''),
    product_weight_g           = NULLIF(@weight, ''),
    product_length_cm          = NULLIF(@length, ''),
    product_height_cm          = NULLIF(@height, ''),
    product_width_cm           = NULLIF(@width, '');

SELECT COUNT(*) FROM products;

-- order_reviews (Windows konce řádků \r\n; komentáře obsahují zalomení uvnitř uvozovek)
TRUNCATE TABLE order_reviews;
LOAD DATA LOCAL INFILE '/Users/bold/Documents/olist-delivery-analysis/data/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''   -- texty obsahují zpětné lomítko \, nesmí se brát jako escape znak
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(review_id, order_id, review_score, @title, @message, review_creation_date, review_answer_timestamp)
SET review_comment_title   = NULLIF(@title, ''),
    review_comment_message = NULLIF(@message, '');

SELECT COUNT(*) FROM order_reviews;

-- category_translation (Windows konce řádků \r\n)
TRUNCATE TABLE category_translation;
LOAD DATA LOCAL INFILE '/Users/bold/Documents/olist-delivery-analysis/data/product_category_name_translation.csv'
INTO TABLE category_translation
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM category_translation;
