-- PostgreSQL seed data for schema.sql (run after CREATE TABLE on an empty database).
-- Explicit IDs keep FK references clear; sequences are synced at the end.

-- LOCATIONS: Sweden, Italy, USA
INSERT INTO LOCATION (location_id, unique_name, city, country) VALUES
    (1, 'IKEA_Almhult_Campus', 'Älmhult', 'Sweden'),
    (2, 'IKEA_Rome_Logistics', 'Rome', 'Italy'),
    (3, 'IKEA_Elizabeth_NJ_Hub', 'Elizabeth', 'USA');

-- One production site in Sweden
INSERT INTO PRODUCTION_SITE (site_id, name, location_id) VALUES
    (1, 'Älmhult Flat-Pack Manufacturing', 1);

-- Ten employees at the Swedish production site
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
    (10, 'Henrik', 'Gustafsson', 49500, 1);

-- Warehouses: Italy and USA locations
INSERT INTO WAREHOUSE (warehouse_id, unique_name, location_id) VALUES
    (1, 'Southern_Europe_DC', 2),
    (2, 'North_America_East_Coast_DC', 3);

-- Fifty unique products (IKEA-style categories and names)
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

-- Warehouse inventory: both warehouses carry all 50 products with varying quantities
INSERT INTO WAREHOUSE_INVENTORY (warehouse_id, product_id, quantity_on_hand)
SELECT 1 AS warehouse_id, p.product_id,
       (50 + (p.product_id * 7) % 120 + (p.product_id % 5) * 3) AS quantity_on_hand
FROM PRODUCT p;

INSERT INTO WAREHOUSE_INVENTORY (warehouse_id, product_id, quantity_on_hand)
SELECT 2 AS warehouse_id, p.product_id,
       (80 + (p.product_id * 11) % 200 + (p.product_id % 7) * 2) AS quantity_on_hand
FROM PRODUCT p;

-- Three stores: Italy supplied by warehouse 1; two USA stores supplied by warehouse 2
INSERT INTO STORE (store_id, unique_name, location_id, warehouse_id) VALUES
    (1, 'IKEA_Rome_Anagnina', 2, 1),
    (2, 'IKEA_Brooklyn_RedHook', 3, 2),
    (3, 'IKEA_Paramus_NJ', 3, 2);

-- Store inventory: each store carries all 50 products with varying floor quantities
INSERT INTO STORE_INVENTORY (store_id, product_id, quantity_on_hand)
SELECT 1 AS store_id, p.product_id,
       (5 + (p.product_id * 3) % 25 + (p.product_id % 4)) AS quantity_on_hand
FROM PRODUCT p;

INSERT INTO STORE_INVENTORY (store_id, product_id, quantity_on_hand)
SELECT 2 AS store_id, p.product_id,
       (8 + (p.product_id * 5) % 30 + (p.product_id % 6)) AS quantity_on_hand
FROM PRODUCT p;

INSERT INTO STORE_INVENTORY (store_id, product_id, quantity_on_hand)
SELECT 3 AS store_id, p.product_id,
       (3 + (p.product_id * 13) % 22 + (p.product_id % 5) * 2) AS quantity_on_hand
FROM PRODUCT p;

-- Keep SERIAL sequences aligned after explicit PK inserts
SELECT setval(pg_get_serial_sequence('location', 'location_id'), (SELECT MAX(location_id) FROM LOCATION));
SELECT setval(pg_get_serial_sequence('production_site', 'site_id'), (SELECT MAX(site_id) FROM PRODUCTION_SITE));
SELECT setval(pg_get_serial_sequence('employee', 'employee_id'), (SELECT MAX(employee_id) FROM EMPLOYEE));
SELECT setval(pg_get_serial_sequence('warehouse', 'warehouse_id'), (SELECT MAX(warehouse_id) FROM WAREHOUSE));
SELECT setval(pg_get_serial_sequence('product', 'product_id'), (SELECT MAX(product_id) FROM PRODUCT));
SELECT setval(pg_get_serial_sequence('store', 'store_id'), (SELECT MAX(store_id) FROM STORE));
