
  
    

create or replace transient  table DBT_DB.DBT_SCHEMA.int_order_items
    
    
    
    as (select 
lineitems.order_item_key,
orders.order_key,
orders.customer_key,
orders.order_date,
lineitems.extended_price,
lineitems.part_key,
lineitems.line_number,

  (1*lineitems.extended_price * lineitems.discount/100)::decimal(16,2)
 as discounted_amount
from 
DBT_DB.DBT_SCHEMA.stg_tpch_orders as orders
join
DBT_DB.DBT_SCHEMA.stg_tpch_lineitems as lineitems
on orders.order_key = lineitems.order_key
order by orders.order_date
    )
;


  