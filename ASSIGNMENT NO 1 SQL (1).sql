/************************************************************************************
 * SQL ASSIGNMENT - ITEMS AND PRODUCTS DATABASE: COMPLETE SOLUTION SCRIPT
 * * This script is structured to execute all creation, insertion, deletion, and
 * querying tasks from the assignment sequentially.
 ************************************************************************************/

---------------------------------------------------
-- 1. INITIAL SETUP: DATABASE AND TABLE CREATION
---------------------------------------------------
-- 1. Create two Databases Name: Brands, and Products 
CREATE DATABASE Brands;
CREATE DATABASE Products;
GO

-- 2. Create tables in the respective databases [cite: 10, 11]
-- Note: Item_Id is set as Primary Key as per Intermediate Question 14 [cite: 46]

USE Brands;
CREATE TABLE ITEMS_TABLE (
    Item_Id INT PRIMARY KEY,
    item_description VARCHAR(100),
    vendor_nos INT,
    vendor_name VARCHAR(100),
    bottle_size INT,
    bottle_price DECIMAL(10, 2)
);

USE Products;
CREATE TABLE PRODUCTS_SALES_TABLE (
    Product_Id INT,
    Country VARCHAR(50),
    Product VARCHAR(50),
    Units_Sold DECIMAL(10, 2),
    Manufacturing_Price DECIMAL(10, 2),
    Sale_Price DECIMAL(10, 2),
    Gross_Sales DECIMAL(10, 2),
    Sales DECIMAL(10, 2),
    COGS DECIMAL(10, 2),
    Profit DECIMAL(10, 2),
    [Date] DATE,
    [Year] INT,
    Month_Number INT,
    Month_Name VARCHAR(20)
);
GO

-- 3. Add records into the tables [cite: 12, 13]

USE Brands;
INSERT INTO ITEMS_TABLE (Item_Id, item_description, vendor_nos, vendor_name, bottle_size, bottle_price) VALUES
(1, 'Travis Hasse Apple Pie', 305, 'Mhw Ltd', 750, 9.77),
(2, 'D''aristi Xtabentun', 391, 'Anchor Distilling (preiss Imports)', 750, 14.12),
(3, 'Hiram Walker Peach Brandy', 370, 'Pernod Ricard Usa/austin Nichols', 1000, 6.50),
(4, 'Oak Cross Whisky', 305, 'Mhw Ltd', 750, 25.33),
(5, 'Uv Red(cherry) Vodka', 380, 'Phillips Beverage Company', 200, 1.97),
(6, 'Heaven Hill Old Style White Label', 259, 'Heaven Hill Distilleries Inc.', 750, 6.37),
(7, 'Hyde Herbal Liqueur', 194, 'Fire Tail Brands Lic', 750, 5.06),
(8, 'Dupont Calvados Fine Reserve', 403, 'Robert Kacher Selections', 750, 23.61);

USE Products;
INSERT INTO PRODUCTS_SALES_TABLE (Product_Id, Country, Product, Units_Sold, Manufacturing_Price, Sale_Price, Gross_Sales, Sales, COGS, Profit, [Date], [Year], Month_Number, Month_Name) VALUES
(1, 'Canada', 'Carretera', 1618.5, 20.0, 3.0, 32370.0, 32370.0, 16185.0, 16185.0, '2014-01-01', 2014, 1, 'January'),
(2, 'Germany', 'Carretera', 1321.0, 20.0, 3.0, 26420.0, 26420.0, 13210.0, 13210.0, '2014-01-01', 2014, 1, 'January'),
(3, 'France', 'Carretera', 2178.0, 20.0, 3.0, 32670.0, 32670.0, 21780.0, 10890.0, '2014-06-01', 2014, 6, 'June'),
(4, 'Germany', 'Carretera', 888.0, 15.0, 3.0, 13320.0, 13320.0, 8880.0, 4440.0, '2014-06-01', 2014, 6, 'June'),
(5, 'Mexico', 'Carretera', 2470.0, 15.0, 3.0, 37050.0, 37050.0, 24700.0, 12350.0, '2014-06-01', 2014, 6, 'June'),
(6, 'Germany', 'Carretera', 35303.33, 15.0, 3.0, 529550.0, 529550.0, 393380.0, 136170.0, '2014-12-01', 2014, 12, 'December'),
(7, 'Germany', 'Montana', 921.0, 15.0, 5.0, 13815.0, 13815.0, 9210.0, 4605.0, '2014-03-01', 2014, 3, 'March'),
(8, 'Canada', 'Montana', 2518.0, 12.0, 5.0, 30216.0, 30216.0, 7554.0, 22662.0, '2014-06-01', 2021, 6, 'June');
GO

