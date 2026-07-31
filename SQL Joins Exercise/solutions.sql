-- SQL Joins exercise solutions
-- Run these after loading data.sql and connecting to joins_exercise.

-- 1. Show every owner, including owners who do not own a vehicle.
SELECT *
FROM owners
LEFT JOIN vehicles
  ON owners.id = vehicles.owner_id;

-- 2. Count the vehicles owned by each owner, ordered by first name.
SELECT owners.first_name,
       owners.last_name,
       COUNT(vehicles.id)
FROM owners
JOIN vehicles
  ON owners.id = vehicles.owner_id
GROUP BY owners.id, owners.first_name, owners.last_name
ORDER BY owners.first_name ASC;

-- 3. Show owners with multiple vehicles and an average vehicle price above 10000.
SELECT owners.first_name,
       owners.last_name,
       AVG(vehicles.price)::integer AS average_price,
       COUNT(vehicles.id)
FROM owners
JOIN vehicles
  ON owners.id = vehicles.owner_id
GROUP BY owners.id, owners.first_name, owners.last_name
HAVING COUNT(vehicles.id) > 1
   AND AVG(vehicles.price) > 10000
ORDER BY owners.first_name DESC;
