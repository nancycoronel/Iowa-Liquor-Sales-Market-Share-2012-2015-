--Key metrics
SELECT  CAST(SUM(Sale_Dollars)/SUM(Volume_Sold_Liters) as decimal (10,2)) AS price_per_liter,
        COUNT(DISTINCT Category_Name) AS category,
        COUNT(DISTINCT Vendor_Name) AS vendors,
        CAST(SUM(Volume_Sold_Liters) AS decimal(18,2)) AS total_liters,
        SUM(bottles_sold) AS total_bottles,
        COUNT(DISTINCT County) AS counties,
        MIN(YEAR(DATE))AS earliest_year,
        MAX(YEAR(DATE)) AS latest_year
FROM dbo.[Liquor Iowa Sales]

--Vendor by share 2012 vs 2015 that lost most sales share
--Look at worst vendors with largest drop in sales change
WITH raw_vendor_sums AS (
SELECT  Vendor_Name,
        SUM(CASE WHEN YEAR(date) = 2012 THEN sale_dollars END) AS sales_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN sale_dollars END) AS sales_2015,
        SUM(CASE WHEN YEAR(date) = 2012 THEN volume_sold_liters END) AS liters_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN volume_sold_liters END) AS liters_2015
FROM  dbo.[Liquor Iowa Sales]
WHERE  YEAR([date]) IN (2012, 2015)
GROUP BY  Vendor_Name
),
vendor_sales_liters AS (
SELECT  Vendor_Name,
        sales_2012,
        sales_2015,
        liters_2012,
        liters_2015,
        (sales_2012 / NULLIF(liters_2012, 0)) AS price_per_liters_2012,
        (sales_2015 / NULLIF(liters_2015, 0)) AS price_per_liters_2015
FROM  raw_vendor_sums
),
totals AS (
SELECT  SUM(CASE WHEN YEAR(date) = 2012 THEN sale_dollars END) AS total_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN sale_dollars END) AS total_2015,
        SUM(CASE WHEN YEAR(date) = 2012 THEN volume_sold_liters END) AS volume_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN volume_sold_liters END) AS volume_2015
FROM  dbo.[Liquor Iowa Sales]
)
SELECT  TOP 3 
        v.Vendor_Name,
        ROUND(v.sales_2012/1000, 2) AS sales_2012_thousands,
        ROUND(v.sales_2015/1000, 2) AS sales_2015_thousands,
        ROUND(CAST(100.0 * v.sales_2012 AS DECIMAL(18,6)) / t.total_2012, 2) AS market_share2012,
        ROUND(CAST(100.0 * v.sales_2015 AS DECIMAL(18,6)) / t.total_2015, 2) AS market_share2015,
        ROUND(100.0 * (CAST(v.sales_2015 AS DECIMAL(18,6)) / NULLIF(t.total_2015, 0) - CAST(v.sales_2012 AS DECIMAL(18,6)) / NULLIF(t.total_2012, 0)), 2) AS sales_share_change_pts,
        ROUND(100.0 * (CAST(v.liters_2015 AS DECIMAL(18,6)) / NULLIF(t.volume_2015, 0) - CAST(v.liters_2012 AS DECIMAL(18,6)) / NULLIF(t.volume_2012, 0)), 2) AS liters_share_change_pts,
        ROUND(v.price_per_liters_2015 - v.price_per_liters_2012, 2) AS price_change_per_liter,
        v.price_per_liters_2015 AS current2015_price_liter
FROM  vendor_sales_liters v
CROSS JOIN	totals t
WHERE   v.sales_2012 IS NOT NULL
        AND v.sales_2015 IS NOT NULL
ORDER BY  sales_share_change_pts ASC;
-- wilson daniels ltd had the largest drop in sales share of -1.24 pts and a drop in volume of -0.42% despite having nearly $6 drop in price per liter
-- MHW Ltd (-1.1 pts) and Luxco St Louis (-1.07 pts) both had an increase per liter price yet both saw drop in sales and volume share
-- This shows that the worst sale share vendor is having a hard time keeping up despite selling products at a cheaper level.
-- makes me question what was the original price -- the current price is $27 for Wilson Daniels.. ouch. --These poor performing sales share vendors typically saw a higher price per liter of $27


--Vendor who gained most sales share (2012 - 2015)
WITH raw_vendor_sums AS (
SELECT  Vendor_Name,
        SUM(CASE WHEN YEAR(date) = 2012 THEN sale_dollars END) AS sales_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN sale_dollars END) AS sales_2015,
        SUM(CASE WHEN YEAR(date) = 2012 THEN volume_sold_liters END) AS liters_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN volume_sold_liters END) AS liters_2015
