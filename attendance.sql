-- ============================================
-- Employee Attendance Management System
-- Database: attendance_db
-- ============================================

DROP DATABASE IF EXISTS attendance_db;
CREATE DATABASE attendance_db;
USE attendance_db;

-- ============================================
-- Admin Table
-- ============================================

CREATE TABLE admin (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

INSERT INTO admin (username, password)
VALUES ('admin', 'admin123');

-- ============================================
-- Employees Table
-- ============================================

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    department VARCHAR(100),
    designation VARCHAR(100),
    joining_date DATE,
    status ENUM('Active','Inactive') DEFAULT 'Active'
);

INSERT INTO employees
(employee_name, email, phone, department, designation, joining_date, status)
VALUES
('John Doe', 'john@example.com', '9876543210', 'HR', 'Manager', '2025-01-10', 'Active'),
('Jane Smith', 'jane@example.com', '9876543211', 'IT', 'Software Engineer', '2025-02-15', 'Active'),
('David Wilson', 'david@example.com', '9876543212', 'Finance', 'Accountant', '2025-03-20', 'Active'),
('Emily Davis', 'emily@example.com', '9876543213', 'Marketing', 'Executive', '2025-04-12', 'Active');

-- ============================================
-- Attendance Table
-- ============================================

CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    check_in TIME,
    check_out TIME,
    status ENUM('Present','Absent','Leave','Half Day') NOT NULL,

    CONSTRAINT fk_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id)
    ON DELETE CASCADE
);

INSERT INTO attendance
(employee_id, attendance_date, check_in, check_out, status)
VALUES
(1, '2026-01-10', '09:00:00', '18:00:00', 'Present'),
(2, '2026-01-10', '09:15:00', '18:10:00', 'Present'),
(3, '2026-01-10', NULL, NULL, 'Absent'),
(4, '2026-01-10', '09:30:00', '13:00:00', 'Half Day');

-- ============================================
-- View Attendance Report
-- ============================================

CREATE VIEW attendance_report AS
SELECT
    a.attendance_id,
    e.employee_name,
    e.department,
    a.attendance_date,
    a.check_in,
    a.check_out,
    a.status
FROM attendance a
JOIN employees e
ON a.employee_id = e.employee_id;

-- ============================================
-- Verify Data
-- ============================================

SELECT * FROM admin;
SELECT * FROM employees;
SELECT * FROM attendance;
SELECT * FROM attendance_report;
