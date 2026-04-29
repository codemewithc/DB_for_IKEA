-- =============================================================================
-- Phase 2: analytical queries (PostgreSQL, set-based SQL only).
-- Run against a database loaded with schema.sql, 1_schema_expansion.sql,
-- and 2_expanded_seed_data.sql.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Operation 1 — Profitability analysis (technical report part 2.1: joins,
-- aggregations). Compare total sales revenue for Q1 2026 between:
--   (a) orders attributed to online customers, vs
--   (b) orders attributed to preferred retail stores of physical customers.
-- Logic: classify each order via EXISTS to ONLINE / PHYSICAL subtype tables,
-- aggregate SUM(total_amount), UNION ALL, then sort by revenue descending.
-- Quarter window: 2026-01-01 inclusive through 2026-03-31 inclusive.
-- -----------------------------------------------------------------------------
SELECT channel,
       outlet_name,
       revenue
FROM (
    SELECT 'Online'::TEXT AS channel,
           'All online customers'::TEXT AS outlet_name,
           ROUND(SUM(so.total_amount), 2) AS revenue
    FROM SALES_ORDER so
    JOIN ONLINE_CUSTOMER oc ON oc.customer_id = so.customer_id
    WHERE so.order_date >= TIMESTAMP '2026-01-01 00:00:00'
      AND so.order_date < TIMESTAMP '2026-04-01 00:00:00'

    UNION ALL

    SELECT 'Retail store'::TEXT AS channel,
           st.unique_name AS outlet_name,
           ROUND(SUM(so.total_amount), 2) AS revenue
    FROM SALES_ORDER so
    JOIN PHYSICAL_CUSTOMER pc ON pc.customer_id = so.customer_id
    JOIN STORE st ON st.store_id = pc.preferred_store_id
    WHERE so.order_date >= TIMESTAMP '2026-01-01 00:00:00'
      AND so.order_date < TIMESTAMP '2026-04-01 00:00:00'
    GROUP BY st.store_id, st.unique_name
) AS revenue_by_channel
ORDER BY revenue DESC;


-- -----------------------------------------------------------------------------
-- Operation 2 — Fulfillment efficiency filter (technical report part 2.1:
-- joins, complex filters). Pending HOME_DELIVERY orders for ONLINE customers
-- with a shipping address in Italy and no carrier assigned yet (carrier and
-- tracking both empty / NULL). Tables touched: CUSTOMER, ONLINE_CUSTOMER,
-- SALES_ORDER, FULFILLMENT_REQUEST, HOME_DELIVERY_DETAILS (5+).
-- -----------------------------------------------------------------------------
SELECT so.order_id,
       so.order_date,
       so.status,
       c.email,
       oc.default_shipping_address,
       hdd.delivery_address
FROM SALES_ORDER so
JOIN CUSTOMER c ON c.customer_id = so.customer_id
JOIN ONLINE_CUSTOMER oc ON oc.customer_id = c.customer_id
JOIN FULFILLMENT_REQUEST fr
  ON fr.order_id = so.order_id
 AND fr.fulfillment_type = 'HOME_DELIVERY'
JOIN HOME_DELIVERY_DETAILS hdd
  ON hdd.fulfillment_id = fr.fulfillment_id
 AND hdd.order_id = fr.order_id
WHERE so.status = 'Pending'
  AND oc.default_shipping_address ILIKE '%Italy%'
  AND (hdd.carrier_name IS NULL OR TRIM(hdd.carrier_name) = '')
  AND (hdd.tracking_number IS NULL OR TRIM(hdd.tracking_number) = '');


-- -----------------------------------------------------------------------------
-- Operation 3 — Inventory vs. pickup liability (technical report part 2.1:
-- joins, aggregations, cross-domain logic).
-- (A) Total on-shelf asset value using PRODUCT.standard_cost * STORE_INVENTORY.
-- (B) Total sale value (locked line prices) for orders that are store PICKUP
--     but not yet fulfilled (pending liability at pickup stores).
-- -----------------------------------------------------------------------------
SELECT
    (
        SELECT ROUND(SUM(si.quantity_on_hand * p.standard_cost::NUMERIC), 2)
        FROM STORE_INVENTORY si
        JOIN PRODUCT p ON p.product_id = si.product_id
    ) AS total_store_shelf_value_at_standard_cost,
    (
        SELECT ROUND(SUM(oli.quantity * oli.unit_price_at_sale), 2)
        FROM FULFILLMENT_REQUEST fr
        JOIN STORE_PICKUP_DETAILS spd
          ON spd.fulfillment_id = fr.fulfillment_id
         AND spd.order_id = fr.order_id
        JOIN ORDER_LINE_ITEM oli ON oli.order_id = fr.order_id
        WHERE fr.fulfillment_type = 'PICKUP'
          AND fr.date_fulfilled IS NULL
    ) AS total_pending_pickup_sale_value;


-- -----------------------------------------------------------------------------
-- Operation 4 — Low stock alert (technical report part 2.1: joins, calculations,
-- nested logic). "Stockholm Store" = STORE.unique_name contains 'Stockholm'.
-- Minimum stock = 20% of opening shelf quantity recorded in STORE_INVENTORY_OPENING
-- (seeded when inventory rows were first created). Flag products where current
-- STORE_INVENTORY.quantity_on_hand is strictly below that threshold.
-- -----------------------------------------------------------------------------
SELECT st.store_id,
       st.unique_name AS store_name,
       p.product_id,
       p.name AS product_name,
       si.quantity_on_hand AS current_quantity,
       sio.opening_quantity_on_hand AS opening_quantity,
       CEIL(sio.opening_quantity_on_hand * 0.20) AS minimum_stock_level_20pct
FROM STORE st
JOIN STORE_INVENTORY si ON si.store_id = st.store_id
JOIN STORE_INVENTORY_OPENING sio
  ON sio.store_id = si.store_id
 AND sio.product_id = si.product_id
JOIN PRODUCT p ON p.product_id = si.product_id
WHERE st.unique_name ILIKE '%Stockholm%'
  AND si.quantity_on_hand < (sio.opening_quantity_on_hand * 0.20)
ORDER BY p.product_id;
