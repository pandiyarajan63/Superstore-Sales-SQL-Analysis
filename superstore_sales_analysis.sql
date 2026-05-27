USE portfolio_projects;

-- 1. Region Analysis (Sorted by Profit Margin to see best vs worst performers)
SELECT Region, 
       ROUND(SUM(Sales), 2) as Total_Sales, 
       ROUND(SUM(Profit), 2) as Total_Profit,
       ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) as Profit_Margin_Percent
FROM superstore_sales
GROUP BY Region
ORDER BY Profit_Margin_Percent DESC;

-- 2. Product Category Deep Dive (Top 3 items per category)
WITH RankedProducts AS (
    SELECT Category, 
           Product_Name, 
           ROUND(SUM(Sales), 2) as Total_Sales,
           ROW_NUMBER() OVER (PARTITION BY Category ORDER BY SUM(Sales) DESC) as Product_Rank
    FROM superstore_sales
    GROUP BY Category, Product_Name
)
SELECT Category, Product_Rank, Product_Name, Total_Sales
FROM RankedProducts
WHERE Product_Rank <= 3;

-- 3. Unprofitable Sub-Categories (The Revenue Trap)
SELECT Sub_Category, 
       ROUND(SUM(Sales), 2) as Total_Sales, 
       ROUND(SUM(Profit), 2) as Total_Profit
FROM superstore_sales
GROUP BY Sub_Category
HAVING Total_Profit < 0
ORDER BY Total_Profit ASC;

-- 4. Discount Impact Analysis by Region
SELECT 
    Region,
    ROUND(AVG(Discount) * 100, 2) AS avg_discount_pct,
    ROUND(AVG(Profit), 2) AS avg_profit_per_order,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND((SUM(Profit)/SUM(Sales))*100, 2) AS profit_margin_pct
FROM superstore_sales
GROUP BY Region
ORDER BY profit_margin_pct DESC;

-- 5. Potential Profit Recovery Simulation for Central Region
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND((SUM(Profit)/SUM(Sales))*100, 2) AS actual_margin_pct,
    ROUND(SUM(Sales) * 0.1486, 2) AS profit_at_west_margin,
    ROUND(SUM(Sales) * 0.1486 - SUM(Profit), 2) AS potential_profit_recovery
FROM superstore_sales
WHERE Region = 'Central'
GROUP BY Region;
