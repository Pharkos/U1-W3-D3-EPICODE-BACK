
USE NorthWind;

--Exercise 1 --- Numero totale degli ordini 



SELECT * From Orders;

SELECT COUNT(*) FROM Orders;

--Exercise 2 ---- Numero totale di clienti 

SELECT * From Customers;

SELECT COUNT(*) FROM Customers;

--Exercise 3 -----Numero totale di clienti che abitano a Londra, 

SELECT COUNT(*) FROM Customers WHERE City = 'London'

--Exercise 4 ----- La media aritmetica del costo del trasporto di tutti gli ordini effettuati

SELECT * FROM Orders;

SELECT AVG(Freight) AS AvarageCost FROM Orders;

--Exercise 5 ----- La media aritmetica del costo del trasporto dei soli ordini effettuati dal cliente "BOTTM"

SELECT * FROM Customers;

SELECT AVG(Freight) AS AvaregeCostOfBOTTM FROM Orders where CustomerID = 'BOTTM'

--Exercise 6 ----- Totale delle spese di trasporto effettuate raggruppate per id cliente .

SELECT CustomerID , SUM(Freight) AS Totale FROM Orders GROUP BY CustomerID;

--Exercise 7 ----- Numero totale di clienti raggruppati per città di appartenenza .

SELECT City , COUNT(*) FROM Customers  GROUP BY City;

--Exercise 8 --------Totale di UnitPrice * Quantity raggruppato per ogni ordine



SELECT * FROM [Order Details];

SELECT OrderID , SUM(UnitPrice * Quantity ) AS Total FROM [Order Details] GROUP BY OrderID ;

-- Exercise 9 -- Totale di UnitPrice * Quantity solo dell'ordine con id=10248


SELECT OrderID , SUM(UnitPrice * Quantity ) AS Total FROM [Order Details] GROUP BY OrderID HAVING OrderID = '10248'

-- Exercise 10 -- Numero di prodotti censiti per ogni categoria

SELECT * FROM Categories;

SELECT * FROM Products ;

-- Non Capisco Richiesta Dell Esercizio 10 ---!!!! 


-- Exercise 11 --  Numero totale di ordini raggruppati per paese di spedizione (ShipCountry)


SELECT * FROM Orders;

SELECT ShipCountry , COUNT(*) FROM Orders GROUP BY ShipCountry;

-- Exercise 12 -- La media del costo del trasporto raggruppati per paese di spedizione (ShipCountry)


SELECT ShipCountry , AVG(Freight) FROM ORders GROUP BY ShipCountry;




