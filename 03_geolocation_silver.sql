-- creating a clean 3NF table for Customer table
create database olist_silver;
use olist_silver;
select count(*) from olist.customers;
select * from customers;
create table olist_silver.customer_silver as
select olist.customers.customer_id,olist.customers.customer_unique_id,olist.customers.customer_zip_code_prefix from olist.customers;
select count(*) from olist_silver.customer_silver;


Create table olist_silver.geolocation_silver as
select DISTINCT geolocation_zip_code_prefix, geolocation_city, geolocation_state from olist.geolocation;

SELECT * FROM OLIST_SILVER.GEOLOCATION_SILVER;

UPDATE olist_silver.geolocation_silver
SET geolocation_city = 'sao paulo'
WHERE geolocation_city = 'são paulo';

select distinct geolocation_city from geolocation_silver;

UPDATE olist_silver.geolocation_silver
SET geolocation_city = LOWER(
    REPLACE(
    REPLACE(
    REPLACE(
    REPLACE(
    REPLACE(
    REPLACE(
    REPLACE(
    REPLACE(
    REPLACE(
    REPLACE(
    REPLACE(
    REPLACE(LOWER(geolocation_city),
        'á', 'a'),
        'à', 'a'),
        'â', 'a'),
        'ã', 'a'),
        'é', 'e'),
        'ê', 'e'),
        'í', 'i'),
        'ó', 'o'),
        'ô', 'o'),
        'õ', 'o'),
        'ú', 'u'),
        'ç', 'c')
);

select count(*) from olist_silver.geolocation_silver;
select count(distinct geolocation_zip_code_prefix) from olist_silver.geolocation_silver;

SELECT 
    geolocation_zip_code_prefix, 
    geolocation_city, 
    geolocation_state, 
    COUNT(*) AS duplicate_count
FROM olist_silver.geolocation_silver
GROUP BY geolocation_zip_code_prefix, geolocation_city, geolocation_state
HAVING COUNT(*) > 1;


SELECT 
    geolocation_zip_code_prefix, 
    COUNT(*) AS duplicate_count
FROM olist_silver.geolocation_silver
GROUP BY geolocation_zip_code_prefix
HAVING COUNT(*) > 1;

select count(distinct geolocation_zip_code_prefix) from geolocation_silver

CREATE TABLE olist_silver.geolocation_silver_clean AS
WITH RankedGeo AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY geolocation_zip_code_prefix 
               ORDER BY geolocation_zip_code_prefix
           ) AS rn
    FROM olist_silver.geolocation_silver
)
SELECT 
    geolocation_zip_code_prefix,
    geolocation_city,
    geolocation_state
FROM RankedGeo
WHERE rn = 1;

drop table olist_silver.geolocation_silver;
rename table olist_silver.geolocation_silver_clean to geolocation_silver;