-- created_at: 2025-12-04T05:43:14.715495900+00:00
-- finished_at: 2025-12-04T05:43:14.867874300+00:00
-- elapsed: 152ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c0d197-3202-27f8-0000-0011de5ea029
-- desc: execute adapter call
show terse schemas in database analytics
    limit 10000
/* {"app":"dbt","dbt_version":"2.0.0","profile_name":"default","target_name":"dev","connection_name":""} */;
-- created_at: 2025-12-04T05:43:15.619667500+00:00
-- finished_at: 2025-12-04T05:43:15.714591600+00:00
-- elapsed: 94ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.jaffle_shop.customers
-- query_id: 01c0d197-3202-2803-0000-0011de5e9035
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "ANALYTICS"."DBT_SUNIL" LIMIT 10000;
-- created_at: 2025-12-04T05:43:15.728191600+00:00
-- finished_at: 2025-12-04T05:43:16.033927500+00:00
-- elapsed: 305ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.jaffle_shop.customers
-- query_id: 01c0d197-3202-27fd-0000-0011de5e703d
-- desc: execute adapter call
create or replace   view analytics.dbt_sunil.customers
  
   as (
    with customers as (

    select
        id as customer_id,
        first_name,
        last_name

    from raw.jaffle_shop.customers

),

orders as (

    select
        id as order_id,
        user_id as customer_id,
        order_date,
        status

    from raw.jaffle_shop.orders

),

customer_orders as (

    select
        customer_id,

        min(order_date) as first_order_date,
        max(order_date) as most_recent_order_date,
        count(order_id) as number_of_orders

    from orders

    group by 1

),


final as (

    select
        customers.customer_id,
        customers.first_name,
        customers.last_name,
        customer_orders.first_order_date,
        customer_orders.most_recent_order_date,
        coalesce(customer_orders.number_of_orders, 0) as number_of_orders

    from customers

    left join customer_orders using (customer_id)

)

select * from final
  )
/* {"app":"dbt","dbt_version":"2.0.0","profile_name":"default","target_name":"dev","node_id":"model.jaffle_shop.customers"} */;
