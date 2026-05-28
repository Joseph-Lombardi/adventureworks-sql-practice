/* 
Challenge 1: Retrieve customer data
Adventure Works Cycles sells directly to retailers, who then sell products to consumers. Each retailer that is an Adventure Works customer has provided a named contact for all communication from Adventure Works. 
The sales manager at Adventure Works has asked you to generate some reports containing details of the company’s customers to support a direct sales campaign.

a) Retrieve customer details
Familiarize yourself with the SalesLT.Customer table by writing a Transact-SQL query that retrieves all columns for all customers.
b) Retrieve customer name data
Create a list of all customer contact names that includes the title, first name, middle name (if any), last name, and suffix (if any) of all customers.
c) Retrieve customer names and phone numbers
Each customer has an assigned salesperson. You must write a query to create a call sheet that lists:
The salesperson
A column named CustomerName that displays how the customer contact should be greeted (for example, Mr Smith)
The customer’s phone number.
*/
 
-- a)
SELECT *
FROM Sales.Customer;
-- b)
SELECT DISTINCT pp.Title, pp.FirstName, pp.MiddleName, pp.LastName, pp.Suffix
FROM Person.Person AS pp, Sales.Customer AS sc
WHERE pp.BusinessEntityID = sc.CustomerID;
-- c) 
SELECT DISTINCT
    sps.FirstName AS Salesperson,
    ISNULL(pp.Title + ' ', '') + pp.LastName AS CustomerName,
    ppp.PhoneNumber
FROM 
    Sales.Customer AS sc, Person.Person AS pp, Person.PersonPhone AS ppp, Sales.Store AS ss, Sales.SalesPerson AS ssp, Person.Person AS sps
WHERE
    sc.PersonID = pp.BusinessEntityID AND
    pp.BusinessEntityID = ppp.BusinessEntityID AND
    sc.StoreID = ss.BusinessEntityID AND
    ss.SalesPersonID = ssp.BusinessEntityID AND
    ssp.BusinessEntityID = sps.BusinessEntityID;

/* Challenge 2: Retrieve customer order data
As you continue to work with the Adventure Works customer data, you must create queries for reports that have been requested by the sales team.

a) Retrieve a list of customer companies
You have been asked to provide a list of all customer companies in the format Customer ID : Company Name - for example, 78: Preferred Bikes.
b) Retrieve a list of sales order revisions
The SalesLT.SalesOrderHeader table contains records of sales orders. You have been asked to retrieve data for a report that shows:
The purchase order number and revision number in the format * ()* – for example *PO348186287 (2)*.
The order date converted to ANSI standard 102 format (yyyy.mm.dd – for example 2015.01.31).
*/

-- a)
SELECT  CAST(sc.CustomerID AS varchar(10)) + ': ' + ss.Name AS CustomerID_CompanyName
FROM Sales.Customer AS sc, Sales.Store AS ss
WHERE sc.StoreID = ss.BusinessEntityID;
-- b) 
SELECT ISNULL('* '+ ssoh.PurchaseOrderNumber + '* ', ' ') + ' (' + CAST(ssoh.RevisionNumber AS VARCHAR(10)) + ')', CONVERT(varchar(10), ssoh.OrderDate, 102)
FROM Sales.SalesOrderHeader AS ssoh;

