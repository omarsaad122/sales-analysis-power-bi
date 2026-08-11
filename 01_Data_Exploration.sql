SELECT TOP 10 *
FROM Customers;

SELECT TOP 10 *
FROM Products;

SELECT TOP 10 *
FROM Sales;

SELECT COUNT(*)
FROM Customers;

SELECT COUNT(*)
FROM Products;

SELECT COUNT(*)
FROM Sales;

SELECT COUNT(*)
FROM Stores;

SELECT MIN(Order_Date), MAX(Order_Date)
FROM Sales;

SELECT Brand, COUNT(*) AS NumberOfProducts
FROM Products
GROUP BY Brand
ORDER BY NumberOfProducts DESC

SELECT Country, COUNT(*) AS NumberOfCustomers
FROM Customers
GROUP BY Country
ORDER BY NumberOfCustomers DESC


SELECT Category, COUNT(*) AS NumberOfProducts
FROM Products
GROUP BY Category
ORDER BY NumberOfProducts DESC

SELECT COUNT(*) AS NullDelivery
FROM Sales
WHERE Delivery_Date IS NULL

SELECT MIN(Order_Date), MAX(Order_Date)
FROM Sales

SELECT *
FROM Customers
WHERE Country = 'United States'


SELECT StoreKey, Country, State
FROM Stores;




SELECT ProductKey, COUNT(*) AS TimesSold
FROM Sales
GROUP BY ProductKey
ORDER BY TimesSold DESC;


