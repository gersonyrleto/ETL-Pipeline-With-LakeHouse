SELECT
    *
FROM
    {{ ref('fct_orders') }}
WHERE
    date(order_date) > CURRENT_DATE()
    OR date(order_date) < '1992-01-01'