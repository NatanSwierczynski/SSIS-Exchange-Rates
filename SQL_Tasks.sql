
  ---- Zadania z SQL na przykladowej bazie AdventureWorksDW2019 ----

  --1.Unikalna liczba klientow.
  SELECT Count(DISTINCT CustomerKey) AS UniqueCustomers
  FROM [AdventureWorksDW2019].[dbo].[DimCustomer];
  --Results: 18484 records

  --2.Klienci z Niemiec, których imiê zawiera literê „a”.
  SELECT 
	   c.CustomerKey
	  ,c.FirstName
      --,c.MiddleName
      ,c.LastName
	  --,g.EnglishCountryRegionName
  FROM DimCustomer c
  LEFT JOIN DimGeography g on c.GeographyKey = g.GeographyKey
  WHERE g.EnglishCountryRegionName = 'Germany'
  AND c.FirstName LIKE '%a%';
  --Results: 1157 records

  --3.Ilu klientów pochodzi z ka¿dego kraju? Posortuj malej¹co po liczbie klientów.
  SELECT COUNT(*) AS ClientsFromCountry, g.EnglishCountryRegionName
  FROM DimCustomer c
  LEFT JOIN DimGeography g on c.GeographyKey = g.GeographyKey
  GROUP BY g.EnglishCountryRegionName
  ORDER BY COUNT(*) DESC;

  --4.Produkty, które nigdy nie zosta³y zamówione.
  SELECT DISTINCT p.ProductKey, p.EnglishProductName
  FROM DimProduct p
  LEFT JOIN FactInternetSales s
  on p.ProductKey = s.ProductKey
  WHERE s.ProductKey IS NULL
  ORDER BY p.ProductKey;

  --5.Klient, który wyda³ najwiêcej pieniêdzy w roku 2013.
  SELECT TOP 1
       c.CustomerKey,
       c.FirstName,
       c.LastName,
       SUM(s.SalesAmount) AS TotalSpent
  FROM FactInternetSales s
  JOIN DimCustomer c ON s.CustomerKey = c.CustomerKey
  JOIN DimDate d ON s.OrderDateKey = d.DateKey
  WHERE d.CalendarYear = 2013
  GROUP BY c.CustomerKey, c.FirstName, c.LastName
  ORDER BY TotalSpent DESC;

  --6. Optymalizacja zapytania.
	SELECT 
		c.CustomerKey,
		c.FirstName,
		c.LastName,
		COUNT(DISTINCT s.SalesOrderNumber) AS OrderCount,
		SUM(s.SalesAmount) AS TotalSpent
	FROM FactInternetSales s
	JOIN DimCustomer c ON s.CustomerKey = c.CustomerKey
	JOIN DimProduct p ON s.ProductKey = p.ProductKey
	JOIN DimDate d ON s.OrderDateKey = d.DateKey
	WHERE p.EnglishProductName LIKE '%Mountain%'
	  AND p.Color IN ('Red', 'Silver', 'Black')
	  AND d.CalendarYear BETWEEN 2012 AND 2014
	  AND d.EnglishDayNameOfWeek IN ('Saturday','Sunday')
	GROUP BY c.CustomerKey, c.FirstName, c.LastName
	HAVING SUM(s.SalesAmount) > 5000
	ORDER BY TotalSpent DESC;

	----Komentarz do zadania 6:----
	/*podzapytania w klauzuli WHERE zmieni³em na bezposrednie
	polaczenia JOIN,co poprawia czytelnosc i wydajnosc.
	Dodatkowo dla poprawy czytelnosci zmieni³em filtrowanie
	dni tygodni na EnglishDayNameOfWeek IN ('Saturday','Sunday').*/

