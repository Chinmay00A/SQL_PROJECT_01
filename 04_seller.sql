use olist;

 select * from sellers;
 select count(*) from sellers;
 select count(distinct seller_id) from sellers;

create table olist_silver.seller_silver as
select olist.sellers.seller_id, olist.sellers.seller_zip_code_prefix from olist.sellers;