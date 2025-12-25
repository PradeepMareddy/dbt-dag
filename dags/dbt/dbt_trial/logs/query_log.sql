-- created_at: 2025-12-25T19:57:08.285192+00:00
-- finished_at: 2025-12-25T19:57:08.435904+00:00
-- elapsed: 150ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c14b0d-0000-570f-0012-8d5b00041f86
-- desc: Get table schema
describe table "SNOWFLAKE_SAMPLE_DATA"."TPCH_SF1"."LINEITEM";
-- created_at: 2025-12-25T19:57:08.472095+00:00
-- finished_at: 2025-12-25T19:57:08.865245+00:00
-- elapsed: 393ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c14b0d-0000-5716-0012-8d5b0004619e
-- desc: Get table schema
describe table "SNOWFLAKE_SAMPLE_DATA"."TPCH_SF1"."ORDERS";
-- created_at: 2025-12-25T19:57:09.695964+00:00
-- finished_at: 2025-12-25T19:57:09.806115+00:00
-- elapsed: 110ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c14b0d-0000-5716-0012-8d5b000461a2
-- desc: execute adapter call
show terse schemas in database DBT_DB
    limit 10000
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2025-12-25T19:57:10.574738+00:00
-- finished_at: 2025-12-25T19:57:10.694820+00:00
-- elapsed: 120ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.stg_tpch_orders
-- query_id: 01c14b0d-0000-5710-0012-8d5b0003efce
-- desc: not provided
use warehouse DBT_WH;
-- created_at: 2025-12-25T19:57:10.699797+00:00
-- finished_at: 2025-12-25T19:57:10.865448+00:00
-- elapsed: 165ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.stg_tpch_orders
-- query_id: 01c14b0d-0000-570e-0012-8d5b0004714e
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "DBT_DB"."DBT_SCHEMA" LIMIT 10000;
-- created_at: 2025-12-25T19:57:10.872316+00:00
-- finished_at: 2025-12-25T19:57:11.073916+00:00
-- elapsed: 201ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.stg_tpch_orders
-- query_id: 01c14b0d-0000-570f-0012-8d5b00041f8a
-- desc: execute adapter call
create or replace   view DBT_DB.DBT_SCHEMA.stg_tpch_orders
  
   as (
    SELECT
  o_orderkey as order_key,
  o_custkey as customer_key,
  o_orderstatus as status_code,
  o_totalprice as total_price,
  o_orderdate as order_date
FROM
  snowflake_sample_data.tpch_sf1.orders
  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.data_pipeline.stg_tpch_orders", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2025-12-25T19:57:11.054343+00:00
-- finished_at: 2025-12-25T19:57:11.168474+00:00
-- elapsed: 114ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.stg_tpch_lineitems
-- query_id: 01c14b0d-0000-570e-0012-8d5b00047152
-- desc: not provided
use warehouse DBT_WH;
-- created_at: 2025-12-25T19:57:11.077475+00:00
-- finished_at: 2025-12-25T19:57:11.182129+00:00
-- elapsed: 104ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.stg_tpch_orders
-- query_id: 01c14b0d-0000-5716-0012-8d5b000461a6
-- desc: not provided
use warehouse DBT_WH;
-- created_at: 2025-12-25T19:57:11.174402+00:00
-- finished_at: 2025-12-25T19:57:11.444061+00:00
-- elapsed: 269ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.stg_tpch_lineitems
-- query_id: 01c14b0d-0000-5711-0012-8d5b00042fde
-- desc: execute adapter call
create or replace   view DBT_DB.DBT_SCHEMA.stg_tpch_lineitems
  
   as (
    select 
md5(cast(coalesce(cast(l_orderkey as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(l_linenumber as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) as order_item_key,
l_orderkey as order_key,
l_partkey as part_key,
l_linenumber as line_number,
l_quantity as quantity,
l_extendedprice as extended_price,
l_discount as discount,
l_tax as tax_rate
from 
snowflake_sample_data.tpch_sf1.lineitem
  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.data_pipeline.stg_tpch_lineitems", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2025-12-25T19:57:11.446233+00:00
-- finished_at: 2025-12-25T19:57:11.546402+00:00
-- elapsed: 100ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.stg_tpch_lineitems
-- query_id: 01c14b0d-0000-570f-0012-8d5b00041f8e
-- desc: not provided
use warehouse DBT_WH;
-- created_at: 2025-12-25T19:57:11.547706+00:00
-- finished_at: 2025-12-25T19:57:11.652583+00:00
-- elapsed: 104ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.int_order_items
-- query_id: 01c14b0d-0000-5718-0012-8d5b000451ba
-- desc: not provided
use warehouse DBT_WH;
-- created_at: 2025-12-25T19:57:11.660188+00:00
-- finished_at: 2025-12-25T19:57:16.095819+00:00
-- elapsed: 4.4s
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.int_order_items
-- query_id: 01c14b0d-0000-5710-0012-8d5b0003efd2
-- desc: execute adapter call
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

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.data_pipeline.int_order_items", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2025-12-25T19:57:16.098686+00:00
-- finished_at: 2025-12-25T19:57:16.349362+00:00
-- elapsed: 250ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.int_order_items
-- query_id: 01c14b0d-0000-5716-0012-8d5b000461aa
-- desc: not provided
use warehouse DBT_WH;
-- created_at: 2025-12-25T19:57:16.945300+00:00
-- finished_at: 2025-12-25T19:57:17.742126+00:00
-- elapsed: 796ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.int_order_items_summary
-- query_id: 01c14b0d-0000-570e-0012-8d5b00047156
-- desc: not provided
use warehouse DBT_WH;
-- created_at: 2025-12-25T19:57:17.747929+00:00
-- finished_at: 2025-12-25T19:57:18.860203+00:00
-- elapsed: 1.1s
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.int_order_items_summary
-- query_id: 01c14b0d-0000-5710-0012-8d5b0003efd6
-- desc: execute adapter call
create or replace transient  table DBT_DB.DBT_SCHEMA.int_order_items_summary
    
    
    
    as (select 
order_key,
sum(extended_price) as gross_items_sales_amount,
sum(discounted_amount) as item_discount_amount
from 
DBT_DB.DBT_SCHEMA.int_order_items 
group by order_key
    )

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.data_pipeline.int_order_items_summary", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2025-12-25T19:57:18.861787+00:00
-- finished_at: 2025-12-25T19:57:18.938022+00:00
-- elapsed: 76ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.int_order_items_summary
-- query_id: 01c14b0d-0000-5711-0012-8d5b00042fe2
-- desc: not provided
use warehouse DBT_WH;
-- created_at: 2025-12-25T19:57:18.938892+00:00
-- finished_at: 2025-12-25T19:57:19.041897+00:00
-- elapsed: 103ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.fct_orders
-- query_id: 01c14b0d-0000-5716-0012-8d5b000461ae
-- desc: not provided
use warehouse DBT_WH;
-- created_at: 2025-12-25T19:57:19.047239+00:00
-- finished_at: 2025-12-25T19:57:20.288868+00:00
-- elapsed: 1.2s
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.fct_orders
-- query_id: 01c14b0d-0000-5718-0012-8d5b000451be
-- desc: execute adapter call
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

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.data_pipeline.fct_orders", "profile_name": "default", "target_name": "dev"} */;
-- created_at: 2025-12-25T19:57:20.291789+00:00
-- finished_at: 2025-12-25T19:57:20.374210+00:00
-- elapsed: 82ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.data_pipeline.fct_orders
-- query_id: 01c14b0d-0000-570e-0012-8d5b0004715a
-- desc: not provided
use warehouse DBT_WH;
