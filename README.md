# Retail Store Inventory & Stockout Analysis
 
Stores can hold too much of some products and run short of others at the same time. This project uses SQL and Power BI to show which items need reordering and where money is tied up in stock.
 
**Tools:** MySQL, Power BI
 
## Data
76,000 daily records from 5 stores and 20 products (1 Jan 2022 to 30 Jan 2024), downloaded from Kaggle. It appears to be synthetic practice data, so the findings show the method, not a real business.
 
## Method
1. Loaded the CSV into MySQL and checked for missing values, duplicates and impossible values.
2. Built a view using CTEs and window functions over the last 30 days: average daily sales, days of inventory, sell-through, stock-to-sales, turnover and lost units.
3. Built a two-page Power BI dashboard.
 
| Status | Days of inventory | Items |
|---|---|---|
| Urgent | Under 1 | 4 |
| Reorder soon | 1 to 3 | 48 |
| Healthy | Over 3, up to 7 | 37 |
| Excess | Over 7 | 11 |
 
These limits were chosen to suit this data, where stock covers only days, not weeks. An item is one product in one store.
 
## Key Insights (as of 30 Jan 2024)
- **52%** of items have 3 days of stock or less.
- **4 items are urgent**, all in store S002: P0018, P0011, P0016 and P0008.
- **Excess items hold 28% of inventory value** (568K of 2.03M).
- About **18% of demand went unmet** in the last 30 days (estimated as demand minus units sold).
- Average daily sales were about **36% lower on days marked as epidemic**.
 
## Recommendations
1. Reorder the 4 urgent items in S002 first, then plan the 48 "Reorder soon" items.
2. Pause or reduce orders for Excess items, starting with S003 P0018 and S002 P0014, the two with the most value.
3. Review excess stock for transfers between stores or discounts.
 
## Dashboard
### Overview
![Overview](images/overview.png)
 
### Alerts
![Alerts](images/alerts.png)
 
## Files
| Folder | Contents |
|---|---|
| `sql/` | Table setup, quality check and inventory view |
| `powerbi/` | Dashboard file (`.pbix`) |
| `images/` | Dashboard screenshots |
