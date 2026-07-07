-- ============================================
-- Employee Attendance Management System
-- Database Schema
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

-- ============================================
-- Employees Table
-- ============================================

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    department VARCHAR(100),
    designation VARCHAR(100),
    joining_date DATE,
    status ENUM('Active','Inactive') DEFAULT 'Active'
);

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

-- ============================================
-- Attendance Report View
-- ============================================

CREATE VIEW attendance_report AS
SELECT
    a.attendance_id,
    e.employee_id,
    e.employee_name,
    e.department,
    e.designation,
    a.attendance_date,
    a.check_in,
    a.check_out,
    a.status
FROM attendance a
INNER JOIN employees e
ON a.employee_id = e.employee_id;
