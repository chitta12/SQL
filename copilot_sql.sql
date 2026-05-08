-- Copilot with SQL

-- Instruction : Use GitHub Copilot in SSMS to solve the following questions.


-- Question 1 : Use Github Copilot to create a table SalesData whose columns are
-- CustomerID, Name, Age, City, PurchaseAmount, PurchaseDate
-- and then ask to insert 10,000 rows of random data.

CREATE TABLE SalesData (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    City VARCHAR(100),
    PurchaseAmount DECIMAL(10,2),
    PurchaseDate DATE
);

-- Insert 10,000 random rows
WITH Numbers AS (
    SELECT TOP 10000 
           ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects a
    CROSS JOIN sys.objects b
)

INSERT INTO employees (emp_name, salary, department)

SELECT 
    CONCAT('Employee_', n),
    ABS(CHECKSUM(NEWID())) % 50000 + 30000,
    CASE 
        WHEN ABS(CHECKSUM(NEWID())) % 3 = 0 THEN 'HR'
        WHEN ABS(CHECKSUM(NEWID())) % 3 = 1 THEN 'IT'
        ELSE 'Sales'
    END
FROM Numbers;


-- Question 2 : Use Copilot to:
-- Find total sales per city

SELECT
    City,
    SUM(PurchaseAmount) AS TotalSales
FROM SalesData
GROUP BY City;


-- Top 5 cities by revenue

SELECT TOP 5City,
    SUM(PurchaseAmount) AS TotalRevenue
FROM SalesData
GROUP BY City
ORDER BY TotalRevenue DESC;


-- Question 3 : Ask Copilot:
-- Find customers with purchases above average

SELECT
    CustomerID,
    Name,
    City,
    PurchaseAmount
FROM SalesData
WHERE PurchaseAmount >
(
    SELECT AVG(PurchaseAmount)
    FROM SalesData
);
