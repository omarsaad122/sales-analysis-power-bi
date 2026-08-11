SELECT
    S.ProductKey,
    P.Product_Name
FROM Sales AS S
INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey;

SELECT
    P.Product_Name,
    COUNT(*) AS TimesSold
FROM Sales AS S
INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey
GROUP BY P.Product_Name
ORDER BY TimesSold DESC;

SELECT
    C.Name,
    P.Product_Name,
    S.Quantity
FROM Sales AS S

INNER JOIN Customers AS C
ON S.CustomerKey = C.CustomerKey

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey;



SELECT
    C.Name,
    P.Product_Name,
    P.Brand,
    S.Quantity
FROM Sales AS S

INNER JOIN Customers AS C
ON S.CustomerKey = C.CustomerKey

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey
ORDER BY S.Quantity DESC;




SELECT
    C.Name,
    P.Product_Name,
    P.Brand,
    ST.Country,
    ST.State,
    S.Quantity
FROM Sales AS S

INNER JOIN Customers AS C
ON S.CustomerKey = C.CustomerKey

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

INNER JOIN Stores AS ST
ON S.StoreKey = ST.StoreKey

ORDER BY S.Quantity DESC;




SELECT
    P.Product_Name,
    P.Brand,
    C.Name,
    ST.Country,
    S.Quantity,
    ER.Exchange
FROM Sales AS S

INNER JOIN Customers AS C
ON S.CustomerKey = C.CustomerKey

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

INNER JOIN Stores AS ST
ON S.StoreKey = ST.StoreKey

INNER JOIN Exchange_Rates AS ER
ON S.Order_Date = ER.Date
AND S.Currency_Code = ER.Currency;



-- Revenue لكل عملية بيع
SELECT
    P.Product_Name,
    S.Quantity,
    P.Unit_Price_USD,
    S.Quantity * P.Unit_Price_USD AS Revenue_USD
FROM Sales AS S
INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey;




SELECT
    P.Brand,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue
FROM Sales AS S

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY P.Brand

ORDER BY TotalRevenue DESC;


SELECT
    P.Category,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue
FROM Sales AS S

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY P.Category

ORDER BY TotalRevenue DESC;


SELECT
    C.Country,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue
FROM Sales AS S

INNER JOIN Customers AS C
ON S.CustomerKey = C.CustomerKey

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY C.Country

ORDER BY TotalRevenue DESC;

SELECT
    ST.StoreKey,
    ST.Country,
    ST.State,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue

FROM Sales AS S

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

INNER JOIN Stores AS ST
ON S.StoreKey = ST.StoreKey

GROUP BY
    ST.StoreKey,
    ST.Country,
    ST.State

ORDER BY TotalRevenue DESC;


SELECT
    C.Name,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue

FROM Sales AS S

INNER JOIN Customers AS C
ON S.CustomerKey = C.CustomerKey

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY
    C.Name

ORDER BY TotalRevenue DESC;


SELECT TOP 10
    C.Name,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue
FROM Sales AS S
INNER JOIN Customers AS C
ON S.CustomerKey = C.CustomerKey
INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey
GROUP BY C.Name
ORDER BY TotalRevenue DESC


SELECT
    P.Product_Name,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue

FROM Sales AS S

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY
    P.Product_Name

ORDER BY TotalRevenue DESC;

SELECT
    YEAR(S.Order_Date) AS SalesYear,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue

FROM Sales AS S

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY YEAR(S.Order_Date)

ORDER BY SalesYear;

SELECT
    YEAR(Order_Date) AS SalesYear,
    COUNT(DISTINCT MONTH(Order_Date)) AS NumberOfMonths
FROM Sales
GROUP BY YEAR(Order_Date)
ORDER BY SalesYear;


SELECT
    MONTH(S.Order_Date) AS SalesMonth,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue

FROM Sales AS S

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY MONTH(S.Order_Date)

ORDER BY SalesMonth;

SELECT
    YEAR(S.Order_Date) AS SalesYear,
    MONTH(S.Order_Date) AS SalesMonth,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue

FROM Sales AS S

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY
    YEAR(S.Order_Date),
    MONTH(S.Order_Date)

