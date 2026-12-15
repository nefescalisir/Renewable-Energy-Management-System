-- Q1: Plants with a larger capacity than Kyrenia Wind Farm (single-row subquery)
-- Functions: UPPER (string), ROUND (numeric), CURRENT_DATE - date

SELECT UPPER(plant_name)                                AS plant,
       location,
       ROUND(capacity_kw / 1000, 1)                     AS capacity_mw,
       ROUND((CURRENT_DATE - opening_date) / 365.0, 1)  AS age_years
FROM   powerplants
WHERE  capacity_kw > (SELECT capacity_kw
                      FROM   powerplants
                      WHERE  plant_name = 'Kyrenia Wind Farm')
ORDER BY capacity_kw DESC;

-- Q2: Employees earning above the average salary (AVG in subquery)
-- Functions: CONCAT, INITCAP (string), AVG (group)

SELECT employee_id,
       CONCAT(first_name, ' ', last_name) AS full_name,
       INITCAP(position)                  AS position,
       salary
FROM   employees 
WHERE  salary > (SELECT AVG(salary)
                 FROM employees)
ORDER BY salary DESC;

-- Q3: Power plants whose average production is above the overall average (HAVING with subquery)
-- Functions: UPPER (string), COUNT, SUM, AVG, ROUND (numeric)

SELECT UPPER(p.plant_name)                AS plant,
       COUNT(*)                           AS records,
       SUM(e.energy_kwh)                  AS total_kwh,
       ROUND(AVG(e.energy_kwh), 1)        AS avg_kwh
FROM   energyproduction e
JOIN   powerplants p ON p.plant_id = e.plant_id
GROUP BY p.plant_id, p.plant_name
HAVING AVG(e.energy_kwh) > (SELECT AVG(energy_kwh)
                            FROM   energyproduction)
ORDER BY avg_kwh DESC;

-- Q4: Employees working at wind power plants (nested IN)
-- Functions: SUBSTR, CONCAT (string), TRUNC (numeric)

SELECT employee_id,
       plant_id,
       CONCAT(SUBSTR(first_name, 1, 1), '. ', last_name) AS employee,
       position,
       TRUNC(salary / 1000)                              AS salary_k
FROM   employees
WHERE  plant_id IN (SELECT plant_id
                    FROM   powerplants
                    WHERE  source_id IN (SELECT source_id
                                         FROM   energysources
                                         WHERE  source_name = 'Wind'))
ORDER BY plant_id, salary DESC;

-- Q5: Maintenance jobs (not in December) that cost more than ANY December maintenance job
-- Functions: TO_CHAR (date / conversion), CASE (advanced), TRUNC (numeric), CURRENT_DATE - date

SELECT maintenance_id,
       equipment_id,
       TO_CHAR(maintenance_date, 'DD-Mon-YYYY') AS maintenance_day,
       cost,
       CASE TRUNC(cost / 5000)
            WHEN 0 THEN 'Low'
            WHEN 1 THEN 'Medium'
            ELSE        'High'
       END                                      AS cost_level,
       CURRENT_DATE - maintenance_date          AS days_ago
FROM   maintenance
WHERE  cost > ANY (SELECT cost
                   FROM   maintenance
                   WHERE  TO_CHAR(maintenance_date, 'MM') = '12')
AND    TO_CHAR(maintenance_date, 'MM') <> '12'
ORDER BY cost DESC;

-- Q6: Maintenance jobs that cost more than ALL October maintenance jobs (ALL)
-- Functions: TO_CHAR , ROUND (numeric)

SELECT maintenance_id,
       equipment_id,
       TO_CHAR(maintenance_date, 'DD-Mon-YYYY') AS maintenance_day,
       cost,
       ROUND(cost / 1000, 1)                    AS cost_k
FROM   maintenance
WHERE  cost > ALL (SELECT cost
                   FROM   maintenance
                   WHERE  TO_CHAR(maintenance_date, 'MM') = '10')
ORDER BY cost DESC;

-- Q7: Equipment that has never been maintained (NOT IN)
-- Functions: LOWER (string), COALESCE (advanced), TO_CHAR, CURRENT_DATE - date, ROUND (numeric)

SELECT equipment_id,
       plant_id,
       equipment_name,
       LOWER(COALESCE(status, 'unknown'))            AS status,
       TO_CHAR(installation_date, 'DD-Mon-YYYY')     AS installed,
       ROUND((CURRENT_DATE - installation_date) / 365.0, 1) AS age_years
FROM   equipment
WHERE  equipment_id NOT IN (SELECT equipment_id
                            FROM   maintenance
                            WHERE  equipment_id IS NOT NULL)
ORDER BY installation_date;

