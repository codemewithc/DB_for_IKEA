-- =============================================================================
-- Phase 2: expanded seed data (PostgreSQL).
-- Run AFTER schema.sql AND 1_schema_expansion.sql on a database you may reset.
-- Repopulates all 17 tables (8 Phase 1 + 9 expansion).
-- =============================================================================

BEGIN;

TRUNCATE TABLE
    ORDER_LINE_ITEM,
    HOME_DELIVERY_DETAILS,
    STORE_PICKUP_DETAILS,
    FULFILLMENT_REQUEST,
    SALES_ORDER,
    ONLINE_CUSTOMER,
    PHYSICAL_CUSTOMER,
    CUSTOMER,
    STORE_INVENTORY_OPENING,
    STORE_INVENTORY,
    WAREHOUSE_INVENTORY,
    EMPLOYEE,
    STORE,
    PRODUCT,
    WAREHOUSE,
    PRODUCTION_SITE,
    LOCATION
RESTART IDENTITY CASCADE;

-- ---------------------------------------------------------------------------
-- Supply chain: locations (3)
-- ---------------------------------------------------------------------------
INSERT INTO LOCATION (location_id, unique_name, city, country) VALUES
    (1, 'IKEA_Almhult_Campus', 'Älmhult', 'Sweden'),
    (2, 'IKEA_Rome_Logistics', 'Rome', 'Italy'),
    (3, 'IKEA_Elizabeth_NJ_Hub', 'Elizabeth', 'USA');

-- Two production sites (Sweden + USA)
INSERT INTO PRODUCTION_SITE (site_id, name, location_id) VALUES
    (1, 'Älmhult Flat-Pack Manufacturing', 1),
    (2, 'Elizabeth Panel Assembly', 3);

-- Twenty employees (10 per site)
INSERT INTO EMPLOYEE (employee_id, first_name, last_name, salary, site_id) VALUES
    (1, 'Elin', 'Bergström', 52000, 1),
    (2, 'Johan', 'Lindqvist', 48500, 1),
    (3, 'Sara', 'Nyström', 61200, 1),
    (4, 'Anders', 'Holm', 47800, 1),
    (5, 'Malin', 'Ekberg', 55300, 1),
    (6, 'Oscar', 'Forsberg', 50100, 1),
    (7, 'Anna', 'Svensson', 58900, 1),
    (8, 'Niklas', 'Sandberg', 46700, 1),
    (9, 'Karin', 'Holmberg', 63400, 1),
    (10, 'Henrik', 'Gustafsson', 49500, 1),
    (11, 'Marcus', 'Olsen', 54800, 2),
    (12, 'Priya', 'Shah', 57100, 2),
    (13, 'Diego', 'Martinez', 49900, 2),
    (14, 'Yuki', 'Tanaka', 52300, 2),
    (15, 'Amelia', 'Brooks', 60200, 2),
    (16, 'Noah', 'Williams', 48800, 2),
    (17, 'Hannah', 'Lee', 55600, 2),
    (18, 'Omar', 'Haddad', 51200, 2),
    (19, 'Chloe', 'Nguyen', 53900, 2),
    (20, 'Ethan', 'Murphy', 56400, 2);

INSERT INTO WAREHOUSE (warehouse_id, unique_name, location_id) VALUES
    (1, 'Southern_Europe_DC', 2),
    (2, 'North_America_East_Coast_DC', 3);

