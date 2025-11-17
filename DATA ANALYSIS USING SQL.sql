SELECT * FROM SalesOrder$

--Find the total sales and total profit for each city, sorted by total sales in descending order.

SELECT CITY, SUM(SALES) AS TOTAL_SALES, SUM(PROFIT) AS TOTAL_PROFIT
FROM SALESORDER$
GROUP BY CITY
ORDER BY TOTAL_SALES DESC;

--List the top 5 customers by total quantity purchased (QTY).
SELECT TOP 5 [CUSTOMER NAME], SUM(QUANTITY) AS TOTAL_QTY
FROM SALESORDER$
GROUP BY [CUSTOMER NAME]
ORDER BY TOTAL_QTY DESC;

--Show the average discount offered per sub-category, only for sales above 10 units.
SELECT [SUB-CATEGORY], CAST(AVG(DISCOUNT) AS DECIMAL(4,2)) AS AVG_DISCOUNT
FROM SALESORDER$
WHERE QUANTITY > 10
GROUP BY [SUB-CATEGORY];

--Which ship mode was used most frequently for orders placed in 'California'?
SELECT TOP 1 [SHIP MODE], COUNT(*) AS NUM_ORDERS
FROM SALESORDER$
WHERE STATE = 'California'
GROUP BY [SHIP MODE]
ORDER BY NUM_ORDERS DESC;

--Find the category with the highest average profit per sale, and show the value.
SELECT TOP 1 CATEGORY, AVG(PROFIT) AS AVG_PROFIT
FROM SALESORDER$
GROUP BY CATEGORY
ORDER BY AVG_PROFIT DESC;

--Find the customer who made the highest single order (by sales amount)

SELECT [CUSTOMER NAME], [ORDER ID], SALES
FROM SALESORDER$
WHERE SALES = (SELECT MAX(SALES) FROM SALESORDER$)

--List all products that have never been returned (using a subquery with the RETURNS table).
SELECT [PRODUCT NAME] 
FROM SALESORDER$ 
WHERE [ORDER ID]  NOT IN ( SELECT [ORDER ID] FROM Returns$ WHERE RETURNED ='YES')


--Create a view called "VIP_Customers" that contains only customers who have purchased more than 5000 units in total.
CREATE VIEW VIPCUSTOMERS AS
SELECT [CUSTOMER ID], [CUSTOMER NAME], SUM(QUANTITY) AS TOTAL_QTY
FROM SALESORDER$
GROUP BY [CUSTOMER ID], [CUSTOMER NAME]
HAVING SUM(QUANTITY) > 100;

SELECT * FROM VIPCUSTOMERS



--Suggest an index to improve query speed for frequent analysis on (ORDER DATE, REGION).
CREATE INDEX idx__orderdate_region ON SALESORDER$([ORDER DATE], REGION)

--Write a query to list all orders with their return status, 
--including orders that have not been returned. 
--Show ORDER_ID, CUSTOMER NAME, PRODUCT NAME, SALES, QTY, and a column RETURNED (Yes/No) indicating if the order was returned.

SELECT 
    S.[ORDER ID], S.[CUSTOMER NAME], S.[PRODUCT NAME], S.SALES, S.QUANTITY,
    ISNULL(R.RETURNED, 'No') AS RETURNED
FROM SALESORDER$ S
LEFT JOIN RETURNS$ R ON S.[ORDER ID] = R.[ORDER ID]
