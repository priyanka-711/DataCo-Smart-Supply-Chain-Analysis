USE dataco_analysis;
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
 `Type` VARCHAR(255),
 `Days_for_shipping_real` BIGINT,
 `Days_for_shipment_scheduled` BIGINT,
 `Benefit_per_order` DOUBLE,
 `Sales_per_customer` DOUBLE,
 `Delivery_Status` VARCHAR(255),
 `Late_delivery_risk` BIGINT,
 `Category_Id` BIGINT,
 `Category_Name` VARCHAR(255),
 `Customer_City` VARCHAR(255),
 `Customer_Country` VARCHAR(255),
 `Customer_Fname` VARCHAR(255),
 `Customer_Id` BIGINT,
 `Customer_Lname` VARCHAR(255),
 `Customer_Segment` VARCHAR(255),
 `Customer_State` VARCHAR(255),
 `Customer_Zipcode` DOUBLE,
 `Department_Id` BIGINT,
 `Department_Name` VARCHAR(255),
 `Latitude` DOUBLE,
 `Longitude` DOUBLE,
 `Market` VARCHAR(255),
 `Order_City` VARCHAR(255),
 `Order_Country` VARCHAR(255),
 `Order_Customer_Id` BIGINT,
 `order_date_DateOrders` DATETIME,
 `Order_Id` BIGINT,
 `Order_Item_Cardprod_Id` BIGINT,
 `Order_Item_Discount` DOUBLE,
 `Order_Item_Discount_Rate` DOUBLE,
 `Order_Item_Id` BIGINT,
 `Order_Item_Product_Price` DOUBLE,
 `Order_Item_Profit_Ratio` DOUBLE,
 `Order_Item_Quantity` BIGINT,
 `Sales` DOUBLE,
 `Order_Item_Total` DOUBLE,
 `Order_Profit_Per_Order` DOUBLE,
 `Order_Region` VARCHAR(255),
 `Order_State` VARCHAR(255),
 `Order_Status` VARCHAR(255),
 `Product_Card_Id` BIGINT,
 `Product_Category_Id` BIGINT,
 `Product_Name` VARCHAR(255),
 `Product_Price` DOUBLE,
 `Product_Status` BIGINT,
 `shipping_date_DateOrders` DATETIME,
 `Shipping_Mode` VARCHAR(255),
 `Order_Year` BIGINT,
 `Order_Month` BIGINT,
 `Shipping_Delay` BIGINT
);
SHOW VARIABLES LIKE 'secure_file_priv';
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dataco_clean.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
SELECT COUNT(*) FROM orders;
SELECT Market,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit
FROM orders
GROUP BY Market
ORDER BY total_sales DESC;
SELECT Market,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit,
       ROUND(SUM(Order_Profit_Per_Order) / SUM(Sales) * 100, 2) AS margin_pct
FROM orders
GROUP BY Market
ORDER BY total_sales DESC;
SELECT Category_Name,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit
FROM orders
GROUP BY Category_Name
ORDER BY total_profit DESC
LIMIT 10;
SELECT Delivery_Status,
       COUNT(*) AS orders,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit
FROM orders
GROUP BY Delivery_Status;
SELECT COUNT(*) AS loss_orders,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_loss
FROM orders
WHERE Order_Profit_Per_Order < 0;

SELECT Category_Name,
       COUNT(*) AS loss_orders,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_loss
FROM orders
WHERE Order_Profit_Per_Order < 0
GROUP BY Category_Name
ORDER BY total_loss ASC
LIMIT 10;

SELECT Market,
       COUNT(*) AS loss_orders,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_loss
FROM orders
WHERE Order_Profit_Per_Order < 0
GROUP BY Market
ORDER BY total_loss ASC;

SELECT ROUND(AVG(Order_Item_Discount_Rate) * 100, 2) AS avg_discount_pct,
       CASE WHEN Order_Profit_Per_Order < 0 THEN 'Loss' ELSE 'Profit' END AS order_type
FROM orders
GROUP BY order_type;

SELECT Shipping_Mode,
       COUNT(*) AS loss_orders
FROM orders
WHERE Order_Profit_Per_Order < 0
GROUP BY Shipping_Mode
ORDER BY loss_orders DESC;

SELECT Shipping_Mode,
       COUNT(*) AS total_orders,
       SUM(Order_Profit_Per_Order < 0) AS loss_orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct
FROM orders
GROUP BY Shipping_Mode
ORDER BY loss_rate_pct DESC;