-- Products 1–50 (catalog sample)
INSERT INTO PRODUCT (product_id, name, category, standard_cost) VALUES
    (1, 'BILLY Bookcase 80x28x202', 'Storage', 45),
    (2, 'MALM Bed frame Queen', 'Bedroom', 189),
    (3, 'POÄNG Armchair birch', 'Living room', 79),
    (4, 'KALLAX Shelf unit 4x4', 'Storage', 99),
    (5, 'LACK Side table white', 'Living room', 12),
    (6, 'HEMNES Chest 8-drawer', 'Bedroom', 249),
    (7, 'EKTORP 3-seat sofa', 'Living room', 399),
    (8, 'MICKE Desk white', 'Office', 89),
    (9, 'FRIHETEN Corner sofa-bed', 'Living room', 799),
    (10, 'BESTÅ TV bench white', 'Living room', 129),
    (11, 'NORDEN Extendable table', 'Dining', 279),
    (12, 'INGOLF Chair white', 'Dining', 49),
    (13, 'RIGGA Clothes rack', 'Storage', 19),
    (14, 'SKÅDIS Pegboard combo', 'Office', 35),
    (15, 'IVAR Shelving unit pine', 'Storage', 65),
    (16, 'SÖDERHAMN Section sofa', 'Living room', 649),
    (17, 'BRIMNES Wardrobe 2-door', 'Bedroom', 179),
    (18, 'TROFAST Storage combo white', 'Kids', 59),
    (19, 'DUKTIG Play kitchen', 'Kids', 89),
    (20, 'BEKVÄM Kitchen cart birch', 'Kitchen', 69),
    (21, 'VARIERA Shelf insert bamboo', 'Kitchen', 8),
    (22, 'OUMBÄRLIG Frying pan 28cm', 'Kitchen', 24),
    (23, '365+ Glass 45cl', 'Kitchen', 3),
    (24, 'FÖLJSAM Oven dish glass', 'Kitchen', 12),
    (25, 'SINNLIG Scented candle vanilla', 'Decor', 4),
    (26, 'SANELA Cushion cover velvet blue', 'Textiles', 9),
    (27, 'GURLI Throw 120x180', 'Textiles', 14),
    (28, 'DVALA Fitted sheet Queen', 'Textiles', 19),
    (29, 'RINNEN Shower curtain white', 'Bathroom', 7),
    (30, 'GODMORGON Wash-stand 2-drawer', 'Bathroom', 199),
    (31, 'BROGRUND Towel rail stainless', 'Bathroom', 15),
    (32, 'SOLKLINT Pendant lamp brass', 'Lighting', 39),
    (33, 'BARLAST Floor lamp black', 'Lighting', 29),
    (34, 'TRÅDFRI LED bulb E27 dimmable', 'Lighting', 12),
    (35, 'FEJKA Artificial plant potted', 'Decor', 6),
    (36, 'LISABO Coffee table ash', 'Living room', 119),
    (37, 'STRANDMON Wing chair Nordvalla', 'Living room', 349),
    (38, 'PAX Wardrobe frame white', 'Bedroom', 159),
    (39, 'KOMPLEMENT Drawer white 50x58', 'Bedroom', 35),
    (40, 'ALEX Drawer unit white', 'Office', 109),
    (41, 'MARKUS Office chair Vissle gray', 'Office', 229),
    (42, 'FLINTAN Office chair black', 'Office', 99),
    (43, 'DAGOTTO Footrest black', 'Office', 12),
    (44, 'MOPSIG Rug low pile 133x195', 'Textiles', 79),
    (45, 'LOHALS Rug flatwoven 80x150', 'Textiles', 29),
    (46, 'KORKEN Bottle with stopper clear', 'Kitchen', 4),
    (47, 'ISTAD Resealable bag assorted', 'Kitchen', 3),
    (48, 'PRUTA Food container set 17pcs', 'Kitchen', 5),
    (49, 'SMYCKA Artificial flower peony', 'Decor', 5),
    (50, 'SKURAR Plant pot indoor/outdoor', 'Decor', 8);

INSERT INTO PRODUCT (product_id, name, category, standard_cost)
SELECT i,
       'ART-' || LPAD(i::TEXT, 3, '0') || ' Modular Article',
       (ARRAY['Storage', 'Bedroom', 'Kitchen', 'Office', 'Textiles', 'Decor'])[1 + (i % 6)],
       5 + ((i * 17) % 450)
FROM generate_series(51, 150) AS g(i);

INSERT INTO WAREHOUSE_INVENTORY (warehouse_id, product_id, quantity_on_hand)
SELECT 1, p.product_id,
       (50 + (p.product_id * 7) % 220 + (p.product_id % 5) * 3)
FROM PRODUCT p;

INSERT INTO WAREHOUSE_INVENTORY (warehouse_id, product_id, quantity_on_hand)
SELECT 2, p.product_id,
       (80 + (p.product_id * 11) % 300 + (p.product_id % 7) * 2)
FROM PRODUCT p;

-- Four retail stores (includes Stockholm for low-stock demo)
INSERT INTO STORE (store_id, unique_name, location_id, warehouse_id) VALUES
    (1, 'IKEA_Rome_Anagnina', 2, 1),
    (2, 'IKEA_Brooklyn_RedHook', 3, 2),
    (3, 'IKEA_Paramus_NJ', 3, 2),
    (4, 'IKEA_Stockholm_Kungens_Curve', 1, 1);

