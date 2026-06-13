-- depends_on: {{ ref('stg_tpch_orders') }}

SELECT
    orders.order_key,
    orders.customer_key,
    orders.order_date,
    line_item.order_line_key,
    line_item.part_key,
    line_item.line_number,
    line_item.extended_price,
    {{ discounted_amount('line_item.extended_price', 'line_item.discount_percentage') }} as item_discount_amount
FROM
    {{ ref('stg_tpch_orders') }} as orders
JOIN
    {{ ref('stg_tpch_line_items') }} as line_item
        ON orders.order_key = line_item.order_key
order by
    orders.order_date