-- 8 queries about the database
-- By Blake Heath-O'Donnell, Brett Kay, Adam Adegoke

-- Q.1
SELECT em.equipModel AS "Equipment Name", equipCategories, e.totalEarned AS "Total Earnings"
FROM equipment e INNER JOIN equipmentmodel em ON (e.equipModelID = em.equipModelID)
ORDER BY totalEarned DESC;

-- Q.2
SELECT customerID, cusFirstName AS "First Name", cusLastName AS "Last Name", COUNT(r.customerID) AS "Number of Visits"
FROM rentals r INNER JOIN customers c USING(customerID)
GROUP BY customerID
HAVING COUNT(customerID) > 1;

-- Q.3
SELECT equipmentID, rentalID, dateDue AS "Due Date", returnTime AS "Time of Return"
FROM renteditem
WHERE dateDue < returnTime;

-- Q.4
SELECT l.locationID, l.locaName AS "Location Name", COUNT(rentalID) AS "Total Visits", MONTHNAME(rentTime) AS "Month"
FROM rentals r INNER JOIN locations l USING(locationID)
GROUP BY MONTHNAME(rentTime), locationID
HAVING COUNT(MONTH(rentTime)) > 1
ORDER BY COUNT(rentalID) DESC;
-- 

-- Q.5
SELECT equipmentID, totalEarned, SUM(m.totalCost) AS "Total Cost"
FROM equipment e INNER JOIN maintenance m USING(equipmentID)
GROUP BY equipmentID
HAVING totalEarned < SUM(m.totalCost);

-- Q.6
SELECT equipmentID, em.equipModel, totalEarned
FROM equipment e INNER JOIN equipmentmodel em USING(equipModelID)
WHERE totalEarned = 0;

-- Q.7
SELECT employeeID, empFirstName, empLastName, COUNT(m.employeeID) AS "Total maintenance done"
FROM employees INNER JOIN maintenance m USING(employeeID)
GROUP BY employeeID
ORDER BY COUNT(m.employeeID) DESC;

-- Q.8
SELECT equipmentID, em.equipModel, m.totalCost
FROM equipment e INNER JOIN equipmentmodel em USING(equipModelID)
LEFT JOIN maintenance m USING(equipmentID)
WHERE totalCost IS NULL;
