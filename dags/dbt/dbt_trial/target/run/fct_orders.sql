
  
    

create or replace transient  table DBT_DB.DBT_SCHEMA.fct_orders
    
    
    
    as (select 
order_items.*,
order_items_summary.gross_items_sales_amount,
order_items_summary.item_discount_amount
from 
DBT_DB.DBT_SCHEMA.stg_tpch_orders as order_items
join 
DBT_DB.DBT_SCHEMA.int_order_items_summary as order_items_summary
on order_items.order_key = order_items_summary.order_key
order by order_items.order_date
    )
;


  