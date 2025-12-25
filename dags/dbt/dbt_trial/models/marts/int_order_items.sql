select 
lineitems.order_item_key,
orders.order_key,
orders.customer_key,
orders.order_date,
lineitems.extended_price,
lineitems.part_key,
lineitems.line_number,
{{data_pipeline.discounted_amount('lineitems.extended_price', 'lineitems.discount')}} as discounted_amount
from 
{{ ref('stg_tpch_orders') }} as orders
join
{{ ref('stg_tpch_lineitems') }} as lineitems
on orders.order_key = lineitems.order_key
order by orders.order_date