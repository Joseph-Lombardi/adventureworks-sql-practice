SELECT name AS Product_Name, ListPrice - StandardCost AS Markup
FROM Production.Product AS pp
WHERE StandardCost > 0 AND
ListPrice > 0;

 SELECT ProductNumber, Color, Size, Color + ', ' + Size AS ProductDetails
 FROM Production.Product;

 -- Error concatenating two elements of different types
 SELECT ProductID + ': ' + Name AS ProductName
 FROM Production.Product;

 -- Using cast to chage the type of element
 SELECT CAST(ProductID AS varchar(5)) + ': ' + Name AS ProductName
 FROM Production.Product;

 -- Now using convert
 SELECT CONVERT(varchar(5), ProductID) + ': ' + Name AS ProductName
 FROM Production.Product;

 -- Using TRY_CAST because not all of the elements of size can be changed to integers
SELECT Name, TRY_CAST(Size AS Integer) AS NumericSize
FROM Production.Product; 

-- Replacing nulls to 0
SELECT Name, ISNULL(TRY_CAST(Size AS Integer),0) AS NumericSize
FROM Production.Product;

SELECT ProductNumber, ISNULL(Color, '') + ', ' + ISNULL(Size, '') AS ProductDetails
FROM Production.Product;

SELECT Name, NULLIF(Color, 'Multi') AS SingleColor
FROM Production.Product;

SELECT Name, COALESCE(SellEndDate, SellStartDate) AS StatusLastUpdated
FROM Production.Product;

-- Using case to indicate whether a product is for sale or not

SELECT Name,
     CASE
         WHEN SellEndDate IS NULL THEN 'Currently for sale'
         ELSE 'No longer available'
     END AS SalesStatus
FROM Production.Product;

