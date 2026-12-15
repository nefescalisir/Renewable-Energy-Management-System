
-- 1. EnergySources
INSERT INTO energysources (source_id, source_name, description) VALUES (1, 'Solar', 'Energy generated from sunlight');
INSERT INTO energysources (source_id, source_name, description) VALUES (2, 'Wind', 'Energy generated from wind turbines');
INSERT INTO energysources (source_id, source_name, description) VALUES (3, 'Hydroelectric', 'Energy generated from flowing water');
INSERT INTO energysources (source_id, source_name, description) VALUES (4, 'Geothermal', 'Energy generated from underground heat');
INSERT INTO energysources (source_id, source_name, description) VALUES (5, 'Biomass', 'Energy generated from organic materials');

-- 2. PowerPlants
INSERT INTO powerplants (plant_id, source_id, plant_name, location, capacity_kw, opening_date) VALUES (1, 1, 'Nicosia Solar Plant', 'Nicosia', 5000.00, '2020-05-12');
INSERT INTO powerplants (plant_id, source_id, plant_name, location, capacity_kw, opening_date) VALUES (2, 1, 'Famagusta Solar Plant', 'Famagusta', 3500.00, '2021-06-18');
INSERT INTO powerplants (plant_id, source_id, plant_name, location, capacity_kw, opening_date) VALUES (3, 2, 'Kyrenia Wind Farm', 'Kyrenia', 8000.00, '2019-03-10');
INSERT INTO powerplants (plant_id, source_id, plant_name, location, capacity_kw, opening_date) VALUES (4, 2, 'Karpaz Wind Farm', 'Karpaz', 6500.00, '2022-08-15');
INSERT INTO powerplants (plant_id, source_id, plant_name, location, capacity_kw, opening_date) VALUES (5, 3, 'Artvin Hydro Plant', 'Artvin', 15000.00, '2018-04-20');
INSERT INTO powerplants (plant_id, source_id, plant_name, location, capacity_kw, opening_date) VALUES (6, 3, 'Trabzon Hydro Plant', 'Trabzon', 12000.00, '2019-09-11');
INSERT INTO powerplants (plant_id, source_id, plant_name, location, capacity_kw, opening_date) VALUES (7, 4, 'Denizli Geothermal Plant', 'Denizli', 9000.00, '2020-07-25');
INSERT INTO powerplants (plant_id, source_id, plant_name, location, capacity_kw, opening_date) VALUES (8, 4, 'Aydin Geothermal Plant', 'Aydin', 7500.00, '2021-11-08');
INSERT INTO powerplants (plant_id, source_id, plant_name, location, capacity_kw, opening_date) VALUES (9, 5, 'Bursa Biomass Plant', 'Bursa', 4000.00, '2022-02-14');
INSERT INTO powerplants (plant_id, source_id, plant_name, location, capacity_kw, opening_date) VALUES (10, 5, 'Izmir Biomass Plant', 'Izmir', 4500.00, '2023-01-19');