ORDER BY
    SalesYear,
    SalesMonth;

    SELECT
    AVG(S.Quantity * P.Unit_Price_USD) AS AvgOrderValue
FROM Sales AS S

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey;

SELECT
    COUNT(*) AS TotalOrders
FROM Sales;

SELECT
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue
FROM Sales AS S

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey;

SELECT
    COUNT(DISTINCT CustomerKey) AS TotalCustomers
FROM Sales;

SELECT
    CAST(COUNT(*) AS FLOAT) /
    COUNT(DISTINCT CustomerKey) AS AvgOrdersPerCustomer
FROM Sales;

SELECT
    CAST(SUM(Quantity) AS FLOAT) /
    COUNT(*) AS AvgItemsPerOrder
FROM Sales;

SELECT
    S.Currency_Code,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue
FROM Sales AS S

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY S.Currency_Code

ORDER BY TotalRevenue DESC;

SELECT
    C.Gender,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue
FROM Sales AS S

INNER JOIN Customers AS C
ON S.CustomerKey = C.CustomerKey

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY C.Gender

ORDER BY TotalRevenue DESC;

SELECT
    CASE
        WHEN DATEDIFF(YEAR, C.Birthday, S.Order_Date) < 25 THEN 'Under 25'

        WHEN DATEDIFF(YEAR, C.Birthday, S.Order_Date) BETWEEN 25 AND 34 THEN '25-34'

        WHEN DATEDIFF(YEAR, C.Birthday, S.Order_Date) BETWEEN 35 AND 44 THEN '35-44'

        WHEN DATEDIFF(YEAR, C.Birthday, S.Order_Date) BETWEEN 45 AND 54 THEN '45-54'

        ELSE '55+'
    END AS AgeGroup,

    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue

FROM Sales AS S

INNER JOIN Customers AS C
ON S.CustomerKey = C.CustomerKey

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY
CASE
    WHEN DATEDIFF(YEAR, C.Birthday, S.Order_Date) < 25 THEN 'Under 25'

    WHEN DATEDIFF(YEAR, C.Birthday, S.Order_Date) BETWEEN 25 AND 34 THEN '25-34'

    WHEN DATEDIFF(YEAR, C.Birthday, S.Order_Date) BETWEEN 35 AND 44 THEN '35-44'

    WHEN DATEDIFF(YEAR, C.Birthday, S.Order_Date) BETWEEN 45 AND 54 THEN '45-54'

    ELSE '55+'
END

ORDER BY TotalRevenue DESC;


SELECT
    C.Continent,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue

FROM Sales AS S

INNER JOIN Customers AS C
ON S.CustomerKey = C.CustomerKey

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY C.Continent

ORDER BY TotalRevenue DESC;

SELECT
    ST.Country,
    SUM(S.Quantity * P.Unit_Price_USD) AS TotalRevenue

FROM Sales AS S

INNER JOIN Stores AS ST
ON S.StoreKey = ST.StoreKey

INNER JOIN Products AS P
ON S.ProductKey = P.ProductKey

GROUP BY ST.Country

ORDER BY TotalRevenue DESC;

SELECT
    CAST(COUNT(DISTINCT Order_Number) AS FLOAT)
    / COUNT(DISTINCT CustomerKey) AS AvgOrdersPerCustomer
FROM Sales;

SELECT
    CAST(SUM(Quantity) AS FLOAT)
    / COUNT(DISTINCT Order_Number) AS AvgItemsPerOrder
FROM Sales;

SELECT
    COUNT(DISTINCT S.CustomerKey) AS TotalCustomers,

    CAST(COUNT(DISTINCT S.Order_Number) AS FLOAT)
        / COUNT(DISTINCT S.CustomerKey) AS AvgOrdersPerCustomer,

    CAST(SUM(S.Quantity) AS FLOAT)
        / COUNT(DISTINCT S.Order_Number) AS AvgItemsPerOrder,

    SUM(S.Quantity * P.Unit_Price_USD) * 1.0
        / COUNT(DISTINCT S.CustomerKey) AS AvgRevenuePerCustomer

FROM Sales AS S

INNER JOIN Products AS P
    ON S.ProductKey = P.ProductKey;











