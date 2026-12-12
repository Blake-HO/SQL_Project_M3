-- M3 Script 
-- By: Brett Kay, Blake Heath-Odonnell, Adam Adegoke
-- December 7th 2026

-- Owner's Questions
-- 1. At least one rental still out (or "What's overdue right now?" returns nothing and proves nothing).
-- 2. At least one genuine repeat customer.
-- 3. At least one piece of equipment whose maintenance costs have outrun its rental earnings.
-- 4. Rentals spread across several months and locations, so "busiest by month" has a real winner.
-- 5. At least one rental with multiple pieces of equipment on it — your bridge table should have something to bridge.
-- Team Questions
-- 6. At least one piece of equipment that has never been rented.
-- 7. 
-- 8. 

DROP DATABASE IF EXISTS BrettBlakeAdam;
CREATE DATABASE BrettBlakeAdam;
USE BrettBlakeAdam;

-- Remove all old tables (child tables first)
DROP TABLE IF EXISTS RentedItem;
DROP TABLE IF EXISTS Maintenance;
DROP TABLE IF EXISTS Rentals;
DROP TABLE IF EXISTS Equipment;
DROP TABLE IF EXISTS EquipmentModel;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Locations;

CREATE TABLE Locations (
    locationID INT NOT NULL,
    locaName VARCHAR(30) NOT NULL,
    locaAddress VARCHAR(100) NOT NULL,
    locaPhone VARCHAR(10) NOT NULL,
    totalCustomers INT NOT NULL DEFAULT 0,
		PRIMARY KEY (locationID)
);

insert  into `Locations`(`locationID`, `locaName`, `locaAddress`, `locaPhone`, `totalCustomers`) VALUES
(1, 'Bay Breeze Los Angeles', '1247 Maple Ave, Los Angeles, CA', '2137472148', 25),


CREATE TABLE Customers (
    customerID INT NOT NULL,
    cusFirstName VARCHAR(30) NOT NULL,
    cusLastName VARCHAR(30) NOT NULL,
    cusPhone VARCHAR(10) NOT NULL,
    cusEmail VARCHAR(60) UNIQUE,
    cusWaiver DATE NOT NULL,
    totalRented INT NOT NULL DEFAULT 0,
		PRIMARY KEY (customerID)
);

insert  into `Customers`(`customerID`, `cusFirstName`, `cusLastName`, `cusPhone`, `cusEmail`, `cusWaiver`, `totalRented`) VALUES
(101, 'Chad', 'Miller', '5065551101', 'Chad.miller@gmail.com', '2026-05-12', 4),


CREATE TABLE Employees (
    employeeID INT NOT NULL,
    locationID INT NOT NULL,
    empFirstName VARCHAR(30) NOT NULL,
    empLastName VARCHAR(30) NOT NULL,
    empEmail VARCHAR(60) NOT NULL,
    empPhone VARCHAR(10) NOT NULL,
    empHireDate DATE NOT NULL,
		PRIMARY KEY (employeeID),
		FOREIGN KEY (locationID) REFERENCES Locations(locationID)
);

insert  into `Employees`(`employeeID`, `locationID`, `empFirstName`, `empLastName`, `empEmail`, `empPhone`, `empHireDate`) VALUES
(201, 1, 'Sarah', 'Crawford', 'S.Crawford@gmail.com', '2134860069', '2024-04-15'),

CREATE TABLE EquipmentModel (
    equipModelID INT NOT NULL,
    equipModel VARCHAR(30) NOT NULL,
    equipCategories VARCHAR(20) NOT NULL,
    equipHourlyRate DECIMAL(5, 2) NOT NULL,
		PRIMARY KEY (equipModelID)
);

insert  into `EquipmentModel`(`equipModelID`, `equipModel`, `equipCategories`, `equipHourlyRate`) VALUES
(10, 'Nimbus 2000', 'Kayak', 100.00);


CREATE TABLE Equipment (
    equipmentID INT NOT NULL,
    locationID INT NOT NULL,
    equipModelID INT NOT NULL,
    equipBuyDate DATE NOT NULL,
    totalEarned DECIMAL(10, 2) NOT NULL DEFAULT 0,
		PRIMARY KEY (equipmentID),
		FOREIGN KEY (locationID) REFERENCES Locations(locationID),
		FOREIGN KEY (equipModelID) REFERENCES EquipmentModel(equipModelID)
);

insert  into `Equipment`(`equipmentID`, `locationID`, `equipModelID`, `equipBuyDate`, `totalEarned`) VALUES
(301, 1, 10, '2024-03-10', 500.00);


CREATE TABLE Rentals (
    rentalID INT NOT NULL,
    locationID INT NOT NULL,
    employeeID INT,
    customerID INT NOT NULL,
    rentTime DATETIME NOT NULL,
		PRIMARY KEY (rentalID),
		FOREIGN KEY (locationID) REFERENCES Locations(locationID),
		FOREIGN KEY (employeeID) REFERENCES Employees(employeeID),
		FOREIGN KEY (customerID) REFERENCES Customers(customerID)
);

insert  into `Rentals`(`rentalID`, `locationID`, `employeeID`, `customerID`, `rentTime`) VALUES
(401, 1, 201, 101, '2026-08-01 09:35:00'),


CREATE TABLE Maintenance (
    maintenanceID INT NOT NULL,
    employeeID INT,
    equipmentID INT NOT NULL,
    maintDate DATE NOT NULL,
    maintDescription VARCHAR(100) NOT NULL,
    maintCost DECIMAL(6, 2),
    totalCost DECIMAL(10, 2) NOT NULL DEFAULT 0,
		PRIMARY KEY (maintenanceID),
		FOREIGN KEY (employeeID) REFERENCES Employees(employeeID),
		FOREIGN KEY (equipmentID) REFERENCES Equipment(equipmentID)
);

insert  into `Maintenance`(`maintenanceID`, `employeeID`, `equipmentID`, `maintDate`, `maintDescription`, `maintCost`, `totalCost`) VALUES
(501, 201, 301, '2026-06-15', 'Replaced seat straps', 29.50, 29.50),


CREATE TABLE RentedItem (
    equipmentID INT NOT NULL,
    rentalID INT NOT NULL,
    dateDue DATE NOT NULL,
    damageFee DECIMAL(6, 2) NOT NULL DEFAULT 0,
    overdue INT,
		PRIMARY KEY (equipmentID, rentalID),
		FOREIGN KEY (equipmentID) REFERENCES Equipment(equipmentID),
		FOREIGN KEY (rentalID) REFERENCES Rentals(rentalID)
);

insert  into `RentedItem`(`equipmentID`, `rentalID`, `dateDue`, `damageFee`, `overdue`) VALUES
(301, 401, '2026-08-03', 0.00, 0),

-- Count: 8 locations
SELECT COUNT(*) FROM Locations;

-- Count: 8 customers
SELECT COUNT(*) FROM Customers;

-- Count: 8 employees
SELECT COUNT(*) FROM Employees;

-- Count: 8 equipment models
SELECT COUNT(*) FROM EquipmentModel;

-- Count: 8 pieces of equipment
SELECT COUNT(*) FROM Equipment;

-- Count: 8 rentals
SELECT COUNT(*) FROM Rentals;

-- Count: 8 maintenance records
SELECT COUNT(*) FROM Maintenance;

-- Count: 8 rented items
SELECT COUNT(*) FROM RentedItem;

COMMIT;