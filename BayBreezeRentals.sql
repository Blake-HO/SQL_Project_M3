-- M3 Script 
-- By: Brett Kay, Blake Heath-O'Donnell, Adam Adegoke
-- December 7th 2026

-- Owner's Questions
-- 1. At least one rental still out (or "What's overdue right now?" returns nothing and proves nothing).
-- 2. At least one genuine repeat customer.
-- 3. At least one piece of equipment whose maintenance costs have outrun its rental earnings.
-- 4. Rentals spread across several months and locations, so "busiest by month" has a real winner.
-- 5. At least one rental with multiple pieces of equipment on it — your bridge table should have something to bridge.
-- Team Questions
-- 6. At least one piece of equipment that has never been rented.
-- 7. Which employee handles the most rentals?
-- 8. Which equipment hasn't been serviced at all or in over a year?
-- 9. For a rented item that's overdue, is that charged by the hour or day? and whats the rate?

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
(2, 'Bay Breeze San Diego', '245 Ocean Blvd, San Diego, CA', '2137472148', 26),
(3, 'Bay Breeze Miami', '810 Collins Ave, Miami, FL', '2137472147', 32);
(4, 'Bay Breeze Honolulu', '250 Waikiki Beach, Honolulu, HI', '8085552151', 0),
(5, 'Bay Breeze Austin', '316 Cedar Ridge Dr, Austin, TX', '5127392851', 0),
(6, 'Bay Breeze Boston', '700 Harbor Point St, Boston, MA', '6174829361', 0),
(7, 'Bay Breeze Milwaukee', '827 Ironwood St, Milwaukee, WI', '4146283957', 0),
(8, 'Bay Breeze Pittsburgh', '2 Steel Mill Ave, Pittsburgh, PA', '4128395716', 0),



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
(102, 'Emily', 'Johnson', '5065551102', 'emily.johnson@gmail.com', '2026-05-13', 4),
(103, 'Michael', 'Brown', '3055551103', 'michael.brown@gmail.com', '2026-03-20', 5),
(104, 'Sophia', 'Williams', '8135551104', 'sophia.williams@gmail.com', '2026-06-10', 9),
(105, 'Daniel', 'Wilson', '2065551105', 'daniel.wilson@gmail.com', '2026-02-18', 2),
(106, 'Olivia', 'Davis', '6175551106', 'olivia.davis@gmail.com', '2026-05-25', 3),
(107, 'James', 'Taylor', '3125551107', 'james.taylor@gmail.com', '2026-07-01', 2),
(108, 'Ava', 'Anderson', '2125551108', 'ava.anderson@gmail.com', '2026-01-12', 1);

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
(202, 1, 'David', 'Thompson', 'd.thompson@gmail.com', '2135551202', '2024-08-10'),
(203, 1, 'Jessica', 'Martin', 'j.martin@gmail.com', '2135551203', '2025-01-15'),
(204, 2, 'Robert', 'Clark', 'r.clark@gmail.com', '6195551204', '2024-06-20'),
(205, 2, 'Amanda', 'Lewis', 'a.lewis@gmail.com', '6195551205', '2025-03-12'),
(206, 2, 'Kevin', 'Walker', 'k.walker@gmail.com', '6195551206', '2025-07-05'),
(207, 3, 'Rachel', 'Hall', 'r.hall@gmail.com', '3055551207', '2024-11-18'),
(208, 3, 'Brian', 'Young', 'b.young@gmail.com', '3055551208', '2025-09-22');

CREATE TABLE EquipmentModel (
    equipModelID INT NOT NULL,
    equipModel VARCHAR(30) NOT NULL,
    equipCategories VARCHAR(20) NOT NULL,
    equipHourlyRate DECIMAL(5, 2) NOT NULL,
		PRIMARY KEY (equipModelID)
);

insert  into `EquipmentModel`(`equipModelID`, `equipModel`, `equipCategories`, `equipHourlyRate`) VALUES
(10, 'Nimbus 2000', 'Kayak', 100.00),
(11, 'Aqua Explorer', 'Kayak', 45.00),
(12, 'Ocean Rider', 'Jet Ski', 120.00),
(13, 'Blue Wave', 'Paddleboard', 30.00),
(14, 'Sea Phantom', 'Jet Ski', 150.00),
(15, 'Coastal Cruiser', 'Boat', 200.00),
(16, 'Wave Runner', 'Paddleboard', 35.00),
(17, 'Storm Chaser', 'Kayak', 55.00);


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
(301, 1, 10, '2024-03-10', 500.00),
(302, 1, 11, '2025-02-14', 20.00),
(303, 1, 12, '2024-06-20', 850.00),
(304, 2, 13, '2025-04-10', 420.00),
(305, 2, 14, '2024-09-15', 1200.00),
(306, 2, 15, '2025-01-25', 650.00),
(307, 3, 16, '2025-07-12', 310.00),
(308, 3, 17, '2026-01-05', 0.00);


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
(402, 2, 204, 102, '2026-04-12 10:15:00'),
(403, 3, 207, 101, '2026-05-20 11:30:00'),
(404, 1, 201, 103, '2026-07-08 09:45:00'),
(405, 2, 205, 104, '2026-09-15 13:20:00'),
(406, 3, 208, 105, '2026-10-03 08:50:00'),
(407, 1, 201, 106, '2026-11-18 14:10:00'),
(408, 2, 206, 107, '2026-12-10 10:00:00');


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
(502, 202, 302, '2026-02-10', 'Replaced damaged paddle and seat', 75.00, 75.00),
(503, 204, 303, '2025-10-01', 'Engine inspection and servicing', 85.00, 85.00),
(504, 205, 304, '2026-07-01', 'Repaired paddleboard fin', 35.00, 35.00),
(505, 206, 305, '2026-08-12', 'Replaced engine filter', 110.00, 110.00),
(506, 207, 306, '2026-09-05', 'Repaired boat steering', 95.00, 95.00),
(507, 208, 307, '2026-10-20', 'Replaced damaged board surface', 45.00, 45.00),
(508, 201, 302, '2026-11-15', 'Replaced damaged seat support', 30.00, 105.00);


CREATE TABLE RentedItem (
    equipmentID INT NOT NULL,
    rentalID INT NOT NULL,
    dateDue datetime NOT NULL,
    damageFee DECIMAL(6, 2) NOT NULL DEFAULT 0,
    overdue INT,
	returnTime datetime,
		PRIMARY KEY (equipmentID, rentalID),
		FOREIGN KEY (equipmentID) REFERENCES Equipment(equipmentID),
		FOREIGN KEY (rentalID) REFERENCES Rentals(rentalID)
);

insert  into `RentedItem`(`equipmentID`, `rentalID`, `dateDue`, `damageFee`, `overdue`, `returnTime`) VALUES
	(301, 401, '2026-08-03 17:00:00', 0.00, 0, NULL),
    (302, 401, '2026-08-03 17:00:00', 0.00, 0, NULL),
    (303, 402, '2026-04-13 17:00:00', 0.00, 0, NULL),
    (304, 403, '2026-05-21 17:00:00', 0.00, 0, '2026-05-21 16:00:00'),
    (305, 404, '2026-07-09 17:00:00', 0.00, 0, '2026-07-09 14:45:00'),
    (306, 405, '2026-09-16 17:00:00', 15.00, 0, '2026-09-16 16:30:00'),
    (307, 406, '2026-10-04 17:00:00', 0.00, 0, '2026-10-04 16:00:00'),
    (301, 407, '2026-11-19 17:00:00', 0.00, 0, '2026-11-19 16:45:00');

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



