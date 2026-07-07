-- ============================================
-- Sample Data for Employee Attendance Management System
-- Database: attendance_db
-- ============================================

USE attendance_db;

-- ============================================
-- Sample Admin
-- ============================================

INSERT INTO admin (username, password)
VALUES
('admin', 'admin123');

-- ============================================
-- Sample Employees
-- ============================================

INSERT INTO employees
(employee_name, email, phone, department, designation, joining_date, status)
VALUES
('John Doe', 'john@example.com', '9876543210', 'HR', 'Manager', '2025-01-10', 'Active'),

('Jane Smith', 'jane@example.com', '9876543211', 'IT', 'Software Engineer', '2025-02-15', 'Active'),

('David Wilson', 'david@example.com', '9876543212', 'Finance', 'Accountant', '2025-03-20', 'Active'),

('Emily Davis', 'emily@example.com', '9876543213', 'Marketing', 'Executive', '2025-04-12', 'Active'),

('Michael Brown', 'michael@example.com', '9876543214', 'Sales', 'Sales Executive', '2025-05-08', 'Active');

-- ============================================
-- Sample Attendance Records
-- ============================================

INSERT INTO attendance
(employee_id, attendance_date, check_in, check_out, status)
VALUES
(1, '2026-01-10', '09:00:00', '18:00:00', 'Present'),
(2, '2026-01-10', '09:10:00', '18:05:00', 'Present'),
(3, '2026-01-10', NULL, NULL, 'Absent'),
(4, '2026-01-10', '09:30:00', '13:00:00', 'Half Day'),
(5, '2026-01-10', NULL, NULL, 'Leave'),

(1, '2026-01-11', '09:05:00', '18:00:00', 'Present'),
(2, '2026-01-11', '09:00:00', '18:15:00', 'Present'),
(3, '2026-01-11', '09:20:00', '18:10:00', 'Present'),
(4, '2026-01-11', NULL, NULL, 'Leave'),
(5, '2026-01-11', '09:15:00', '18:00:00', 'Present');

-- ============================================
-- Verify Sample Data
-- ============================================

SELECT * FROM admin;
SELECT * FROM employees;
SELECT * FROM attendance;