INSERT INTO STORE_INVENTORY (store_id, product_id, quantity_on_hand)
SELECT s.store_id, p.product_id,
       (10 + (s.store_id * 3) + (p.product_id * 5) % 45 + (p.product_id % 4))
FROM STORE s
CROSS JOIN PRODUCT p;

-- Opening quantities: baseline for each store-product row
INSERT INTO STORE_INVENTORY_OPENING (store_id, product_id, opening_quantity_on_hand)
SELECT si.store_id, si.product_id,
       GREATEST(20, si.quantity_on_hand + 30 + ((si.store_id + si.product_id) % 60))
FROM STORE_INVENTORY si;

-- Force some low-shelf rows at Stockholm for Operation 4 testing
UPDATE STORE_INVENTORY si
SET quantity_on_hand = GREATEST(1, FLOOR(sio.opening_quantity_on_hand * 0.15) - 1)
FROM STORE_INVENTORY_OPENING sio,
    STORE st
WHERE si.store_id = sio.store_id
  AND si.product_id = sio.product_id
  AND st.store_id = si.store_id
  AND st.unique_name ILIKE '%Stockholm%'
  AND si.product_id % 11 IN (0, 1, 2);

-- ---------------------------------------------------------------------------
-- Customers (30) + ISA subtypes
-- ---------------------------------------------------------------------------
INSERT INTO CUSTOMER (customer_id, email, phone, registration_date) VALUES
    (1, 'luca.rossi@example.com', '+393331112201', '2025-06-10 10:00:00'),
    (2, 'giulia.verdi@example.com', '+393331112202', '2025-06-11 11:15:00'),
    (3, 'marco.bianchi@example.com', '+393331112203', '2025-07-02 09:30:00'),
    (4, 'elena.ferrari@example.com', '+393331112204', '2025-07-18 14:45:00'),
    (5, 'andrea.romano@example.com', '+393331112205', '2025-08-01 16:00:00'),
    (6, 'noah.klein@example.com', '+467011112206', '2025-08-05 08:20:00'),
    (7, 'freja.holm@example.com', '+467011112207', '2025-08-09 12:00:00'),
    (8, 'erik.lund@example.com', '+467011112208', '2025-08-22 13:10:00'),
    (9, 'linn.soder@example.com', '+467011112209', '2025-09-01 15:55:00'),
    (10, 'mia.berg@example.com', '+467011112210', '2025-09-12 17:30:00'),
    (11, 'james.carter@example.com', '+12125551211', '2025-09-20 10:05:00'),
    (12, 'sofia.martinez@example.com', '+12125551212', '2025-09-25 11:40:00'),
    (13, 'olivia.nguyen@example.com', '+12125551213', '2025-10-02 09:50:00'),
    (14, 'liam.patel@example.com', '+12125551214', '2025-10-11 18:25:00'),
    (15, 'ava.dubois@example.com', '+331442255215', '2025-10-19 08:15:00'),
    (16, 'marco.trentini@example.com', '+393441112216', '2025-05-01 12:00:00'),
    (17, 'helena.svensson@example.com', '+467022212217', '2025-05-03 13:20:00'),
    (18, 'daniel.brooks@example.com', '+12125551218', '2025-05-07 14:35:00'),
    (19, 'isabella.ricci@example.com', '+393551112219', '2025-05-09 15:50:00'),
    (20, 'viktor.nilsen@example.com', '+467033312220', '2025-05-11 16:05:00'),
    (21, 'emma.wilson@example.com', '+12125551221', '2025-05-15 10:10:00'),
    (22, 'lorenzo.greco@example.com', '+393661112222', '2025-05-19 11:25:00'),
    (23, 'nina.petrov@example.com', '+467044412223', '2025-05-22 12:40:00'),
    (24, 'ryan.cooper@example.com', '+12125551224', '2025-05-28 13:55:00'),
    (25, 'clara.fontana@example.com', '+393771112225', '2025-06-02 14:10:00'),
    (26, 'gustav.eklund@example.com', '+467055512226', '2025-06-06 15:25:00'),
    (27, 'zoe.mitchell@example.com', '+12125551227', '2025-06-14 16:40:00'),
    (28, 'pietro.costa@example.com', '+393881112228', '2025-06-21 17:55:00'),
    (29, 'sara.lind@example.com', '+467066612229', '2025-06-29 18:10:00'),
    (30, 'benjamin.ross@example.com', '+12125551230', '2025-07-04 19:20:00');

