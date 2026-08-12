


SELECT 
	MIN(Order_Date) AS FirstOrderDate,
	MAX(Order_Date) AS LasrOrderDate
FROM dbo.Sales;

SELECT 
	Row_ID,
	COUNT(*) AS CountRows
FROM dbo.Sales
GROUP BY Row_ID
HAVING COUNT(*)>1;

SELECT 
	COUNT(*) AS TotalRows,
	COUNT(Customer_ID) AS CustomerIDs,
	COUNT(Product_ID) AS ProductIDs,
	COUNT(Order_Date) AS OrderDates,
	COUNT(Sales) AS SalesValues,
	COUNT(Profit) AS ProfitValues
from dbo.Sales;

SELECT
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.Sales;

SELECT 
	SUM(Sales) as TotalSales,
	sum(Profit) as TotalProfit,
	count(DISTINCT Order_ID) AS TotalOrders,
	count(DISTINCT Customer_ID) AS TotalCustomers,
	AVG(Sales) as AverageSales
from dbo.Sales;

select 
	year(Order_Date) as SalesYear,
	sum(Sales) as TotalSales,
	sum(Profit) as TotalProfit
from dbo.Sales
group by year(Order_Date)
order by SalesYear;

select 
	year(Order_Date) as SalesYear,
	month(Order_Date) as SalesMonth,
	sum(sales) as TotalSales,
	sum(Profit) as TotalProfit
from dbo.Sales
group by 
	year(Order_Date),
	month(Order_Date)
order by
	SalesYear,
	SalesMonth;


select 
	year(Order_Date) as SalesYear,
	DATENAME(MONTH,Order_Date) as SalesMonth,
	sum(sales) as TotalSales,
	sum(Profit) as TotalProfit
from dbo.Sales
group by 
	year(Order_Date),
	month(Order_Date),
	DATENAME(MONTH, Order_Date)
order by
	SalesYear,
	MONTH(Order_Date);

SELECT
    Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity
FROM dbo.Sales
GROUP BY Category
ORDER BY TotalSales DESC;

select 
	Category,
	sum(Sales) AS TotalSales,
	sum(Profit) as TotalProfit,
	ROUND(
			sum(Profit) * 100.0 / sum(Sales),2
			) as ProfitMargin
from dbo.Sales
group by Category 
order by ProfitMargin desc;


SELECT
    Sub_Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(
        SUM(Profit) * 100.0 / SUM(Sales),
        2
    ) AS ProfitMargin
FROM dbo.Sales
WHERE Category = 'Furniture'
GROUP BY Sub_Category
ORDER BY ProfitMargin ASC;

SELECT
    Sub_Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(AVG(Discount) * 100, 2) AS AvgDiscountPercent,
    ROUND(
        SUM(Profit) * 100.0 / SUM(Sales),
        2
    ) AS ProfitMargin
FROM dbo.Sales
WHERE Category = 'Furniture'
GROUP BY Sub_Category
ORDER BY ProfitMargin ASC;

select 
	case	
		when Discount = 0 then '0%'
		when Discount <= 0.10 then '1-10%'
		when Discount <= 0.20 then '11-20%'
		when Discount <= 0.30 then '21-30%'
		when Discount <= 0.40 then '31-40%'
		else 'Above 40%'
	end as DiscountRange,
	
	count(*) AS NumberOfRows,
	sum(Sales) as TotalSales,
	sum(Profit) as TotalProfit,

	round(
			sum(Profit)*100.0/NULLIF(SUM(Sales),0),
			2
		) as ProfitMargin

from dbo.Sales

where Category='Furniture'

group by 
	case	
		when Discount = 0 then '0%'
		when Discount <= 0.10 then '1-10%'
		when Discount <= 0.20 then '11-20%'
		when Discount <= 0.30 then '21-30%'
		when Discount <= 0.40 then '31-40%'
		else 'Above 40%'
	end
order by
	min(Discount);



SELECT TOP 10
    Product_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Sales
WHERE Category = 'Furniture'
GROUP BY Product_Name
ORDER BY TotalProfit ASC;

SELECT TOP 10
    Product_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(AVG(Discount) * 100, 2) AS AvgDiscountPercent,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Sales
WHERE Category = 'Furniture'
GROUP BY Product_Name
ORDER BY TotalProfit ASC;

SELECT
    Region,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Sales
GROUP BY Region
ORDER BY TotalSales DESC;

SELECT TOP 10
    State,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Sales
GROUP BY State
ORDER BY TotalProfit DESC;

SELECT TOP 10
    State,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Sales
GROUP BY State
ORDER BY TotalProfit ASC;

SELECT
    Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Sales
WHERE State = 'Texas'
GROUP BY Category
ORDER BY TotalProfit ASC;

SELECT
    Sub_Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(
        SUM(Profit) * 100.0 /
        NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Sales
WHERE State = 'Texas'
  AND Category = 'Office Supplies'
GROUP BY Sub_Category
ORDER BY TotalProfit ASC;


SELECT TOP 10
    Product_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(AVG(Discount) * 100, 2) AS AvgDiscountPercent,
    ROUND(
        SUM(Profit) * 100.0 /
        NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin
FROM dbo.Sales
WHERE State = 'Texas'
  AND Sub_Category = 'Binders'
GROUP BY Product_Name
ORDER BY TotalProfit ASC;

SELECT TOP 10
    Customer_ID,
    Customer_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    COUNT(DISTINCT Order_ID) AS TotalOrders
FROM dbo.Sales
GROUP BY
    Customer_ID,
    Customer_Name
ORDER BY TotalSales DESC;

SELECT
    Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(
        SUM(Profit) * 100.0 /
        NULLIF(SUM(Sales), 0),
        2
    ) AS ProfitMargin,
    ROUND(AVG(Discount) * 100, 2) AS AvgDiscountPercent
FROM dbo.Sales
WHERE Customer_ID = 'SM-20320'
GROUP BY Category
ORDER BY TotalProfit ASC;

SELECT TOP 10
    Customer_ID,
    Customer_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    ROUND(
        AVG(Discount) * 100,
        2
    ) AS AvgDiscountPercent
FROM dbo.Sales
GROUP BY
    Customer_ID,
    Customer_Name
HAVING SUM(Profit) < 0
ORDER BY TotalProfit ASC;