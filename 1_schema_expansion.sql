-- =============================================================================
-- Phase 2: schema expansion (PostgreSQL). Run AFTER schema.sql.
-- Creates enums and 9 new tables only (does not recreate Phase 1 tables).
-- =============================================================================

CREATE TYPE order_status_enum AS ENUM ('Pending', 'Shipped', 'Complete');

CREATE TYPE fulfillment_type_enum AS ENUM ('HOME_DELIVERY', 'PICKUP');

-- -----------------------------------------------------------------------------
-- 1. CUSTOMER master
-- -----------------------------------------------------------------------------
CREATE TABLE CUSTOMER (
    customer_id SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50) NOT NULL UNIQUE,
    registration_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------------------------------
-- 2. CUSTOMER_TYPE (ISA): ONLINE_CUSTOMER
-- -----------------------------------------------------------------------------
CREATE TABLE ONLINE_CUSTOMER (
    customer_id INTEGER NOT NULL PRIMARY KEY REFERENCES CUSTOMER (customer_id) ON DELETE CASCADE,
    default_shipping_address TEXT NOT NULL
);

-- -----------------------------------------------------------------------------
-- 2. CUSTOMER_TYPE (ISA): PHYSICAL_CUSTOMER
-- -----------------------------------------------------------------------------
CREATE TABLE PHYSICAL_CUSTOMER (
    customer_id INTEGER NOT NULL PRIMARY KEY REFERENCES CUSTOMER (customer_id) ON DELETE CASCADE,
    preferred_store_id INTEGER NOT NULL REFERENCES STORE (store_id)
);

-- -----------------------------------------------------------------------------
-- 3. SALES_ORDER
-- -----------------------------------------------------------------------------
CREATE TABLE SALES_ORDER (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES CUSTOMER (customer_id),
    order_date TIMESTAMP NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    status order_status_enum NOT NULL
);

-- -----------------------------------------------------------------------------
-- 4. ORDER_LINE_ITEM (composite PK, locked unit price)
-- -----------------------------------------------------------------------------
CREATE TABLE ORDER_LINE_ITEM (
    order_id INTEGER NOT NULL REFERENCES SALES_ORDER (order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES PRODUCT (product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_sale NUMERIC(10, 2) NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

-- -----------------------------------------------------------------------------
-- 5. FULFILLMENT_REQUEST (composite PK links fulfillment to order)
-- -----------------------------------------------------------------------------
CREATE TABLE FULFILLMENT_REQUEST (
    fulfillment_id SERIAL NOT NULL,
    order_id INTEGER NOT NULL REFERENCES SALES_ORDER (order_id) ON DELETE CASCADE,
    fulfillment_type fulfillment_type_enum NOT NULL,
    date_requested DATE NOT NULL,
    date_fulfilled DATE,
    PRIMARY KEY (fulfillment_id, order_id),
    UNIQUE (order_id)
);

-- -----------------------------------------------------------------------------
-- 6a. HOME_DELIVERY_DETAILS (specialization, composite PK/FK)
-- -----------------------------------------------------------------------------
CREATE TABLE HOME_DELIVERY_DETAILS (
    fulfillment_id INTEGER NOT NULL,
    order_id INTEGER NOT NULL,
    delivery_address TEXT NOT NULL,
    carrier_name VARCHAR(255),
    tracking_number VARCHAR(255),
    PRIMARY KEY (fulfillment_id, order_id),
    FOREIGN KEY (fulfillment_id, order_id) REFERENCES FULFILLMENT_REQUEST (fulfillment_id, order_id) ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 6b. STORE_PICKUP_DETAILS (specialization, composite PK/FK)
-- -----------------------------------------------------------------------------
CREATE TABLE STORE_PICKUP_DETAILS (
    fulfillment_id INTEGER NOT NULL,
    order_id INTEGER NOT NULL,
    pickup_store_id INTEGER NOT NULL REFERENCES STORE (store_id),
    ready_for_pickup_date DATE,
    PRIMARY KEY (fulfillment_id, order_id),
    FOREIGN KEY (fulfillment_id, order_id) REFERENCES FULFILLMENT_REQUEST (fulfillment_id, order_id) ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 9. Opening shelf stock (supports low-stock vs. baseline reporting; Op 4)
--     Composite PK/FK to existing STORE_INVENTORY junction.
-- -----------------------------------------------------------------------------
CREATE TABLE STORE_INVENTORY_OPENING (
    store_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    opening_quantity_on_hand INTEGER NOT NULL CHECK (opening_quantity_on_hand > 0),
    PRIMARY KEY (store_id, product_id),
    FOREIGN KEY (store_id, product_id) REFERENCES STORE_INVENTORY (store_id, product_id) ON DELETE CASCADE
);
