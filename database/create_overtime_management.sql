-- ============================================
-- OVERTIME MANAGEMENT SYSTEM - DATABASE SCHEMA
-- ============================================
-- Created: 2025-11-01
-- Database: ansar
-- Purpose: Overtime tracking and approval management
-- ============================================

USE ansar;

-- ============================================
-- 1. OVERTIME RATES TABLE
-- ============================================
-- Stores overtime calculation rates
CREATE TABLE IF NOT EXISTS overtime_rates (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    rate_multiplier DECIMAL(4,2) NOT NULL DEFAULT 1.50,
    is_default BOOLEAN DEFAULT FALSE,
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_status (status),
    INDEX idx_code (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 2. OVERTIME APPLICATIONS TABLE
-- ============================================
-- Stores overtime applications/records
CREATE TABLE IF NOT EXISTS overtime_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    overtime_number VARCHAR(50) NOT NULL UNIQUE,
    employee_id INT NOT NULL,
    overtime_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    total_hours DECIMAL(5,2) NOT NULL,
    overtime_rate_id INT NOT NULL,
    hourly_rate DECIMAL(10,2) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
    reason TEXT NOT NULL,
    remarks TEXT,
    status ENUM('pending', 'approved', 'rejected', 'paid', 'cancelled') DEFAULT 'pending',
    applied_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_by INT,
    reviewed_date TIMESTAMP NULL,
    review_remarks TEXT,
    payment_date DATE NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    FOREIGN KEY (overtime_rate_id) REFERENCES overtime_rates(id) ON DELETE CASCADE,
    FOREIGN KEY (reviewed_by) REFERENCES admins(id) ON DELETE SET NULL,
    INDEX idx_employee (employee_id),
    INDEX idx_status (status),
    INDEX idx_overtime_date (overtime_date),
    INDEX idx_overtime_number (overtime_number)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 3. INSERT DEFAULT OVERTIME RATES
-- ============================================
INSERT INTO overtime_rates (code, name, description, rate_multiplier, is_default, status) VALUES
('STD', 'Standard Overtime', 'Normal overtime rate (1.5x)', 1.50, TRUE, 'active'),
('DBL', 'Double Pay', 'Public holiday or special overtime (2.0x)', 2.00, FALSE, 'active'),
('TRP', 'Triple Pay', 'Emergency or critical overtime (3.0x)', 3.00, FALSE, 'active'),
('WKD', 'Weekend Rate', 'Weekend overtime (1.75x)', 1.75, FALSE, 'active');

-- ============================================
-- 4. ADD PERMISSIONS FOR OVERTIME MANAGEMENT
-- ============================================
INSERT INTO permissions (module, action, name, description) VALUES
('overtime', 'view', 'overtime_view', 'View overtime applications'),
('overtime', 'create', 'overtime_create', 'Submit overtime applications'),
('overtime', 'update', 'overtime_update', 'Edit overtime applications'),
('overtime', 'delete', 'overtime_delete', 'Delete overtime applications'),
('overtime', 'approve', 'overtime_approve', 'Approve or reject overtime applications'),
('overtime', 'payment', 'overtime_payment', 'Process overtime payments'),
('overtime', 'report', 'overtime_report', 'Generate overtime reports')
ON DUPLICATE KEY UPDATE description=VALUES(description);

-- ============================================
-- 5. ASSIGN PERMISSIONS TO ADMIN ROLE
-- ============================================
SET @admin_role_id = (SELECT id FROM roles WHERE name = 'Super Admin' LIMIT 1);

INSERT INTO role_permissions (role_id, permission_id) 
SELECT @admin_role_id, id FROM permissions WHERE module = 'overtime'
ON DUPLICATE KEY UPDATE role_id=role_id;

-- ============================================
-- END OF OVERTIME MANAGEMENT SCHEMA
-- ============================================

