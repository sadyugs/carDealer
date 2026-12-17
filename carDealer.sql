CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY NOT NULL,
    customer_name VARCHAR(50) NOT NULL,
    driver_license VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE Cars (
    CarID INT PRIMARY KEY NOT NULL,
    make VARCHAR(30) NOT NULL,
    model VARCHAR(30) NOT NULL,
    model_year INT NOT NULL,
    mileage INT NOT NULL,
    asking_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE Salespeople (
    SalespersonID INT PRIMARY KEY NOT NULL,
    salesperson_name VARCHAR(50) NOT NULL
);

CREATE TABLE Test_Drives (
    CustomerID INT NOT NULL,
    CarID INT NOT NULL,
    drive_date DATE NOT NULL,
    PRIMARY KEY (CustomerID, CarID, drive_date),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (CarID) REFERENCES Cars(CarID)
);

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY NOT NULL,
    CustomerID INT NOT NULL,
    CarID INT NOT NULL UNIQUE,
    SalespersonID INT NOT NULL,
    sale_date DATE NOT NULL,
    sale_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (CarID) REFERENCES Cars(CarID),
    FOREIGN KEY (SalespersonID) REFERENCES Salespeople(SalespersonID)
);

INSERT INTO Customers VALUES
(1, 'Yancarlos A.', 'DEMO-NY-001'),
(2, 'Jose peralta', 'DEMO-NY-002'),
(3, 'Some John Doe jaja', 'DEMO-NY-003'),
(4, 'Lebron James', 'DEMO-NY-004');

INSERT INTO Cars VALUES
(1, 'Honda', 'Civic', 2020, 52000, 16800),
(2, 'Toyota', 'Camry', 2021, 43000, 20500),
(3, 'Nissan', 'Sentra', 2019, 68000, 12900),
(4, 'Honda', 'CR-V', 2022, 36000, 24900),
(5, 'Toyota', 'Corolla', 2020, 59000, 15900);

INSERT INTO Salespeople VALUES
(1, 'Kim kardashian'),
(2, 'Lil Wayne'),
(3, 'Kodadak Black'),
(4, 'Lebron James');

INSERT INTO Test_Drives VALUES
(1, 1, '2026-10-02'),
(1, 2, '2026-10-02'),
(2, 2, '2026-10-04'),
(3, 4, '2026-10-06'),
(4, 4, '2026-10-07');

INSERT INTO Sales VALUES
(1, 1, 1, 1, '2026-10-03', 16500),
(2, 2, 2, 2, '2026-10-05', 20000),
(3, 3, 4, 1, '2026-10-08', 24900);


SELECT c.model_year, c.make, c.model, c.asking_price
FROM Cars c
LEFT JOIN Sales s ON c.CarID = s.CarID
WHERE s.SaleID IS NULL
ORDER BY c.asking_price;

SELECT p.salesperson_name, COUNT(s.SaleID) AS cars_sold
FROM Salespeople p
LEFT JOIN Sales s ON p.SalespersonID = s.SalespersonID
GROUP BY p.SalespersonID, p.salesperson_name
ORDER BY cars_sold DESC;

SELECT c.make, c.model, c.asking_price, s.sale_price,
       c.asking_price - s.sale_price AS discount
FROM Cars c
JOIN Sales s ON c.CarID = s.CarID
WHERE s.sale_price < c.asking_price
ORDER BY discount DESC;
