-- 1. Active Orders
-- INNER JOIN returns only customers who have placed orders.

SELECT
    o.OrderID,
    c.CustomerName,
    c.City,
    o.Amount
FROM Orders AS o
INNER JOIN Customers AS c
    ON o.CustomerID = c.CustomerID
ORDER BY o.OrderID;

-- 2. Inactive Customers
-- LEFT JOIN returns all customers.
-- Customers without orders have NULL OrderID values.

SELECT
    c.CustomerID,
    c.CustomerName,
    c.City
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- 3. Customer Spending Summary
-- COUNT(o.OrderID) returns 0 for customers without orders.
-- COALESCE changes NULL total amounts to 0.

SELECT
    c.CustomerID,
    c.CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    COALESCE(SUM(o.Amount), 0.00) AS TotalAmountSpent
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
GROUP BY
    c.CustomerID,
    c.CustomerName
ORDER BY c.CustomerID;
