# Database overview

**Canonical ER visual:** open [`ER_DIAGRAM.drawio`](ER_DIAGRAM.drawio) in [draw.io](https://app.diagrams.net/) — it reflects all **17** tables (Phase 1 + Phase 2). The Mermaid section below still shows the original **8**-table supply chain only; use the Draw.io file for sales, orders, and fulfillment.

**SQL sources:** [`schema.sql`](schema.sql), [`1_schema_expansion.sql`](1_schema_expansion.sql), [`2_expanded_seed_data.sql`](2_expanded_seed_data.sql), [`3_full_scope_queries.sql`](3_full_scope_queries.sql). Legacy Phase 1-only seed: [`seed.sql`](seed.sql).

The model represents a global manufacturing and retail company: production sites and employees are tied to manufacturing locations, while warehouses and stores sit in the retail network and track inventory of products. Phase 2 adds customers, orders, fulfillment, and store opening inventory for reporting.

## Entity-relationship diagram

```mermaid
erDiagram
    LOCATION {
        int location_id PK
        varchar unique_name UK
        varchar city
        varchar country
    }

    PRODUCTION_SITE {
        int site_id PK
        varchar name
        int location_id FK
    }

    EMPLOYEE {
        int employee_id PK
        varchar first_name
        varchar last_name
        int salary
        int site_id FK
    }

    WAREHOUSE {
        int warehouse_id PK
        varchar unique_name UK
        int location_id FK
    }

    PRODUCT {
        int product_id PK
        varchar name
        varchar category
        int standard_cost
    }

    WAREHOUSE_INVENTORY {
        int warehouse_id PK
        int product_id PK
        int quantity_on_hand
    }

    STORE {
        int store_id PK
        varchar unique_name UK
        int location_id FK
        int warehouse_id FK
    }

    STORE_INVENTORY {
        int store_id PK
        int product_id PK
        int quantity_on_hand
    }

    LOCATION ||--o{ PRODUCTION_SITE : "hosts"
    LOCATION ||--o{ WAREHOUSE : "hosts"
    LOCATION ||--o{ STORE : "street_address"
    PRODUCTION_SITE ||--o{ EMPLOYEE : "works_at"
    WAREHOUSE ||--|{ WAREHOUSE_INVENTORY : "stock_levels"
    PRODUCT ||--|{ WAREHOUSE_INVENTORY : "stock_levels"
    WAREHOUSE ||--o{ STORE : "primary_supply"
    STORE ||--|{ STORE_INVENTORY : "shelf_backroom"
    PRODUCT ||--|{ STORE_INVENTORY : "shelf_backroom"
```

## Relationship summary

| From | To | Cardinality | Meaning |
|------|-----|----------------|--------|
| LOCATION | PRODUCTION_SITE | 1 : N | Each site sits in one city/country row; a location can host multiple sites (schema allows it; seed uses one). |
| LOCATION | WAREHOUSE | 1 : N | Distribution centers are placed at a location. |
| LOCATION | STORE | 1 : N | Each store has one location for its physical address. |
| PRODUCTION_SITE | EMPLOYEE | 1 : N | Employees are assigned to one manufacturing site. |
| WAREHOUSE | WAREHOUSE_INVENTORY | 1 : N | Each warehouse holds many product lines. |
| PRODUCT | WAREHOUSE_INVENTORY | 1 : N | Each product can appear in many warehouses. |
| WAREHOUSE | STORE | 1 : N | Each store is supplied by one warehouse; a warehouse can serve many stores. |
| STORE | STORE_INVENTORY | 1 : N | Store-level stock per product. |
| PRODUCT | STORE_INVENTORY | 1 : N | Product appears in many stores. |

Junction tables `WAREHOUSE_INVENTORY` and `STORE_INVENTORY` implement **many-to-many** links between warehouse and product, and store and product, with `quantity_on_hand` on the link. Each junction row’s primary key is the pair `(warehouse_id, product_id)` or `(store_id, product_id)`; those columns are also foreign keys.

## High-level data flow

```mermaid
flowchart TB
    LOC[LOCATION]
    PS[PRODUCTION_SITE]
    EMP[EMPLOYEE]
    WH[WAREHOUSE]
    PR[PRODUCT]
    ST[STORE]
    WI[WAREHOUSE_INVENTORY]
    SI[STORE_INVENTORY]

    LOC --> PS
    PS --> EMP
    LOC --> WH
    LOC --> ST
    WH --> WI
    PR --> WI
    WH --> ST
    ST --> SI
    PR --> SI
```

`LOCATION` is referenced by production sites, warehouses, and stores. Each entity uses its own row in `LOCATION` for geography; your seed data can reuse or split locations as needed.

## Scripts

| File | Role |
|------|------|
| [`schema.sql`](schema.sql) | `CREATE TABLE` DDL (PostgreSQL `SERIAL`, foreign keys, composite PKs on junction tables). |
| [`seed.sql`](seed.sql) | `INSERT` sample rows and `setval` for sequences after explicit IDs. |

Run `schema.sql` first on an empty database, then `seed.sql`.
