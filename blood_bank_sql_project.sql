
-- BLOOD BANK MANAGEMENT SYSTEM SQL PROJECT

-- 1. Create Tables

CREATE TABLE donors (
    donor_id INT PRIMARY KEY,
    name VARCHAR(100),
    gender VARCHAR(10),
    blood_group VARCHAR(5),
    date_of_birth DATE,
    contact_number VARCHAR(20),
    city VARCHAR(50)
);

CREATE TABLE donations (
    donation_id INT PRIMARY KEY,
    donor_id INT,
    donation_date DATE,
    quantity_ml INT,
    FOREIGN KEY (donor_id) REFERENCES donors(donor_id)
);

CREATE TABLE recipients (
    recipient_id INT PRIMARY KEY,
    name VARCHAR(100),
    blood_group VARCHAR(5),
    hospital_name VARCHAR(100),
    required_date DATE,
    city VARCHAR(50)
);

CREATE TABLE blood_inventory (
    blood_group VARCHAR(5) PRIMARY KEY,
    quantity_ml INT
);

-- 2. Insert Sample Data

INSERT INTO donors VALUES
(1, 'Alice', 'Female', 'O+', '1990-02-10', '1234567890', 'New York'),
(2, 'Bob', 'Male', 'A-', '1988-06-23', '9876543210', 'Chicago'),
(3, 'Eve', 'Female', 'B+', '1995-11-02', '5551234567', 'Los Angeles');

INSERT INTO donations VALUES
(101, 1, '2025-06-15', 500),
(102, 2, '2025-05-01', 450),
(103, 1, '2024-12-10', 400),
(104, 3, '2025-07-01', 600);

INSERT INTO recipients VALUES
(201, 'Charlie', 'O+', 'City Hospital', '2025-07-29', 'New York'),
(202, 'David', 'A-', 'General Hospital', '2025-07-28', 'Chicago');

INSERT INTO blood_inventory VALUES
('O+', 1500),
('A-', 800),
('B+', 1000);

-- 3. Sample Queries

-- List all O+ donors
SELECT name, city FROM donors WHERE blood_group = 'O+';

-- Total quantity donated per blood group
SELECT d.blood_group, SUM(dn.quantity_ml) AS total_donated
FROM donors d
JOIN donations dn ON d.donor_id = dn.donor_id
GROUP BY d.blood_group;

-- Donors who haven’t donated in last 6 months (for SQL Server)
SELECT d.name
FROM donors d
LEFT JOIN donations dn ON d.donor_id = dn.donor_id
GROUP BY d.donor_id, d.name
HAVING MAX(dn.donation_date) < DATEADD(MONTH, -6, GETDATE());

-- Available quantity of each blood group
SELECT * FROM blood_inventory ORDER BY quantity_ml DESC;

-- Match recipient with blood stock
SELECT r.name, r.blood_group, b.quantity_ml
FROM recipients r
JOIN blood_inventory b ON r.blood_group = b.blood_group
WHERE r.required_date = CAST(GETDATE() AS DATE);
select 
select * from recipients