INSERT INTO ONLINE_CUSTOMER (customer_id, default_shipping_address) VALUES
    (1, 'Via Nazionale 12, 00184 Roma, Italy'),
    (2, 'Via Appia Nuova 200, 00183 Roma, Italy'),
    (3, 'Corso Italia 45, 20122 Milano, Italy'),
    (4, 'Piazza Navona 3, 00186 Roma, Italy'),
    (5, 'Via Veneto 88, 00187 Roma, Italy'),
    (6, 'Drottninggatan 50, 111 21 Stockholm, Sweden'),
    (7, 'Kungsgatan 12, 411 19 Göteborg, Sweden'),
    (8, 'Storgatan 5, 903 25 Umeå, Sweden'),
    (9, 'Birger Jarlsgatan 20, 114 34 Stockholm, Sweden'),
    (10, 'Sveavägen 100, 113 50 Stockholm, Sweden'),
    (11, '45 Main St, Brooklyn, NY 11201, USA'),
    (12, '900 Market St, Philadelphia, PA 19107, USA'),
    (13, '200 Hudson St, New York, NY 10013, USA'),
    (14, '77 Atlantic Ave, Boston, MA 02110, USA'),
    (15, '10 Rue de Rivoli, 75004 Paris, France');

INSERT INTO PHYSICAL_CUSTOMER (customer_id, preferred_store_id) VALUES
    (16, 1), (17, 4), (18, 2), (19, 1), (20, 3),
    (21, 2), (22, 1), (23, 4), (24, 3), (25, 1),
    (26, 4), (27, 2), (28, 1), (29, 3), (30, 4);

-- ---------------------------------------------------------------------------
-- 150 sales orders + line items + totals
-- ---------------------------------------------------------------------------
INSERT INTO SALES_ORDER (order_id, customer_id, order_date, total_amount, status)
SELECT i,
       1 + ((i - 1) % 30),
       TIMESTAMP '2026-01-01 10:00:00'
           + ((i % 90) * INTERVAL '1 day')
           + ((i % 12) * INTERVAL '1 hour'),
       0.00,
       CASE
           WHEN i % 3 = 1 THEN 'Pending'::order_status_enum
           WHEN i % 3 = 2 THEN 'Shipped'::order_status_enum
           ELSE 'Complete'::order_status_enum
       END
FROM generate_series(1, 150) AS g(i);

INSERT INTO ORDER_LINE_ITEM (order_id, product_id, quantity, unit_price_at_sale)
SELECT o.order_id,
       1 + ((o.order_id + (o.order_id / 7)) % 150),
       1 + (o.order_id % 5) + (o.order_id % 3),
       ROUND((p.standard_cost * (1.12 + ((o.order_id % 10) * 0.01)))::numeric, 2)
FROM SALES_ORDER o
JOIN PRODUCT p ON p.product_id = 1 + ((o.order_id + (o.order_id / 7)) % 150);

-- Optional second line for ~half of orders (distinct product)
INSERT INTO ORDER_LINE_ITEM (order_id, product_id, quantity, unit_price_at_sale)
SELECT o.order_id,
       1 + ((o.order_id * 3) % 150),
       1 + (o.order_id % 2),
       ROUND((p.standard_cost * 1.18)::numeric, 2)
FROM SALES_ORDER o
JOIN PRODUCT p ON p.product_id = 1 + ((o.order_id * 3) % 150)
WHERE o.order_id % 2 = 0
  AND (1 + ((o.order_id * 3) % 150)) <> (1 + ((o.order_id + (o.order_id / 7)) % 150));

UPDATE SALES_ORDER so
SET total_amount = agg.line_total
FROM (
    SELECT order_id,
           ROUND(SUM(quantity * unit_price_at_sale), 2) AS line_total
    FROM ORDER_LINE_ITEM
    GROUP BY order_id
) agg
WHERE so.order_id = agg.order_id;

-- ---------------------------------------------------------------------------
-- 150 fulfillments + specialization rows
-- ---------------------------------------------------------------------------
INSERT INTO FULFILLMENT_REQUEST (fulfillment_id, order_id, fulfillment_type, date_requested, date_fulfilled)
SELECT o.order_id,
       o.order_id,
       CASE
           WHEN pc.customer_id IS NOT NULL THEN
               CASE
                   WHEN o.order_id % 3 = 0 THEN 'HOME_DELIVERY'::fulfillment_type_enum
                   ELSE 'PICKUP'::fulfillment_type_enum
               END
           ELSE
               'HOME_DELIVERY'::fulfillment_type_enum
       END,
       (o.order_date AT TIME ZONE 'UTC')::date,
       CASE
           WHEN o.status = 'Complete' THEN ((o.order_date AT TIME ZONE 'UTC')::date + 7)
           WHEN o.status = 'Shipped' THEN ((o.order_date AT TIME ZONE 'UTC')::date + 3)
           ELSE NULL
       END
