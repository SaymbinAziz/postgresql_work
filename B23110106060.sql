
-- Customers table
CREATE TABLE Customers (
    CustomerID SERIAL PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);

-- Cars table
CREATE TABLE Cars (
    CarID SERIAL PRIMARY KEY,
    Model VARCHAR(100),
    Brand VARCHAR(50),
    Year INT,
    Price NUMERIC(10,2),
    Color VARCHAR(30),
    InventoryCount INT
);

-- Salespersons table
CREATE TABLE Salespersons (
    SalespersonID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(50),
    HireDate DATE
);

-- Sales table
CREATE TABLE Sales (
    SaleID SERIAL PRIMARY KEY,
    CustomerID INT REFERENCES Customers(CustomerID),
    CarID INT REFERENCES Cars(CarID),
    SaleDate DATE,
    SalePrice NUMERIC(10,2),
    SalespersonID INT REFERENCES Salespersons(SalespersonID)
);

-- Service records table
CREATE TABLE ServiceRecords (
    RecordID SERIAL PRIMARY KEY,
    CarID INT REFERENCES Cars(CarID),
    ServiceDate DATE,
    ServiceType VARCHAR(50),
    Cost NUMERIC(10,2),
    TechnicianID INT
);

-- Customers
INSERT INTO Customers (CustomerName, City, State, JoinDate) VALUES
('Ali Khan Tareen', 'Karachi', 'Sindh', '2021-01-10'),
('Sara Malik', 'Lahore', 'Punjab', '2021-03-15'),
('Ahmed Raza Mir', 'Islamabad', 'ICT', '2022-05-20'),
('Huma Qureshi', 'Karachi', 'Sindh', '2023-02-01'),
('Bilal Ghufran', 'Faisalabad', 'Punjab', '2024-01-05'),
('Nida Yasir', 'Multan', 'Punjab', '2023-06-18'),
('Umer Bin Abdul Aziz ', 'Peshawar', 'KPK', '2023-08-20'),
('Zainab Shafi', 'Quetta', 'Balochistan', '2024-02-15');

-- Cars
INSERT INTO Cars (Model, Brand, Year, Price, Color, InventoryCount) VALUES
('Civic', 'Honda', 2023, 50000, 'White', 3),
('Accord', 'Honda', 2024, 55000, 'Black', 5),
('City', 'Honda', 2022, 30000, 'Blue', 4),
('CR-V', 'Honda', 2024, 60000, 'Red', 2),
('Fit', 'Honda', 2021, 25000, 'Silver', 1),
('Vezel', 'Honda', 2023, 45000, 'Green', 2),

('Corolla', 'Toyota', 2023, 40000, 'Silver', 4),
('Pruis', 'Toyota', 2024, 60000, 'White', 2),
('Yaris', 'Toyota', 2022, 30000, 'Blue', 3),
('Hilux', 'Toyota', 2023, 50000, 'Black', 2),
('Fortuner', 'Toyota', 2024, 80000, 'Red', 1),

('Model S', 'Tesla', 2024, 90000, 'Red', 1),
('Model 3', 'Tesla', 2023, 70000, 'Blue', 2),

('Alto', 'Suzuki', 2022, 15000, 'White', 7),
('Swift', 'Suzuki', 2023, 20000, 'Black', 6),
('Jimmy', 'Suzuki', 2024, 30000, 'Green', 4),
('Cultus', 'Suzuki', 2022, 18000, 'Red', 5),
('Every', 'Suzuki', 2021, 12000, 'Silver', 3);

-- Salespersons
INSERT INTO Salespersons (Name, Department, HireDate) VALUES
('Humayun Saeed', 'Sales', '2020-02-15'),
('Shagufta Ejaz', 'Sales', '2019-08-10'),
('Asif Ghafoor', 'Luxury Sales', '2021-06-25');

-- Sales (Civic 15 times in one month for HAVING queries)
INSERT INTO Sales (CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES
(1, 1, '2023-09-01', 50000, 1),
(2, 1, '2023-09-02', 50200, 2),
(3, 1, '2023-09-03', 50400, 3),
(4, 1, '2023-09-04', 50600, 1),
(5, 1, '2023-09-05', 50800, 2),
(6, 1, '2023-09-06', 51000, 3),
(7, 1, '2023-09-07', 51200, 1),
(8, 1, '2023-09-08', 51400, 2),
(1, 1, '2023-09-09', 51600, 3),
(2, 1, '2023-09-10', 51800, 1),
(3, 1, '2023-09-11', 52000, 2),
(4, 1, '2023-09-12', 52200, 3),
(5, 1, '2023-09-13', 52400, 1),
(6, 1, '2023-09-14', 52600, 2),
(7, 1, '2023-09-15', 52800, 3),

-- Other sales
(1, 2, '2023-03-15', 55000, 1),
(2, 3, '2023-04-20', 40000, 2),
(3, 4, '2023-05-25', 60000, 2),
(4, 5, '2023-06-10', 90000, 3),
(5, 6, '2023-07-15', 70000, 3),
(6, 7, '2023-12-20', 15000, 2),
(7, 8, '2024-01-10', 20000, 2),
(8, 9, '2024-02-01', 30000, 2);

-- Service records (some > 500 avg)
INSERT INTO ServiceRecords (CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1, '2023-03-01', 'Oil Change', 200, 101),
(2, '2023-04-05', 'Tire Rotation', 150, 102),
(3, '2023-05-10', 'Engine Repair', 800, 103),
(4, '2023-06-12', 'Battery Replacement', 600, 104),
(5, '2023-07-18', 'Software Update', 300, 105),
(6, '2023-08-20', 'Oil Change', 220, 101),
(7, '2023-09-22', 'Engine Repair', 900, 103),
(8, '2023-10-10', 'Brake Replacement', 550, 106),
(9, '2023-11-15', 'Tire Rotation', 180, 102),
(10, '2023-12-25', 'Engine Repair', 1200, 103);

-- ===============================
-- Part 1
-- ===============================
SELECT COUNT(*) FROM Customers;
SELECT AVG(SalePrice) FROM Sales;
SELECT MAX(SalePrice) FROM Sales;
SELECT SUM(InventoryCount) FROM Cars;
SELECT MIN(SaleDate), MAX(SaleDate) FROM Sales;

-- ===============================
-- Part 2
-- ===============================
SELECT Brand, COUNT(DISTINCT Model)
FROM Cars
GROUP BY Brand;

SELECT sp.Name, SUM(s.SalePrice)
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY sp.Name;

SELECT c.Model, AVG(s.SalePrice)
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model;

SELECT ServiceType, AVG(Cost)
FROM ServiceRecords
GROUP BY ServiceType;

SELECT Brand, Color, COUNT(*)
FROM Cars
GROUP BY Brand, Color;

-- ===============================
-- Part 3
-- ===============================
SELECT Brand, COUNT(DISTINCT Model)
FROM Cars
GROUP BY Brand
HAVING COUNT(DISTINCT Model) > 5;

SELECT c.Model, COUNT(*)
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
HAVING COUNT(*) > 10;

SELECT sp.Name, AVG(s.SalePrice)
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY sp.Name
HAVING AVG(SalePrice) > 50000;

SELECT TO_CHAR(SaleDate, 'YYYY-MM'), COUNT(*)
FROM Sales
GROUP BY TO_CHAR(SaleDate, 'YYYY-MM')
HAVING COUNT(*) > 20;

SELECT ServiceType, AVG(Cost)
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500;

