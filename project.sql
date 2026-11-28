-- What are the top-selling products?
SELECT `Product Name`, SUM(`Export Value`) AS total_export_value
FROM nigeria_agricultural_exports
GROUP BY `Product Name`
ORDER BY "Export Value";


-- ●	Which company has the highest sales revenue
SELECT `Company`, SUM(`Export Value`) AS total_sales_revenue
FROM nigeria_agricultural_exports
GROUP BY `Company`
ORDER BY total_sales_revenue 
LIMIT 1;


-- ●	How do sales vary across different export countries? You should look at 
	-- Product sales, average revenue per country, Total units sold 

SELECT
    `Export Country`,
    `Product Name`,
    SUM(`Units Sold`) AS total_units_sold,
    SUM(`Export Value`) AS total_revenue,
    AVG(`Export Value`) AS average_revenue
FROM
    nigeria_agricultural_exports
GROUP BY
    `Export Country`,
    `Product Name`
ORDER BY
    `Export Country`, total_revenue DESC;
    
    -- Is there any correlation between the units sold and the profit generated?
    SELECT
    `Units Sold`,
    (`Units Sold` * `Profit per unit`) AS total_profit
FROM
    nigeria_agricultural_exports;



-- ●	How do sales vary over time (monthly, quarterly, annually)?
SELECT
    EXTRACT(YEAR FROM CAST(`Date` AS DATE)) AS year,
    EXTRACT(MONTH FROM CAST(`Date` AS DATE)) AS month,
    SUM(`Export Value`) AS total_sales
FROM
    nigeria_agricultural_exports
GROUP BY
    year, month
ORDER BY
    year, month;


SELECT
    EXTRACT(YEAR FROM CAST(`Date` AS DATE)) AS year,
    EXTRACT(QUARTER FROM CAST(`Date` AS DATE)) AS quarter,
    SUM(`Export Value`) AS total_sales
FROM
    nigeria_agricultural_exports
GROUP BY
    year, quarter
ORDER BY
    year, quarter;
    
    
    SELECT
    EXTRACT(YEAR FROM CAST("Date" AS DATE)) AS year,
    SUM("Export Value") AS total_sales
FROM
    nigeria_agricultural_exports
GROUP BY
    year
ORDER BY
    year;

SELECT
    EXTRACT(YEAR FROM CAST(`Date` AS DATE)) AS year,
    SUM(`Export Value`) AS total_sales
FROM
    nigeria_agricultural_exports
GROUP BY
    year
ORDER BY
    year;


-- Are there any seasonal trends in sales?
SELECT 
    EXTRACT(YEAR FROM Clean_Date) AS Year,
    EXTRACT(MONTH FROM Clean_Date) AS Month,
    SUM(Export_Value) AS Total_Export_Value
FROM nigeria_agricultural_exports
GROUP BY Year, Month
ORDER BY Year, Month;


-- change date to the right format
UPDATE nigeria_agricultural_exports
SET Clean_Date = STR_TO_DATE(Date, '%m/%d/%Y');

SELECT COUNT(*)
FROM nigeria_agricultural_exports
WHERE Export_Value IS NULL;


-- Which destination ports receive the highest volume of exports?
SELECT 
    `Destination Port`,
    SUM(`Units Sold`) AS Total_Units_Sold
FROM nigeria_agricultural_exports
GROUP BY `Destination Port`
ORDER BY Total_Units_Sold DESC;

-- Rank the destination port by the export value
SELECT 
    `Destination Port`,
    SUM(`Export Value`) AS Total_Export_Value,
    RANK() OVER (ORDER BY SUM(`Export Value`) DESC) AS Port_Rank
FROM nigeria_agricultural_exports
GROUP BY `Destination Port`
ORDER BY Port_Rank;


-- Show the top export product for each port.

WITH Port_Product_Exports AS (
    SELECT 
        `Destination Port`,
        `Product Name`,
        SUM(`Export Value`) AS Total_Export_Value,
        RANK() OVER (PARTITION BY `Destination Port` ORDER BY SUM(`Export Value`) DESC) AS Product_Rank
    FROM nigeria_agricultural_exports
    GROUP BY `Destination Port`, `Product Name`
)

SELECT 
    `Destination Port`,
    `Product Name`,
    Total_Export_Value
FROM Port_Product_Exports
WHERE Product_Rank = 1
ORDER BY `Destination Port`;


SELECT 
    `Product Name`,
    SUM(`Export Value`) AS Total_Export_Value,
    SUM(`Cost`) AS Total_Cost,
    ROUND(
        (SUM(`Export Value`) - SUM(`Cost`)) / SUM(`Export Value`) * 100, 
        2
    ) AS Profit_Margin_Percentage
FROM nigeria_agricultural_exports
GROUP BY `Product Name`
ORDER BY Profit_Margin_Percentage DESC;















