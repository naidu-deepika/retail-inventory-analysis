USE retail_inventory;

SELECT
    COUNT(*)                          AS total_rows,
    SUM(inventory_level IS NULL
        OR units_sold IS NULL
        OR demand IS NULL)            AS missing,
    COUNT(*) - COUNT(DISTINCT date, store_id, product_id) AS duplicates,
    SUM(inventory_level < 0)          AS negative_stock,
    SUM(price <= 0)                   AS bad_price,
    SUM(units_sold > inventory_level) AS oversold,
    SUM(units_sold = 0)               AS zero_sale_days,
    COUNT(DISTINCT store_id, product_id) AS store_products
FROM inventory_sales;