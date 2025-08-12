CREATE DATABASE CarShowroomDB;

CREATE TABLE Customers(
	CustomerID SERIAL PRIMARY KEY,
	CustomerName VARCHAR(50) NOT NULL,
	City VARCHAR(50) NOT NULL,
	State VARCHAR(50) NOT NULL,
	JoinDate DATE NOT NULL DEFAULT CURRENT_DATE
);

INSERT INTO Customers (CustomerName, City, State, JoinDate)
VALUES
('Ali Khan', 'Lahore', 'Punjab', '2023-01-15'),
('Sara Ahmed', 'Karachi', 'Sindh', '2022-11-05'),
('Omar Farooq', 'Islamabad', 'Islamabad Capital Territory', '2023-06-20'),
('Hina Malik', 'Faisalabad', 'Punjab', '2021-09-12'),
('Bilal Hussain', 'Peshawar', 'KPK', '2024-02-28');


CREATE TABLE Cars(
	CarID SERIAL PRIMARY KEY,
	Model VARCHAR(50) NOT NULL,
	Brand VARCHAR(50) NOT NULL,
	Year INT NOT NULL CHECK(Year >=1900),
	Price NUMERIC(12,2) NOT NULL CHECK(Price > 0),
	Color VARCHAR (50) NOT NULL,
	InventoryCount INT NOT NULL CHECK(InventoryCount >= 0)
);

INSERT INTO Cars (Model, Brand, Year, Price, Color, InventoryCount)
VALUES
('Civic', 'Honda', 2023, 4500000.00, 'White', 5),
('Corolla', 'Toyota', 2022, 3800000.00, 'Black', 3),
('Model S', 'Tesla', 2024, 15000000.00, 'Red', 2),
('Fortuner', 'Toyota', 2023, 9500000.00, 'Silver', 4),
('City', 'Honda', 2021, 3200000.00, 'Blue', 6);

CREATE TABLE Salespersons(
	SalespersonID SERIAL PRIMARY KEY,
	Name VARCHAR (50) NOT NULL,
	Department VARCHAR (50) NOT NULL,
	HireDate DATE NOT NULL
);

INSERT INTO Salespersons (Name, Department, HireDate)
VALUES
('Ali Khan', 'Sales', '2020-03-15'),
('Sara Ahmed', 'Sales', '2021-07-10'),
('Bilal Sheikh', 'Luxury Cars', '2019-11-05'),
('Nida Hassan', 'SUVs', '2022-01-20'),
('Hassan Raza', 'Electric Vehicles', '2023-04-12');

CREATE TABLE Sales(
	SaleID SERIAL PRIMARY KEY,
	CustomerID INT NOT NULL REFERENCES Customers(CustomerID),
	CarID INT NOT NULL REFERENCES Cars(CarID),
	SaleDate DATE NOT NULL,
	SalePrice NUMERIC(12,2) NOT NULL CHECK(SalePrice > 0),
	SalespersonID INT NOT NULL REFERENCES Salespersons(SalespersonID)
);

INSERT INTO Sales (CustomerID, CarID, SaleDate, SalePrice, SalespersonID)
VALUES
(1, 1, '2023-01-15', 4450000.00, 1), 
(2, 2, '2023-02-20', 3750000.00, 2), 
(3, 4, '2023-03-05', 9400000.00, 3), 
(4, 3, '2023-04-10', 14800000.00, 4), 
(5, 5, '2023-05-18', 3150000.00, 5); 

CREATE TABLE ServiceRecords (
	RecordID SERIAL PRIMARY KEY,
	CarID INT NOT NULL REFERENCES Cars(CarID),
	ServiceDate DATE NOT NULL,
	ServiceType VARCHAR(50) NOT NULL,
	Cost NUMERIC(12,2) NOT NULL CHECK(Cost >= 0),
	TechnicianID INT NOT NULL
);

INSERT INTO ServiceRecords (CarID, ServiceDate, ServiceType, Cost, TechnicianID)
VALUES
(1, '2023-06-01', 'Oil Change', 5000.00, 101),
(2, '2023-06-15', 'Tire Replacement', 25000.00, 102),
(3, '2023-07-10', 'Brake Service', 15000.00, 103),
(4, '2023-08-05', 'Battery Replacement', 30000.00, 104),
(5, '2023-09-20', 'Full Inspection', 8000.00, 105);

SELECT COUNT(*) AS TotalCustomers
From Customers;

SELECT AVG(SalePrice) AS AvgSalePrice
FROM Sales;

SELECT MAX(SalePrice) AS MostExpensiveSale
FROM Sales;

SELECT SUM(InventoryCount) AS TotalInventory
FROM Cars;

SELECT MIN(SaleDate) AS EarliestSale,
       MAX(SaleDate) AS MostRecentSale
FROM Sales;

SELECT Brand, COUNT(Model) AS ModelCount
FROM Cars
GROUP BY Brand;

SELECT s.SalespersonID, sp.Name, SUM(s.SalePrice) AS TotalSales
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY s.SalespersonID, sp.Name;

SELECT c.Model, AVG(s.SalePrice) AS AvgSalePrice
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model;

SELECT ServiceType, AVG(Cost) AS AvgCost
FROM ServiceRecords
GROUP BY ServiceType;

SELECT Brand, Color, COUNT(*) AS CarCount
FROM Cars
GROUP BY Brand, Color;

SELECT Brand, COUNT(DISTINCT Model) AS ModelCount
FROM Cars
GROUP BY Brand
HAVING COUNT(DISTINCT Model) > 5;

SELECT c.Model, COUNT(s.SaleID) AS SalesCount
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
HAVING COUNT(s.SaleID) > 10;

SELECT sp.Name, AVG(s.SalePrice) AS AvgSalePrice
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY sp.Name
HAVING AVG(s.SalePrice) > 50000;

SELECT EXTRACT(YEAR FROM SaleDate) AS Year,
       EXTRACT(MONTH FROM SaleDate) AS Month,
       COUNT(*) AS SalesCount
FROM Sales
GROUP BY Year, Month
HAVING COUNT(*) > 20;

SELECT ServiceType, AVG(Cost) AS AvgCost
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500;