---------------------------------------------------
-- 2. BASICS QUESTIONS: QUERIES AND DML
---------------------------------------------------

-- 4. Delete those product having the Units Sold 1618.5, 888 and 2470. [cite: 14]
USE Products;
DELETE FROM PRODUCTS_SALES_TABLE
WHERE Units_Sold IN (1618.5, 888.0, 2470.0);

-- 5. Select all records from the ITEMS_TABLE table. [cite: 15]
USE Brands;
SELECT *
FROM ITEMS_TABLE;

-- 6. Select the item_description and bottle_price for all items in the ITEMS_TABLE table. [cite: 16, 17]
USE Brands;
SELECT item_description, bottle_price
FROM ITEMS_TABLE;

-- 7. Find the item_description and bottle_price of items where bottle_price is greater than 20. [cite: 18, 19]
USE Brands;
SELECT item_description, bottle_price
FROM ITEMS_TABLE
WHERE bottle_price > 20;

-- 8. Select Unique Country from the product_sales table [cite: 20]
USE Products;
SELECT DISTINCT Country
FROM PRODUCTS_SALES_TABLE;

-- 9. Count the number of Countries in the product_sales table (Counting unique countries) [cite: 21]
USE Products;
SELECT COUNT(DISTINCT Country) AS Number_of_Unique_Countries
FROM PRODUCTS_SALES_TABLE;

-- 10. How Many Countries are there which contain the sales price between 10 to 20 [cite: 23, 24]
USE Products;
SELECT COUNT(DISTINCT Country) AS Countries_with_SalePrice_Between_10_and_20
FROM PRODUCTS_SALES_TABLE
WHERE Sale_Price BETWEEN 10 AND 20;


---------------------------------------------------
-- 3. INTERMEDIATE QUESTIONS: AGGREGATION AND FILTERING
---------------------------------------------------

-- 1. Find the Total Sale Price and Gross Sales [cite: 28]
USE Products;
SELECT SUM(Sale_Price) AS Total_Sale_Price,
       SUM(Gross_Sales) AS Total_Gross_Sales
FROM PRODUCTS_SALES_TABLE;

-- 2. In which year we have got the highest sales [cite: 29]
USE Products;
SELECT TOP 1 [Year]
FROM PRODUCTS_SALES_TABLE
GROUP BY [Year]
ORDER BY SUM(Sales) DESC;

-- 3. Which Product having the sales of $ 37,050.00 [cite: 30]
USE Products;
SELECT DISTINCT Product
FROM PRODUCTS_SALES_TABLE
WHERE Sales = 37050.00;

-- 4. Which Countries lies between profit of $ 4,605 to $ 22, 662.00 [cite: 31]
USE Products;
SELECT DISTINCT Country
FROM PRODUCTS_SALES_TABLE
WHERE Profit BETWEEN 4605.00 AND 22662.00;

-- 5. Which Product Id having the sales of $ 24, 700.00 [cite: 32]
USE Products;
SELECT DISTINCT Product_Id
FROM PRODUCTS_SALES_TABLE
WHERE Sales = 24700.00;

-- 6. Find the total Units Sold for each Country. [cite: 33]
USE Products;
SELECT Country, SUM(Units_Sold) AS Total_Units_Sold
FROM PRODUCTS_SALES_TABLE
GROUP BY Country;

-- 7. Find the average sales for each country [cite: 34]
USE Products;
SELECT Country, AVG(Sales) AS Average_Sales
FROM PRODUCTS_SALES_TABLE
GROUP BY Country;

-- 8. Retrieve all products sold in 2014 [cite: 35]
USE Products;
SELECT *
FROM PRODUCTS_SALES_TABLE
WHERE [Year] = 2014;

-- 9. Find the maximum Profit in the product_sales table. [cite: 36]
USE Products;
SELECT MAX(Profit) AS Maximum_Profit
FROM PRODUCTS_SALES_TABLE;

-- 10. Retrieve the records from product_sales where Profit is greater than the average Profit of all records. [cite: 37, 39]
USE Products;
SELECT *
FROM PRODUCTS_SALES_TABLE
WHERE Profit > (SELECT AVG(Profit) FROM PRODUCTS_SALES_TABLE);