FROM  dbo.[Liquor Iowa Sales]
WHERE  YEAR([date]) IN (2012, 2015)
GROUP BY  Vendor_Name
),
vendor_sales_liters AS (
SELECT    Vendor_Name,
          sales_2012,
          sales_2015,
          liters_2012,
          liters_2015,
          (sales_2012 / NULLIF(liters_2012, 0)) AS price_per_liters_2012,
          (sales_2015 / NULLIF(liters_2015, 0)) AS price_per_liters_2015
FROM  raw_vendor_sums
),
totals AS (
SELECT  SUM(CASE WHEN YEAR(date) = 2012 THEN sale_dollars END) AS total_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN sale_dollars END) AS total_2015,
        SUM(CASE WHEN YEAR(date) = 2012 THEN volume_sold_liters END) AS volume_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN volume_sold_liters END) AS volume_2015
FROM  dbo.[Liquor Iowa Sales]
)
SELECT  TOP 3 
        v.Vendor_Name,
        ROUND(v.sales_2012/1000, 2) AS sales_2012_thousands,
        ROUND(v.sales_2015/1000, 2) AS sales_2015_thousands,
        ROUND(CAST(100.0 * v.sales_2012 AS DECIMAL(18,6)) / t.total_2012, 2) AS market_share2012,
        ROUND(CAST(100.0 * v.sales_2015 AS DECIMAL(18,6)) / t.total_2015, 2) AS market_share2015,
        ROUND(100.0 * (CAST(v.sales_2015 AS DECIMAL(18,6)) / NULLIF(t.total_2015, 0) - CAST(v.sales_2012 AS DECIMAL(18,6)) / NULLIF(t.total_2012, 0)), 2) AS sales_share_change_pts,
        ROUND(100.0 * (CAST(v.liters_2015 AS DECIMAL(18,6)) / NULLIF(t.volume_2015, 0) - CAST(v.liters_2012 AS DECIMAL(18,6)) / NULLIF(t.volume_2012, 0)), 2) AS liters_share_change_pts,
        ROUND(v.price_per_liters_2015 - v.price_per_liters_2012, 2) AS price_change_per_liter,
        v.price_per_liters_2015 AS current2015_price_liter
FROM  vendor_sales_liters v
CROSS JOIN  totals t
WHERE   v.sales_2012 IS NOT NULL
        AND v.sales_2015 IS NOT NULL
ORDER BY  sales_share_change_pts DESC;
--Sazerac Co Inc has the largest increase in sales share of 2.18 pts and volume of 2.2% with a $1.13 increase price per liter
--Fifith Generation Inc had a decrease in price per liter of $0.55 with an increase in sales share (1.24 pts) and volume share (1.01%) meaning this vendor took a slight price cut to boost volume and market share.
--These top performing sales share vendors typically have a lower price per liter range of (10-18)


-- Dive into the vendor that had highest sales drop to understand why 
WITH raw_vendor_sums AS (
SELECT  vendor_name,
        Category_Name,
        SUM(CASE WHEN YEAR(date) = 2012 THEN sale_dollars END) AS sales_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN sale_dollars END) AS sales_2015,
        SUM(CASE WHEN YEAR(date) = 2012 THEN volume_sold_liters END) AS liters_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN volume_sold_liters END) AS liters_2015
FROM  dbo.[Liquor Iowa Sales]
WHERE  YEAR([date]) IN (2012, 2015)
GROUP BY  vendor_name, Category_Name
),
vendor_sales_liters AS (
SELECT  vendor_name,
        Category_Name,
        sales_2012,
        sales_2015,
        liters_2012,
        liters_2015,
        (sales_2012 / NULLIF(liters_2012, 0)) AS price_per_liters_2012,
        (sales_2015 / NULLIF(liters_2015, 0)) AS price_per_liters_2015
FROM  raw_vendor_sums
),
totals AS (
SELECT  Category_Name,
        SUM(CASE WHEN YEAR(date) = 2012 THEN sale_dollars END) AS total_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN sale_dollars END) AS total_2015,
        SUM(CASE WHEN YEAR(date) = 2012 THEN volume_sold_liters END) AS volume_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN volume_sold_liters END) AS volume_2015
FROM  dbo.[Liquor Iowa Sales]
GROUP BY  Category_Name
)
SELECT  v.category_name,
        ROUND(v.sales_2012/1000, 2) AS sales_2012_thousands,
        ROUND(v.sales_2015/1000, 2) AS sales_2015_thousands,
        ROUND(CAST(100.0 * v.sales_2012 AS DECIMAL(18,6)) / t.total_2012, 2) AS market_share2012,
        ROUND(CAST(100.0 * v.sales_2015 AS DECIMAL(18,6)) / t.total_2015, 2) AS market_share2015,
        ROUND(100.0 * (CAST(v.sales_2015 AS DECIMAL(18,6)) / NULLIF(t.total_2015, 0) - CAST(v.sales_2012 AS DECIMAL(18,6)) / NULLIF(t.total_2012, 0)), 2) AS sales_share_change_pts,
        ROUND(100.0 * (CAST(v.liters_2015 AS DECIMAL(18,6)) / NULLIF(t.volume_2015, 0) - CAST(v.liters_2012 AS DECIMAL(18,6)) / NULLIF(t.volume_2012, 0)), 2) AS liters_share_change_pts,
        ROUND(v.price_per_liters_2015 - v.price_per_liters_2012, 2) AS price_change_per_liter,
        v.price_per_liters_2015 AS current2015_price_liter
