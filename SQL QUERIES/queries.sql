/* Top 10 Profitable Products */ 
SELECT product_name,
       SUM(profit) AS total_profit
FROM sales_data
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

/* Top 10 Customers by Profit*/
SELECT customer_name,SUM(profit) AS total_profit
FROM sales_data
GROUP BY customer_name
ORDER BY total_profit DESC
LIMIT 10;

/*REGION WISE TOTAL PROFIT*/
SELECT REGION, SUM(PROFIT) AS TOTAL_PROFIT FROM SALES_DATA
GROUP BY REGION
ORDER BY TOTAL_PROFIT DESC;

/*CATEGORY WISE AVERAGE PROFIT*/
SELECT CATEGORY , AVG(PROFIT) AS AVERAGE_PROFIT FROM SALES_DATA
GROUP BY CATEGORY
ORDER BY AVERAGE_PROFIT DESC;

/*MOST PROFITABLE CATEGORY*/
SELECT CATEGORY , SUM(PROFIT) AS TOTAL_PROFIT FROM SALES_DATA
GROUP BY CATEGORY
ORDER BY TOTAL_PROFIT DESC
LIMIT 1;

/*LINE ITEMS WITH NEGATIVE PROFIT*/
SELECT ORDER_ID , PRODUCT_NAME , SALES , PROFIT FROM SALES_DATA
WHERE PROFIT<0;

/*MONTHLY SALES TREND*/
SELECT
    months,
    SUM(sales) AS total_sales
FROM sales_data
GROUP BY months
ORDER BY
    FIELD(months,
        'January','February','March','April','May','June',
        'July','August','September','October','November','December'
    );

/*MARKET WISE REVENUE ANALYSIS*/
SELECT market,
       SUM(sales) AS total_revenue
FROM sales_data
GROUP BY market
ORDER BY total_revenue DESC;

/*TOP PERFORMING SUB-CATEGORY*/
SELECT sub_category,
       SUM(sales) AS total_sales
FROM sales_data
GROUP BY sub_category
ORDER BY total_sales DESC
LIMIT 10;

/*SHIP MODE USAGE ANALYSIS*/
SELECT ship_mode,
       COUNT(DISTINCT order_id) AS total_orders
FROM sales_data
GROUP BY ship_mode
ORDER BY total_orders DESC;
-- Additional data quality and order-level checks
SELECT COUNT(*) AS line_items, COUNT(DISTINCT order_id) AS unique_orders, SUM(profit IS NULL) AS missing_profit FROM sales_data;
SELECT order_id, SUM(profit) AS order_profit FROM sales_data GROUP BY order_id HAVING COUNT(profit) = COUNT(*) AND SUM(profit) < 0;