SELECT Delivery_Status,
       COUNT(*) AS total_orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct
FROM orders
GROUP BY Delivery_Status;

SELECT Category_Name,
       COUNT(*) AS total_orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit
FROM orders
GROUP BY Category_Name
ORDER BY loss_rate_pct DESC;
SELECT Market,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct
FROM orders
GROUP BY Market;
SELECT ROUND(Order_Item_Discount_Rate * 100) AS discount_pct,
       COUNT(*) AS orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct
FROM orders
GROUP BY discount_pct
ORDER BY discount_pct;

SELECT Category_Name,
       COUNT(*) AS total_orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit
FROM orders
GROUP BY Category_Name
ORDER BY total_profit ASC;
SELECT Market,
       ROUND(AVG(Order_Profit_Per_Order), 2) AS avg_loss_per_order
FROM orders
WHERE Order_Profit_Per_Order < 0
GROUP BY Market;

USE dataco_analysis;

-- 1. Sales, profit and margin by market
SELECT Market,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit,
       ROUND(SUM(Order_Profit_Per_Order) / SUM(Sales) * 100, 2) AS margin_pct
FROM orders
GROUP BY Market
ORDER BY total_sales DESC;

-- 2. Loss-making orders overall
SELECT COUNT(*) AS loss_orders,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_loss
FROM orders
WHERE Order_Profit_Per_Order < 0;

-- 3. Loss rate by shipping mode
SELECT Shipping_Mode,
       COUNT(*) AS total_orders,
       SUM(Order_Profit_Per_Order < 0) AS loss_orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct
FROM orders
GROUP BY Shipping_Mode
ORDER BY loss_rate_pct DESC;

-- 4. Loss rate by delivery status
SELECT Delivery_Status,
       COUNT(*) AS total_orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct
FROM orders
GROUP BY Delivery_Status;

-- 5. Loss rate by discount level
SELECT ROUND(Order_Item_Discount_Rate * 100) AS discount_pct,
       COUNT(*) AS orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct
FROM orders
GROUP BY discount_pct
ORDER BY discount_pct;

-- 6. Loss rate by market
SELECT Market,
       COUNT(*) AS total_orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct
FROM orders
GROUP BY Market
ORDER BY loss_rate_pct DESC;

-- 7. Average loss size per market
SELECT Market,
       ROUND(AVG(Order_Profit_Per_Order), 2) AS avg_loss_per_order
FROM orders
WHERE Order_Profit_Per_Order < 0
GROUP BY Market;

-- 8. Categories: worst 10 by total profit
SELECT Category_Name,
       COUNT(*) AS total_orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit
FROM orders
GROUP BY Category_Name
ORDER BY total_profit ASC
LIMIT 10;

-- 9. Categories: best 10 by total profit
SELECT Category_Name,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit
FROM orders
GROUP BY Category_Name
ORDER BY total_profit DESC
LIMIT 10;

-- 10. Customer segment
SELECT Customer_Segment,
       COUNT(*) AS orders,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct
FROM orders
GROUP BY Customer_Segment;

-- 11. Monthly trend (replace order_date with your real date column)
SELECT YEAR(order_date) AS yr,
       MONTH(order_date) AS mth,
       ROUND(SUM(Sales), 2) AS sales,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS profit
FROM orders
GROUP BY yr, mth
ORDER BY yr, mth;
DESCRIBE orders;
SELECT Order_Year,
       Order_Month,
       ROUND(SUM(Sales), 2) AS sales,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS profit
FROM orders
GROUP BY Order_Year, Order_Month
ORDER BY Order_Year, Order_Month;

SELECT Order_Year,
       COUNT(*) AS orders,
       ROUND(SUM(Sales), 2) AS sales,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS profit,
       ROUND(SUM(Order_Profit_Per_Order) / SUM(Sales) * 100, 2) AS margin_pct
FROM orders
GROUP BY Order_Year
ORDER BY Order_Year;
USE dataco_analysis;

-- Worst 10 categories by total profit
SELECT Category_Name,
       COUNT(*) AS total_orders,
       ROUND(SUM(Order_Profit_Per_Order < 0) / COUNT(*) * 100, 2) AS loss_rate_pct,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit
FROM orders
GROUP BY Category_Name
ORDER BY total_profit ASC
LIMIT 10;

-- Best 10 categories by total profit
SELECT Category_Name,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Order_Profit_Per_Order), 2) AS total_profit
FROM orders
GROUP BY Category_Name
ORDER BY total_profit DESC
LIMIT 10;