-- 11. Find the item_description having the bottle size of 750 [cite: 40]
USE Brands;
SELECT item_description
FROM ITEMS_TABLE
WHERE bottle_size = 750;

-- 12. Find the vendor Name having the vendor_nos 305, 380, 391 [cite: 41, 42, 43]
USE Brands;
SELECT DISTINCT vendor_name
FROM ITEMS_TABLE
WHERE vendor_nos IN (305, 380, 391);

-- 13. What is total Bottle_price [cite: 45]
USE Brands;
SELECT SUM(bottle_price) AS Total_Bottle_Price
FROM ITEMS_TABLE;

-- 15. Which item id having the bottle_price of $ 5.06 [cite: 47]
USE Brands;
SELECT Item_Id, item_description
FROM ITEMS_TABLE
WHERE bottle_price = 5.06;

---------------------------------------------------
-- 4. ADVANCE QUESTIONS: COMPLEX QUERIES AND JOINS
---------------------------------------------------

-- 1. Apply INNER, FULL OUTER, LEFT JOIN types on both the table [cite: 50]
-- Note: A logical key (Item_Id = Product_Id) is assumed for joining for demonstration.

SELECT T1.item_description, T2.Country, T2.Gross_Sales
FROM Brands.dbo.ITEMS_TABLE T1
INNER JOIN Products.dbo.PRODUCTS_SALES_TABLE T2 ON T1.Item_Id = T2.Product_Id;

SELECT T1.item_description, T2.Country, T2.Gross_Sales
FROM Brands.dbo.ITEMS_TABLE T1
LEFT JOIN Products.dbo.PRODUCTS_SALES_TABLE T2 ON T1.Item_Id = T2.Product_Id;

SELECT T1.item_description, T2.Country, T2.Gross_Sales
FROM Brands.dbo.ITEMS_TABLE T1
FULL OUTER JOIN Products.dbo.PRODUCTS_SALES_TABLE T2 ON T1.Item_Id = T2.Product_Id;

-- 2. Find the item_description and Product having the gross sales of 13,320.00 [cite: 50]
SELECT T1.item_description, T2.Product
FROM Brands.dbo.ITEMS_TABLE T1
INNER JOIN Products.dbo.PRODUCTS_SALES_TABLE T2 ON T1.Item_Id = T2.Product_Id
WHERE T2.Gross_Sales = 13320.00;

-- 3. Split the Item_description Column into Columns Item_desc1 and Item_desc2 [cite: 51]
USE Brands;
SELECT
    item_description,
    SUBSTRING(item_description, 1, CHARINDEX(' ', item_description + ' ') - 1) AS Item_desc1,
    CASE WHEN CHARINDEX(' ', item_description) > 0
         THEN LTRIM(SUBSTRING(item_description, CHARINDEX(' ', item_description) + 1, LEN(item_description)))
         ELSE ''
    END AS Item_desc2
FROM ITEMS_TABLE;

-- 4. Find the top 3 most expensive items in the ITEMS_TABLE table. [cite: 52]
USE Brands;
SELECT TOP 3 item_description, bottle_price
FROM ITEMS_TABLE
ORDER BY bottle_price DESC;

-- 5. Find the total Gross Sales and Profit for each Product in each Country. [cite: 53, 54]
USE Products;
SELECT Product, Country,
       SUM(Gross_Sales) AS Total_Gross_Sales,
       SUM(Profit) AS Total_Profit
FROM PRODUCTS_SALES_TABLE
GROUP BY Product, Country
ORDER BY Country, Product;

-- 6. Find the vendor_name and item_description of items with a bottle_size of 750 and bottle_price less than 10. [cite: 55]
USE Brands;
SELECT vendor_name, item_description
FROM ITEMS_TABLE
WHERE bottle_size = 750 AND bottle_price < 10;

-- 7. Find the Product with the highest Profit in 2019. [cite: 56]
USE Products;
SELECT TOP 1 Product, SUM(Profit) AS Total_Profit
FROM PRODUCTS_SALES_TABLE
WHERE [Year] = 2019
GROUP BY Product
ORDER BY Total_Profit DESC;

-- 8. Retrieve the Product_Id and Country of all records where the Profit is at least twice the COGS. [cite: 57]
USE Products;
SELECT Product_Id, Country
FROM PRODUCTS_SALES_TABLE
WHERE Profit >= 2 * COGS;

