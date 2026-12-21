use olist;
DROP TABLE olist_GEOLOCATION_DATASET;
CREATE TABLE IF NOT EXISTS olist_geolocation_dataset (
    geolocation_zip_code_prefix VARCHAR(10),
    geolocation_lat DECIMAL(10, 8),
    geolocation_lng DECIMAL(10, 8),
    geolocation_city VARCHAR(100),
    geolocation_state CHAR(2)
);

describe olist_geolocation_dataset;
LOAD DATA LOCAL INFILE 'D:/SQL_PROJECT_01/olist_geolocation_dataset.csv'
INTO TABLE olist_geolocation_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;   
SELECT count(*) from olist_geolocation_dataset;

CREATE TABLE OLIST_ORDER_ITEMS_DATASET(
		order_id VARCHAR(35),order_item_id int,product_id varchar(35), seller_id varchar(35),
		shipping_limit_date timestamp,price decimal(10,8),
		freight_value decimal(10,8));
        
LOAD DATA LOCAL INFILE  "D:/SQL_PROJECT_01/olist_order_items_dataset.csv"
INTO TABLE OLIST_ORDER_ITEMS_DATASET
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM OLIST_ORDER_ITEMS_DATASET;  

CREATE TABLE OLIST_ORDER_PAYMENTS_DATASET(
	order_id VARCHAR(35),
    payment_sequential INT,
    payment_type VARCHAR(15),
    payment_installments INT,
    payment_value DECIMAL(10,6));
    
LOAD DATA LOCAL INFILE "D:/SQL_PROJECT_01/olist_order_payments_dataset.csv" 
INTO TABLE OLIST_ORDER_PAYMENTS_DATASET
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
IGNORE 1 ROWS;

CREATE TABLE olist_order_reviews_dataset (
    review_id VARCHAR(32),
    order_id VARCHAR(32),
    review_score TINYINT,
    review_comment_title VARCHAR(255),
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME
);

LOAD DATA LOCAL INFILE "D:/SQL_PROJECT_01/olist_order_reviews_dataset.csv" 
INTO TABLE olist_order_reviews_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM olist_order_reviews_dataset;


CREATE TABLE olist_orders_dataset (
    order_id VARCHAR(32) PRIMARY KEY,
    customer_id VARCHAR(32),
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);

LOAD DATA LOCAL INFILE "D:/SQL_PROJECT_01/olist_orders_dataset.csv" 
INTO TABLE olist_orders_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM olist_orders_dataset;

CREATE TABLE olist_sellers_dataset (
    seller_id VARCHAR(32) PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(10),
    seller_city VARCHAR(100),
    seller_state CHAR(2)
);

LOAD DATA LOCAL INFILE 'D:/SQL_PROJECT_01/olist_sellers_dataset.csv'
INTO TABLE olist_sellers_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
IGNORE 1 ROWS;


CREATE TABLE olist_product_category_dataset (
    product_category_name VARCHAR(100),
    product_category_name_english VARCHAR(100)
);

LOAD DATA LOCAL INFILE "D:/SQL_PROJECT_01/product_category_name_translation.csv"
INTO TABLE olist_product_category_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
IGNORE 1 ROWS;


       