FROM SALES_ORDER o
LEFT JOIN PHYSICAL_CUSTOMER pc ON pc.customer_id = o.customer_id;

INSERT INTO HOME_DELIVERY_DETAILS (fulfillment_id, order_id, delivery_address, carrier_name, tracking_number)
SELECT fr.fulfillment_id,
       fr.order_id,
       COALESCE(oc.default_shipping_address, 'Unknown address'),
       CASE
           WHEN oc.default_shipping_address ILIKE '%Italy%'
                AND so.status = 'Pending'
                AND so.order_id % 4 = 0
               THEN NULL
           ELSE (ARRAY['PostNord', 'DHL', 'UPS', 'FedEx'])[1 + (so.order_id % 4)]
       END,
       CASE
           WHEN oc.default_shipping_address ILIKE '%Italy%'
                AND so.status = 'Pending'
                AND so.order_id % 4 = 0
               THEN NULL
           ELSE 'TRK-' || so.order_id::TEXT || '-' || fr.fulfillment_id::TEXT
       END
FROM FULFILLMENT_REQUEST fr
JOIN SALES_ORDER so ON so.order_id = fr.order_id
JOIN ONLINE_CUSTOMER oc ON oc.customer_id = so.customer_id
WHERE fr.fulfillment_type = 'HOME_DELIVERY';

INSERT INTO HOME_DELIVERY_DETAILS (fulfillment_id, order_id, delivery_address, carrier_name, tracking_number)
SELECT fr.fulfillment_id,
       fr.order_id,
       'Care-of warehouse release, customer pickup converted',
       'PostNord',
       'TRK-PC-' || fr.order_id::TEXT
FROM FULFILLMENT_REQUEST fr
JOIN SALES_ORDER so ON so.order_id = fr.order_id
JOIN PHYSICAL_CUSTOMER pc ON pc.customer_id = so.customer_id
WHERE fr.fulfillment_type = 'HOME_DELIVERY';

INSERT INTO STORE_PICKUP_DETAILS (fulfillment_id, order_id, pickup_store_id, ready_for_pickup_date)
SELECT fr.fulfillment_id,
       fr.order_id,
       COALESCE(pc.preferred_store_id, 1 + (fr.order_id % 4)),
       CASE
           WHEN fr.date_fulfilled IS NULL THEN NULL
           ELSE fr.date_requested + 2
       END
FROM FULFILLMENT_REQUEST fr
JOIN SALES_ORDER so ON so.order_id = fr.order_id
LEFT JOIN PHYSICAL_CUSTOMER pc ON pc.customer_id = so.customer_id
WHERE fr.fulfillment_type = 'PICKUP';

-- Sync SERIAL sequences
SELECT setval(pg_get_serial_sequence('location', 'location_id'), (SELECT MAX(location_id) FROM LOCATION));
SELECT setval(pg_get_serial_sequence('production_site', 'site_id'), (SELECT MAX(site_id) FROM PRODUCTION_SITE));
SELECT setval(pg_get_serial_sequence('employee', 'employee_id'), (SELECT MAX(employee_id) FROM EMPLOYEE));
SELECT setval(pg_get_serial_sequence('warehouse', 'warehouse_id'), (SELECT MAX(warehouse_id) FROM WAREHOUSE));
SELECT setval(pg_get_serial_sequence('product', 'product_id'), (SELECT MAX(product_id) FROM PRODUCT));
SELECT setval(pg_get_serial_sequence('store', 'store_id'), (SELECT MAX(store_id) FROM STORE));
SELECT setval(pg_get_serial_sequence('customer', 'customer_id'), (SELECT MAX(customer_id) FROM CUSTOMER));
SELECT setval(pg_get_serial_sequence('sales_order', 'order_id'), (SELECT MAX(order_id) FROM SALES_ORDER));
SELECT setval(pg_get_serial_sequence('fulfillment_request', 'fulfillment_id'), (SELECT MAX(fulfillment_id) FROM FULFILLMENT_REQUEST));

COMMIT;