-- 9. Find the Country that had the highest total Gross Sales in 2018 [cite: 58]
USE Products;
SELECT TOP 1 Country, SUM(Gross_Sales) AS Total_Gross_Sales
FROM PRODUCTS_SALES_TABLE
WHERE [Year] = 2018
GROUP BY Country
ORDER BY Total_Gross_Sales DESC;

-- 10. Calculate the total Sales for each Month Name across all years. [cite: 59, 60]
USE Products;
SELECT Month_Name, SUM(Sales) AS Total_Sales
FROM PRODUCTS_SALES_TABLE
GROUP BY Month_Name
ORDER BY Total_Sales DESC;

-- 11. List the item_description and vendor_name for items whose vendor_nos exists more than once in the ITEMS_TABLE table. [cite: 61]
USE Brands;
SELECT item_description, vendor_name
FROM ITEMS_TABLE
WHERE vendor_nos IN (
    SELECT vendor_nos
    FROM ITEMS_TABLE
    GROUP BY vendor_nos
    HAVING COUNT(vendor_nos) > 1
);

-- 12. Find the average Manufacturing Price for Product in each Country and only include those Country and Product combinations where the average is above 3 [cite: 62]
USE Products;
SELECT Country, Product, AVG(Manufacturing_Price) AS Average_Manufacturing_Price
FROM PRODUCTS_SALES_TABLE
GROUP BY Country, Product
HAVING AVG(Manufacturing_Price) > 3;

---------------------------------------------------
-- 5. SUPER-ADVANCE QUESTIONS: SUBQUERIES, PROCEDURES, TRIGGERS
---------------------------------------------------

-- 1. Find the item_description and bottle_price of items that have the same vendor_name as items with Item_Id 1. [cite: 65]
USE Brands;
SELECT item_description, bottle_price
FROM ITEMS_TABLE
WHERE vendor_name = (
    SELECT vendor_name
    FROM ITEMS_TABLE
    WHERE Item_Id = 1
)
AND Item_Id <> 1;

-- 2. Create a stored procedure to retrieve all records from the ITEMS_TABLE table where bottle_price is greater than a given value [cite: 66]
USE Brands;
GO
CREATE PROCEDURE GetItemsByMinPrice (@MinPrice DECIMAL(10, 2))
AS
BEGIN
    SELECT Item_Id, item_description, bottle_price
    FROM ITEMS_TABLE
    WHERE bottle_price > @MinPrice;
END
GO
-- EXECUTION TEST: EXEC GetItemsByMinPrice 15.00;

-- 3. Create a stored procedure to insert a new record into the product_sales table. [cite: 67]
USE Products;
GO
CREATE PROCEDURE InsertProductSale (
    @Product_Id INT,
    @Country VARCHAR(50),
    @Product VARCHAR(50),
    @Units_Sold DECIMAL(10, 2),
    @Manufacturing_Price DECIMAL(10, 2),
    @Sale_Price DECIMAL(10, 2),
    @Date DATE,
    @Month_Number INT,
    @Month_Name VARCHAR(20)
)
AS
BEGIN
    -- Calculate derived fields (Gross_Sales, COGS, Profit, Year) based on inputs
    DECLARE @Gross_Sales DECIMAL(10, 2) = @Units_Sold * @Sale_Price;
    DECLARE @Sales DECIMAL(10, 2) = @Gross_Sales;
    DECLARE @COGS DECIMAL(10, 2) = @Units_Sold * @Manufacturing_Price;
    DECLARE @Profit DECIMAL(10, 2) = @Sales - @COGS;
    DECLARE @Year INT = YEAR(@Date);

    INSERT INTO PRODUCTS_SALES_TABLE (
        Product_Id, Country, Product, Units_Sold, Manufacturing_Price, Sale_Price, Gross_Sales, Sales, COGS, Profit, [Date], [Year], Month_Number, Month_Name
    )
    VALUES (
        @Product_Id, @Country, @Product, @Units_Sold, @Manufacturing_Price, @Sale_Price, @Gross_Sales, @Sales, @COGS, @Profit, @Date, @Year, @Month_Number, @Month_Name
    );
END
GO
-- EXECUTION TEST: EXEC InsertProductSale 9, 'UK', 'NewProduct', 100.00, 10.00, 20.00, '2025-01-01', 1, 'January';

