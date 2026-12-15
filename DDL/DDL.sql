-- 1. EnergySources (Parent Table)
CREATE TABLE energysources (
    source_id INT PRIMARY KEY,
    source_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

-- 2. PowerPlants (References EnergySources)
CREATE TABLE powerplants (
    plant_id INT PRIMARY KEY,
    source_id INT NOT NULL,
    plant_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    capacity_kw NUMERIC(10, 2) CHECK (capacity_kw > 0),
    opening_date DATE,
    CONSTRAINT fk_powerplants_source FOREIGN KEY (source_id) REFERENCES energysources(source_id)
);

-- 3. Employees (References PowerPlants)
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    plant_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
    CONSTRAINT fk_employees_plant FOREIGN KEY (plant_id) REFERENCES powerplants(plant_id)
);

-- 4. Equipment (References PowerPlants)
CREATE TABLE equipment (
    equipment_id INT PRIMARY KEY,
    plant_id INT NOT NULL,
    equipment_name VARCHAR(100) NOT NULL,
    installation_date DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'Active' CHECK (status IN ('Active', 'Inactive', 'Maintenance', 'Faulty')),
    CONSTRAINT fk_equipment_plant FOREIGN KEY (plant_id) REFERENCES powerplants(plant_id)
);

-- 5. EnergyProduction (References PowerPlants - With Composite UNIQUE Constraint)
CREATE TABLE energyproduction (
    production_id INT PRIMARY KEY,
    plant_id INT NOT NULL,
    production_date DATE NOT NULL DEFAULT CURRENT_DATE,
    energy_kwh NUMERIC(12, 2) NOT NULL CHECK (energy_kwh >= 0),
    CONSTRAINT fk_production_plant FOREIGN KEY (plant_id) REFERENCES powerplants(plant_id),
    CONSTRAINT uq_plant_production_date UNIQUE (plant_id, production_date)
);

-- 6. Maintenance (References Equipment and Employees)
CREATE TABLE maintenance (
    maintenance_id INT PRIMARY KEY,
    equipment_id INT NOT NULL,
    employee_id INT NOT NULL,
    maintenance_date DATE NOT NULL DEFAULT CURRENT_DATE,
    cost NUMERIC(10, 2) NOT NULL DEFAULT 0 CHECK (cost >= 0),
    description TEXT,
    CONSTRAINT fk_maintenance_equipment FOREIGN KEY (equipment_id) REFERENCES equipment(equipment_id),
    CONSTRAINT fk_maintenance_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