-- 3. Employees
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (1, 1, 'Ahmet', 'Yilmaz', 'Electrical Engineer', 45000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (2, 1, 'Mehmet', 'Kaya', 'Maintenance Technician', 32000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (3, 2, 'Elif', 'Demir', 'Energy Engineer', 42000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (4, 2, 'Burak', 'Celik', 'Maintenance Technician', 31000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (5, 3, 'Can', 'Arslan', 'Mechanical Engineer', 48000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (6, 3, 'Mert', 'Aydin', 'Wind Turbine Technician', 35000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (7, 4, 'Zeynep', 'Koc', 'Plant Manager', 55000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (8, 4, 'Emre', 'Sahin', 'Maintenance Technician', 33000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (9, 5, 'Ali', 'Ozturk', 'Mechanical Engineer', 47000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (10, 5, 'Deniz', 'Yildiz', 'Hydro Technician', 36000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (11, 6, 'Kerem', 'Aksoy', 'Electrical Engineer', 46000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (12, 6, 'Selin', 'Kurt', 'Maintenance Technician', 34000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (13, 7, 'Eren', 'Dogan', 'Geothermal Engineer', 49000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (14, 7, 'Onur', 'Aslan', 'Maintenance Technician', 35000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (15, 8, 'Ece', 'Polat', 'Plant Manager', 58000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (16, 8, 'Berk', 'Acar', 'Maintenance Technician', 34000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (17, 9, 'Hakan', 'Kilic', 'Energy Engineer', 43000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (18, 9, 'Umut', 'Keskin', 'Biomass Technician', 32000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (19, 10, 'Arda', 'Kaplan', 'Electrical Engineer', 44000.00);
INSERT INTO employees (employee_id, plant_id, first_name, last_name, position, salary) VALUES (20, 10, 'Cem', 'Tekin', 'Maintenance Technician', 33000.00);

-- 4. Equipment
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (1, 1, 'Solar Panel Unit 1', '2020-05-15', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (2, 1, 'Solar Inverter 1', '2020-05-20', 'Maintenance');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (3, 2, 'Solar Panel Unit 2', '2021-06-20', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (4, 2, 'Solar Inverter 2', '2021-06-25', 'Faulty');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (5, 3, 'Wind Turbine 1', '2019-03-15', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (6, 3, 'Wind Generator 1', '2019-03-20', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (7, 4, 'Wind Turbine 2', '2022-08-20', 'Maintenance');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (8, 4, 'Wind Generator 2', '2022-08-25', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (9, 5, 'Hydro Turbine 1', '2018-04-25', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (10, 5, 'Hydro Generator 1', '2018-05-01', 'Faulty');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (11, 6, 'Hydro Turbine 2', '2019-09-15', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (12, 6, 'Hydro Generator 2', '2019-09-20', 'Inactive');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (13, 7, 'Geothermal Pump 1', '2020-07-28', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (14, 7, 'Heat Exchanger 1', '2020-08-01', 'Maintenance');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (15, 8, 'Geothermal Pump 2', '2021-11-12', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (16, 8, 'Heat Exchanger 2', '2021-11-15', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (17, 9, 'Biomass Boiler 1', '2022-02-18', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (18, 9, 'Biomass Generator 1', '2022-02-22', 'Faulty');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (19, 10, 'Biomass Boiler 2', '2023-01-22', 'Active');
INSERT INTO equipment (equipment_id, plant_id, equipment_name, installation_date, status) VALUES (20, 10, 'Biomass Generator 2', '2023-01-25', 'Inactive');

-- 5. EnergyProduction
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (1, 1, '2026-12-01', 24500.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (2, 1, '2026-12-02', 23100.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (3, 1, '2026-12-03', 26800.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (4, 1, '2026-12-04', 25200.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (5, 1, '2026-12-05', 21900.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (6, 2, '2026-12-01', 17500.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (7, 2, '2026-12-02', 16800.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (8, 2, '2026-12-03', 19200.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (9, 2, '2026-12-04', 18100.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (10, 2, '2026-12-05', 15900.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (11, 3, '2026-12-01', 62000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (12, 3, '2026-12-02', 58000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (13, 3, '2026-12-03', 71000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (14, 3, '2026-12-04', 65000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (15, 3, '2026-12-05', 54000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (16, 4, '2026-12-01', 48000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (17, 4, '2026-12-02', 52000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (18, 4, '2026-12-03', 49000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (19, 4, '2026-12-04', 56000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (20, 4, '2026-12-05', 45000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (21, 5, '2026-12-01', 185000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (22, 5, '2026-12-02', 192000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (23, 5, '2026-12-03', 178000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (24, 5, '2026-12-04', 201000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (25, 5, '2026-12-05', 189000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (26, 6, '2026-12-01', 145000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (27, 6, '2026-12-02', 152000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (28, 6, '2026-12-03', 138000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (29, 6, '2026-12-04', 160000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (30, 6, '2026-12-05', 149000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (31, 7, '2026-12-01', 180000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (32, 7, '2026-12-02', 182000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (33, 7, '2026-12-03', 179000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (34, 7, '2026-12-04', 185000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (35, 7, '2026-12-05', 181000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (36, 8, '2026-12-01', 145000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (37, 8, '2026-12-02', 148000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (38, 8, '2026-12-03', 143000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (39, 8, '2026-12-04', 150000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (40, 8, '2026-12-05', 147000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (41, 9, '2026-12-01', 68000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (42, 9, '2026-12-02', 71000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (43, 9, '2026-12-03', 65000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (44, 9, '2026-12-04', 73000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (45, 9, '2026-12-05', 69000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (46, 10, '2026-12-01', 78000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (47, 10, '2026-12-02', 81000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (48, 10, '2026-12-03', 76000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (49, 10, '2026-12-04', 83000.00);
INSERT INTO energyproduction (production_id, plant_id, production_date, energy_kwh) VALUES (50, 10, '2026-12-05', 79000.00);

-- 6. Maintenance
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (1, 1, 2, '2026-10-05', 2500.00, 'Solar panel cleaning');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (2, 2, 2, '2026-12-03', 4800.00, 'Inverter maintenance');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (3, 3, 4, '2026-11-10', 1800.00, 'Solar panel inspection');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (4, 4, 4, '2026-12-04', 7500.00, 'Inverter fault inspection');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (5, 5, 6, '2026-10-15', 12000.00, 'Wind turbine blade inspection');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (6, 6, 6, '2026-11-18', 8500.00, 'Generator maintenance');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (7, 7, 8, '2026-12-02', 15000.00, 'Turbine bearing maintenance');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (8, 9, 10, '2026-10-20', 9500.00, 'Hydro turbine inspection');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (9, 10, 10, '2026-12-05', 18000.00, 'Generator fault diagnosis');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (10, 11, 12, '2026-11-12', 11000.00, 'Turbine maintenance');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (11, 13, 14, '2026-11-15', 6500.00, 'Pump inspection');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (12, 14, 14, '2026-12-04', 8200.00, 'Heat exchanger maintenance');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (13, 16, 16, '2026-11-25', 5400.00, 'Heat exchanger cleaning');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (14, 18, 18, '2026-12-05', 13500.00, 'Generator fault inspection');
INSERT INTO maintenance (maintenance_id, equipment_id, employee_id, maintenance_date, cost, description) VALUES (15, 20, 20, '2026-11-28', 9200.00, 'Generator safety inspection');

INSERT INTO employees
(employee_id, plant_id, first_name, last_name, position, salary)
VALUES
(21, 1, 'Ali', 'Kaya', 'Energy Engineer', 40000)
RETURNING *;

UPDATE employees
SET salary = 45000
WHERE employee_id = 21
RETURNING *;

DELETE FROM employees
WHERE employee_id = 21
  AND first_name = 'Ali'
  AND last_name = 'Kaya'
RETURNING *;

SELECT * FROM employees
WHERE employee_id = 21;

COMMIT;

SELECT 'energysources' AS table_name, COUNT(*) AS record_count FROM energysources
UNION ALL
SELECT 'powerplants', COUNT(*) FROM powerplants
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'equipment', COUNT(*) FROM equipment
UNION ALL
SELECT 'energyproduction', COUNT(*) FROM energyproduction
UNION ALL
SELECT 'maintenance', COUNT(*) FROM maintenance;

SELECT * FROM energysources ORDER BY source_id;
SELECT * FROM powerplants ORDER BY plant_id;
SELECT * FROM employees ORDER BY employee_id;
SELECT * FROM equipment ORDER BY equipment_id;
SELECT * FROM energyproduction ORDER BY production_id;
SELECT * FROM maintenance ORDER BY maintenance_id;

SELECT * FROM energyproduction ORDER BY production_id LIMIT 20;
SELECT * FROM energyproduction ORDER BY production_id LIMIT 20 OFFSET 20;
SELECT * FROM energyproduction ORDER BY production_id LIMIT 10 OFFSET 40;