FROM  vendor_sales_liters v
JOIN  totals t 
ON  t.Category_Name = v.Category_Name
WHERE  v.sales_2012 IS NOT NULL
      AND v.sales_2015 IS NOT NULL
      AND v.vendor_name LIKE '%WILSON%'
ORDER BY  sales_share_change_pts ASC
--In Straight Rye Whiskies, Wilson's sales share fell 15.74 pts and its volume share fell 16.33% between 2012 and 2015, the largest share drop among vendors in the category. Price per liter rose slightly ($1.06) to $36.
--Decanters and Specialty Packages had drop of sales share of -2.1 pts and volume share drop of -0.71% despite a drop of price per liter of $6 to $46 
--Despite Straight Rye Whiskies and Decanters and Specialty Packages, Wilson's price per liter being high ($36-46) and seeing drop in sales and volume share Misc Imported Cordials and Liqueurs show similar price per liter and had slight increase in price by $1.74 and still saw increase in sales(0.28 pts) and volume(0.22%)


--Item price vs. volume change
WITH raw_vendor_sums AS (
SELECT  vendor_name,
        Category_Name, 
        SUM(CASE WHEN YEAR(date) = 2012 THEN sale_dollars END) AS sales_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN sale_dollars END) AS sales_2015,
        SUM(CASE WHEN YEAR(date) = 2012 THEN volume_sold_liters END) AS liters_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN volume_sold_liters END) AS liters_2015
FROM  dbo.[Liquor Iowa Sales]
WHERE  YEAR([date]) IN (2012, 2015)
GROUP BY  vendor_name, Category_Name
),
vendor_sales_liters AS (
SELECT  vendor_name,
        Category_Name,
        sales_2012,
        sales_2015,
        liters_2012,
        liters_2015,
        (sales_2012 / NULLIF(liters_2012, 0)) AS price_per_liters_2012,
        (sales_2015 / NULLIF(liters_2015, 0)) AS price_per_liters_2015
FROM	raw_vendor_sums
),
totals AS (
SELECT  Category_Name,
        SUM(CASE WHEN YEAR(date) = 2012 THEN sale_dollars END) AS total_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN sale_dollars END) AS total_2015,
        SUM(CASE WHEN YEAR(date) = 2012 THEN volume_sold_liters END) AS volume_2012,
        SUM(CASE WHEN YEAR(date) = 2015 THEN volume_sold_liters END) AS volume_2015
FROM  dbo.[Liquor Iowa Sales]
WHERE  YEAR([date]) IN (2012, 2015)
GROUP BY  Category_Name
)
SELECT  v.Vendor_Name,
        v.Category_Name,
        ROUND(v.sales_2012 / 1000.0, 2) AS sales_2012_thousands,
        ROUND(v.sales_2015 / 1000.0, 2) AS sales_2015_thousands,
        ROUND(CAST(100.0 * v.sales_2012 AS DECIMAL(18,6)) / NULLIF(t.total_2012, 0), 2) AS market_share2012,
        ROUND(CAST(100.0 * v.sales_2015 AS DECIMAL(18,6)) / NULLIF(t.total_2015, 0), 2) AS market_share2015,
        ROUND(100.0 * (CAST(v.sales_2015 AS DECIMAL(18,6)) / NULLIF(t.total_2015, 0) - CAST(v.sales_2012 AS DECIMAL(18,6)) / NULLIF(t.total_2012, 0)), 2) AS sales_share_change_pts,
        ROUND(100.0 * (CAST(v.liters_2015 AS DECIMAL(18,6)) / NULLIF(t.volume_2015, 0) - CAST(v.liters_2012 AS DECIMAL(18,6)) / NULLIF(t.volume_2012, 0)), 2) AS liters_share_change_pts,
        ROUND(v.price_per_liters_2015 - v.price_per_liters_2012, 2) AS price_change_per_liter,
        v.price_per_liters_2015 AS current2015_price_liter
FROM  vendor_sales_liters v
JOIN  totals t ON t.Category_Name = v.Category_Name 
WHERE  v.sales_2012 IS NOT NULL
        AND v.sales_2015 IS NOT NULL
        AND v.Vendor_Name IN ('Sazerac Co., Inc.', 'Wilson Daniels Ltd.')
ORDER BY  v.vendor_name ASC, sales_share_change_pts asc
