-- Q1: Plants and Energy Sources
SELECT p.plant_id, p.plant_name, p.location, e.source_name
FROM PowerPlants p
JOIN EnergySources e 
ON p.source_id = e.source_id
ORDER BY p.plant_name;


-- Q2: Plant Equipment
SELECT p.plant_name, e.equipment_name, e.installation_date, e.status
FROM PowerPlants p
JOIN Equipment e 
ON p.plant_id = e.plant_id
ORDER BY p.plant_name, e.equipment_name;


-- Q3: Total Energy Production
SELECT p.plant_name, SUM(ep.energy_kwh) AS total_energy_kwh
FROM PowerPlants p
JOIN EnergyProduction ep 
ON p.plant_id = ep.plant_id
GROUP BY p.plant_id, p.plant_name
ORDER BY total_energy_kwh DESC;


-- Q4: Average Energy Production
SELECT p.plant_name, AVG(ep.energy_kwh) AS average_energy_kwh
FROM PowerPlants p
JOIN EnergyProduction ep 
ON p.plant_id = ep.plant_id
GROUP BY p.plant_id, p.plant_name
ORDER BY average_energy_kwh DESC;


-- Q5: Employee Count
SELECT p.plant_name, COUNT(e.employee_id) AS employee_count
FROM PowerPlants p
JOIN Employees e 
ON p.plant_id = e.plant_id
GROUP BY p.plant_id, p.plant_name
ORDER BY employee_count DESC;


-- Q6: Maintenance Cost
SELECT p.plant_name, SUM(m.cost) AS total_maintenance_cost
FROM PowerPlants p
JOIN Equipment e 
ON p.plant_id = e.plant_id
JOIN Maintenance m 
ON e.equipment_id = m.equipment_id
GROUP BY p.plant_id, p.plant_name
ORDER BY total_maintenance_cost DESC;


-- Q7: Employee Salaries
SELECT first_name, last_name, position, salary
FROM Employees
ORDER BY salary DESC;


-- Q8: Maintenance Details
SELECT m.maintenance_id, m.maintenance_date, m.description, m.cost, e.equipment_name, emp.first_name, emp.last_name
FROM Maintenance m
JOIN Equipment e 
ON m.equipment_id = e.equipment_id
JOIN Employees emp 
ON m.employee_id = emp.employee_id
ORDER BY m.maintenance_date DESC;
