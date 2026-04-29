-- PostgreSQL DDL: normalized manufacturing & retail schema
-- Run statements in order (dependencies respected).

CREATE TABLE LOCATION (
    location_id SERIAL PRIMARY KEY,
    unique_name VARCHAR(255) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL
);

CREATE TABLE PRODUCTION_SITE (
    site_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_id INTEGER NOT NULL REFERENCES LOCATION (location_id)
);

CREATE TABLE EMPLOYEE (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    salary INTEGER NOT NULL,
    site_id INTEGER NOT NULL REFERENCES PRODUCTION_SITE (site_id)
);

CREATE TABLE WAREHOUSE (
    warehouse_id SERIAL PRIMARY KEY,
    unique_name VARCHAR(255) NOT NULL UNIQUE,
    location_id INTEGER NOT NULL REFERENCES LOCATION (location_id)
);

CREATE TABLE PRODUCT (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    standard_cost INTEGER NOT NULL
);

CREATE TABLE WAREHOUSE_INVENTORY (
    warehouse_id INTEGER NOT NULL REFERENCES WAREHOUSE (warehouse_id),
    product_id INTEGER NOT NULL REFERENCES PRODUCT (product_id),
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (warehouse_id, product_id)
);

CREATE TABLE STORE (
    store_id SERIAL PRIMARY KEY,
    unique_name VARCHAR(255) NOT NULL UNIQUE,
    location_id INTEGER NOT NULL REFERENCES LOCATION (location_id),
    warehouse_id INTEGER NOT NULL REFERENCES WAREHOUSE (warehouse_id)
);

CREATE TABLE STORE_INVENTORY (
    store_id INTEGER NOT NULL REFERENCES STORE (store_id),
    product_id INTEGER NOT NULL REFERENCES PRODUCT (product_id),
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (store_id, product_id)
);
