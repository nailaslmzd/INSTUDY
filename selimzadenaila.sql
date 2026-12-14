

--1.products cedvelinden her mehsulun adini , qiymet, gelirini (qiymey-maya) goster.gelir sutununa as profit.
SELECT ProductName,Price, Price-Cost as Profit FROM Products

--2.musterilerin yasadigi seherlerin siyahisini goster ; her seher yalniz 1 defe cixsin, seheri melum olmayanlar (bos) siyahiya dusmesin

SELECT DISTINCT(City) FROM Customers WHERE City IS NOT NULL

--3.2025 ci ilin 3 cu rubunde (iyul,aavqust,sentyabr) verilmis ve statusda = catdirildi olan sifarislerin orderid, orderdate, status sutunlarini gosterin,
SELECT OrderID, OrderDate, Status FROM Orders
WHERE OrderDate >= '2025-07-01' AND OrderDate <  '2025-10-01' AND Status = N'Çatdırıldı'
ORDER BY OrderDate;


--4.adi A herfi ile baslayan ve seheri baki olan musterilerin adini ve seherini gosterin

SELECT FullName, City FROM Customers WHERE FullName LIKE UPPER('A%') AND City=N'Bakı'

--5.hem telefonu hem de  epoctu olmayan musterilerin adlarini gosterin

SELECT FullName FROM Customers WHERE Phone IS NULL AND Email IS NULL

--6.en bahali 5 mehsulun adini ve qiymetini qqiymetee gore azalan sira ile goster

SELECT TOP 5 ProductName , Price FROM Products ORDER BY Price DESC

--7.her mehsul ucun adi, qiymeti, pricegroup adli qrup gosterin; qiymeti 200 den cox olan mehsullar bahali, qalanlari ucuz hesab olunur
SELECT ProductName, Price, 
CASE WHEN Price>200 THEN N'Bahalı'
ELSE 'Ucuz' END AS PriceGroup 
FROM Products

--8.her kateqoeiya uzre mehsul sayini (productcount) ve orta qiymeti (avgprice) goster

SELECT Category, Count(ProductID) AS ProductCount, 
AVG(Price) AS AvgPrice
FROM Products
GROUP BY Category;

--9.5 den cox siafrisi olan musterilerin customerid sini ve sifaris sayini (ordercount) gosterin
SELECT COUNT(o.OrderID) AS OrderCount, c.CustomerID FROM Customers c
INNER JOIN Orders o ON o.CustomerID=c.CustomerID
GROUP BY c.CustomerID HAVING COUNT(o.OrderID)>5

--10. musterisi melum olan her sifaris ucun sifaris nomresini (orderid), musteri adi ve sifaris tarixi goster

SELECT o.OrderID, c.FullName, o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
ORDER BY o.OrderID

--11.butun musterilerin adini ve sifaris nomresini (orderid) gosterin
SELECT c.FullName,o.OrderID FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID, o.OrderID

--12.her sobenin adini ve hemin sobede isleyen iscilerin sayini (employeecount) goster
SELECT d.DepartmentName, COUNT(e.EmployeeID) AS EmployeeCount
FROM Departments d
JOIN Employees e ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentName

--13.orderid, orderdate, shipdate ve catdirilma muddetini gun ile (daliverydays)goster
SELECT OrderID, OrderDate,ShipDate, DATEDIFF(DAY, OrderDate, ShipDate) AS DeliveryDays
FROM Orders
WHERE ShipDate IS NOT NULL

--14.iscilerin adini, maasini ve departmentid deyerini gosterin
SELECT FullName, Salary,DepartmentID FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees)
ORDER BY Salary DESC

--15.mehsulun adi, qiymet  ve sira nomresi (rnk) gosterin. 
SELECT Category,ProductName,Price,ROW_NUMBER() 
OVER (PARTITION BY Category ORDER BY Price DESC) AS rnk
FROM Products
ORDER BY Category, rnk