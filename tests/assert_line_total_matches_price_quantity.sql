-- Business rule: line_total should equal unit_price multiplied by quantity.
-- If this fails, revenue and quantity cannot be reconciled at the declared line-item grain.
-- dbt custom tests pass when this query returns zero rows.
select
    order_line_key,
    unit_price,
    quantity,
    line_total
from {{ ref('fct_order_line') }}
where abs(line_total - (unit_price * quantity)) > 0.01
