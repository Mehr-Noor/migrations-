-- Create table for well measurements if it doesn't already exist
CREATE TABLE IF NOT EXISTS well_measurements (
  id SERIAL PRIMARY KEY,
  well_id INT NOT NULL,
  depth_meters DECIMAL(6,2) NOT NULL,
  pressure_psi DECIMAL(8,2),
  temperature_celsius DECIMAL(5,2),
  measured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  notes TEXT
);

-- Create table for damage types if it doesn't already exist
CREATE TABLE IF NOT EXISTS damage_types (
  id SERIAL PRIMARY KEY,
  damage_code VARCHAR(20) UNIQUE NOT NULL,
  name VARCHAR(100) NOT NULL,
  severity_level INT CHECK (severity_level BETWEEN 1 AND 5),
  description TEXT
);
