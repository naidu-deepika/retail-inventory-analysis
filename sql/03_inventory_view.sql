USE retail_inventory;

CREATE OR REPLACE VIEW vw_inventory_alerts AS
WITH daily AS (
    SELECT date, store_id, product_id, category, price, inventory_level,
        AVG(units_sold)      OVER w AS avg_sales,
        SUM(units_sold)      OVER w AS sales_30d,
        AVG(inventory_level) OVER w AS avg_stock,
        SUM(GREATEST(demand - units_sold, 0)) OVER w AS lost_units_30d
    FROM inventory_sales
    WINDOW w AS (PARTITION BY store_id, product_id ORDER BY date
                 ROWS BETWEEN 29 PRECEDING AND CURRENT ROW)
),
latest AS (
    SELECT *,
        inventory_level / NULLIF(avg_sales, 0) AS doi,
        NTILE(3) OVER (ORDER BY avg_sales DESC) AS speed
    FROM daily
    WHERE date = (SELECT MAX(date) FROM inventory_sales)
)
SELECT store_id, product_id, category, inventory_level, sales_30d,
    ROUND(avg_sales, 2)                         AS avg_daily_sales,
    ROUND(doi, 1)                               AS days_of_inventory,
    ROUND(100 * sales_30d / NULLIF(sales_30d + inventory_level, 0), 2) AS sell_through_pct,
    ROUND(inventory_level / NULLIF(sales_30d, 0), 2) AS stock_to_sales,
    ROUND(sales_30d / NULLIF(avg_stock, 0), 2)  AS turnover_30d,
    ROUND(inventory_level * price, 2)           AS inventory_value,
    lost_units_30d,
    CASE
        WHEN doi IS NULL THEN 'No sales'
        WHEN doi < 1     THEN 'Urgent'
        WHEN doi <= 3    THEN 'Reorder soon'
        WHEN doi <= 7    THEN 'Healthy'
        ELSE 'Excess'
    END AS inventory_status,
    CASE WHEN doi <= 3 THEN 'Yes' ELSE 'No' END AS reorder_flag,
    CASE speed WHEN 1 THEN 'Fast' WHEN 2 THEN 'Medium' ELSE 'Slow' END AS movement
FROM latest;

-- Check: Urgent 4, Reorder soon 48, Healthy 37, Excess 11
SELECT inventory_status, COUNT(*) AS items
FROM vw_inventory_alerts
GROUP BY inventory_status;