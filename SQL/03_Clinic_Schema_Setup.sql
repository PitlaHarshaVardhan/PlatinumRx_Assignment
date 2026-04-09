-- ==============================================================================
-- PlatinumRx Data Analyst Assignment - Phase 1 (Part B)
-- Clinic Management System Setup
-- ==============================================================================

-- 1. Create Tables
CREATE TABLE clinics (
    clinic_id INT PRIMARY KEY,
    clinic_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE clinic_sales (
    sale_id INT PRIMARY KEY,
    clinic_id INT,
    sales_channel VARCHAR(50), 
    amount DECIMAL(10, 2),
    sale_date DATE,
    FOREIGN KEY (clinic_id) REFERENCES clinics(clinic_id)
);

CREATE TABLE expenses (
    expense_id INT PRIMARY KEY,
    clinic_id INT,
    expense_type VARCHAR(100),
    amount DECIMAL(10, 2),
    expense_date DATE,
    FOREIGN KEY (clinic_id) REFERENCES clinics(clinic_id)
);

-- ==============================================================================
-- 2. Insert Sample Data
-- ==============================================================================

-- Insert Clinics
INSERT INTO clinics (clinic_id, clinic_name, location) VALUES
(1, 'PlatinumRx Downtown', 'City Center'),
(2, 'PlatinumRx Suburb', 'Westside');

-- Insert Sales (Channels: 'Online', 'Walk-In', 'Partner')
INSERT INTO clinic_sales (sale_id, clinic_id, sales_channel, amount, sale_date) VALUES
(101, 1, 'Walk-In', 1500.00, '2023-01-10'),
(102, 1, 'Online',   2500.00, '2023-01-15'),
(103, 2, 'Walk-In',  800.00,  '2023-01-20'),
(104, 1, 'Partner',  1200.00, '2023-02-05'),
(105, 2, 'Online',   3000.00, '2023-02-12'),
(106, 2, 'Walk-In',  900.00,  '2023-02-18');

-- Insert Expenses
INSERT INTO expenses (expense_id, clinic_id, expense_type, amount, expense_date) VALUES
(201, 1, 'Rent',            1000.00, '2023-01-01'),
(202, 1, 'Electricity',      300.00, '2023-01-05'),
(203, 2, 'Rent',             800.00, '2023-01-01'),
(204, 1, 'Medical Supplies', 500.00, '2023-01-15'),
(205, 1, 'Rent',            1000.00, '2023-02-01'),
(206, 2, 'Rent',             800.00, '2023-02-01'),
(207, 2, 'Marketing',        400.00, '2023-02-10');
