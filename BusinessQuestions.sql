-- 8 queries about the database
-- By Blake Heath-O'Donnell, Brett Kay, Adam Adegoke

-- Q.1
SELECT em.equipModel AS "Equipment Name", e.totalEarned AS "Total Earnings"
FROM equipment e INNER JOIN equipmentmodel em ON (e.equipModelID = em.equipModelID)
WHERE (SELECT MAX(totalEarned)
		FROM equipment)
ORDER BY totalEarned DESC;

-- Q.2
SELECT customerID, cusFirstName AS "First Name", cusLastName AS "Last Name", COUNT(customerID) AS "Number of Visits"
FROM rentals INNER JOIN customers c USING(customerID)
GROUP BY customerID
HAVING COUNT(customerID) > 1;

-- Q.3
SELECT equipmentID, rentalID, overdue
FROM renteditem
ORDER BY overdue DESC;

-- Q.4
SELECT locationID, locaName AS "Location Name", COUNT(r.rentalID) AS "Total Visits", MONTH(r.rentTime)
FROM locations l INNER JOIN rentals r USING(locationID)
GROUP BY rentalID
HAVING COUNT(rentTime)
ORDER BY MONTH(r.rentTime);


-- Q.5
SELECT equipmentID, totalEarned, SUM(m.totalCost)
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
HAVING COUNT(m.employeeID)
ORDER BY COUNT(m.employeeID) DESC;

-- Q.8
SELECT equipmentID, em.equipModel, m.totalCost
FROM equipment e INNER JOIN equipmentmodel em USING(equipModelID)
INNER JOIN maintenance m USING(equipmentID)
WHERE totalCost = 0;
