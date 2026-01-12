-- ============================================
-- LEAVE MANAGEMENT SYSTEM - DATABASE SCHEMA
-- ============================================
-- Created: 2025-11-01
-- Database: ansar
-- Purpose: Leave management with balance tracking and approvals
-- ============================================

USE ansar;

-- ============================================
-- 1. LEAVE TYPES TABLE
-- ============================================
-- Stores different types of leave (Annual, Medical, Emergency, etc.)
CREATE TABLE IF NOT EXISTS leave_types (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    days_per_year INT NOT NULL DEFAULT 0,
    requires_document BOOLEAN DEFAULT FALSE,
    requires_approval BOOLEAN DEFAULT TRUE,
    is_paid BOOLEAN DEFAULT TRUE,
    color VARCHAR(7) DEFAULT '#3b82f6',
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_status (status),
    INDEX idx_code (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 2. LEAVE BALANCES TABLE
-- ============================================
-- Tracks leave balance for each employee
CREATE TABLE IF NOT EXISTS leave_balances (
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    leave_type_id INT NOT NULL,
    year INT NOT NULL,
    total_days DECIMAL(5,1) NOT NULL DEFAULT 0,
    used_days DECIMAL(5,1) NOT NULL DEFAULT 0,
    pending_days DECIMAL(5,1) NOT NULL DEFAULT 0,
    remaining_days DECIMAL(5,1) GENERATED ALWAYS AS (total_days - used_days - pending_days) STORED,
    carried_forward DECIMAL(5,1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    FOREIGN KEY (leave_type_id) REFERENCES leave_types(id) ON DELETE CASCADE,
    UNIQUE KEY unique_employee_leave_year (employee_id, leave_type_id, year),
    INDEX idx_employee (employee_id),
    INDEX idx_year (year)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 3. LEAVE APPLICATIONS TABLE
-- ============================================
-- Stores leave applications/requests
CREATE TABLE IF NOT EXISTS leave_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    application_number VARCHAR(50) NOT NULL UNIQUE,
    employee_id INT NOT NULL,
    leave_type_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_days DECIMAL(5,1) NOT NULL,
    reason TEXT NOT NULL,
    remarks TEXT,
    document_path VARCHAR(255),
    status ENUM('pending', 'approved', 'rejected', 'cancelled') DEFAULT 'pending',
    applied_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_by INT,
    reviewed_date TIMESTAMP NULL,
    review_remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    FOREIGN KEY (leave_type_id) REFERENCES leave_types(id) ON DELETE CASCADE,
    FOREIGN KEY (reviewed_by) REFERENCES admins(id) ON DELETE SET NULL,
    INDEX idx_employee (employee_id),
    INDEX idx_status (status),
    INDEX idx_dates (start_date, end_date),
    INDEX idx_application_number (application_number)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 4. INSERT DEFAULT LEAVE TYPES
-- ============================================
INSERT INTO leave_types (code, name, description, days_per_year, requires_document, requires_approval, is_paid, color, status) VALUES
('AL', 'Annual Leave', 'Annual leave for personal time off', 14, FALSE, TRUE, TRUE, '#10b981', 'active'),
('ML', 'Medical Leave', 'Sick leave with medical certificate', 14, TRUE, TRUE, TRUE, '#ef4444', 'active'),
('EL', 'Emergency Leave', 'Emergency or compassionate leave', 5, FALSE, TRUE, TRUE, '#f59e0b', 'active'),
('UL', 'Unpaid Leave', 'Leave without pay', 0, FALSE, TRUE, FALSE, '#6b7280', 'active'),
('ML-MC', 'Maternity Leave', 'Maternity leave for female employees', 60, TRUE, TRUE, TRUE, '#ec4899', 'active'),
('PL', 'Paternity Leave', 'Paternity leave for male employees', 7, TRUE, TRUE, TRUE, '#3b82f6', 'active'),
('HL', 'Hospitalization Leave', 'Leave for hospitalization', 60, TRUE, TRUE, TRUE, '#dc2626', 'active'),
('SL', 'Study Leave', 'Leave for education/training', 0, TRUE, TRUE, FALSE, '#8b5cf6', 'active');

-- ============================================
-- 5. ADD PERMISSIONS FOR LEAVE MANAGEMENT
-- ============================================
INSERT INTO permissions (module, action, name, description) VALUES
('leave', 'view', 'leave_view', 'View leave applications and balances'),
('leave', 'create', 'leave_create', 'Apply for leave'),
('leave', 'update', 'leave_update', 'Edit leave applications'),
('leave', 'delete', 'leave_delete', 'Delete leave applications'),
('leave', 'approve', 'leave_approve', 'Approve or reject leave applications'),
('leave', 'balance', 'leave_balance', 'Manage leave balances'),
('leave', 'report', 'leave_report', 'Generate leave reports')
ON DUPLICATE KEY UPDATE description=VALUES(description);

-- ============================================
-- 6. ASSIGN PERMISSIONS TO ADMIN ROLE
-- ============================================
-- Get the admin role ID and permission IDs
SET @admin_role_id = (SELECT id FROM roles WHERE name = 'Super Admin' LIMIT 1);
SET @leave_view_id = (SELECT id FROM permissions WHERE module = 'leave' AND action = 'view' LIMIT 1);
SET @leave_create_id = (SELECT id FROM permissions WHERE module = 'leave' AND action = 'create' LIMIT 1);
SET @leave_update_id = (SELECT id FROM permissions WHERE module = 'leave' AND action = 'update' LIMIT 1);
SET @leave_delete_id = (SELECT id FROM permissions WHERE module = 'leave' AND action = 'delete' LIMIT 1);
SET @leave_approve_id = (SELECT id FROM permissions WHERE module = 'leave' AND action = 'approve' LIMIT 1);
SET @leave_balance_id = (SELECT id FROM permissions WHERE module = 'leave' AND action = 'balance' LIMIT 1);
SET @leave_report_id = (SELECT id FROM permissions WHERE module = 'leave' AND action = 'report' LIMIT 1);

-- Assign all leave permissions to admin role
INSERT INTO role_permissions (role_id, permission_id) 
SELECT @admin_role_id, id FROM permissions WHERE module = 'leave'
ON DUPLICATE KEY UPDATE role_id=role_id;

-- ============================================
-- 7. CREATE TRIGGER TO AUTO-UPDATE LEAVE BALANCE
-- ============================================
DELIMITER $$

CREATE TRIGGER after_leave_approved
AFTER UPDATE ON leave_applications
FOR EACH ROW
BEGIN
    -- When leave is approved, update used_days
    IF NEW.status = 'approved' AND OLD.status != 'approved' THEN
        UPDATE leave_balances
        SET 
            used_days = used_days + NEW.total_days,
            pending_days = pending_days - NEW.total_days
        WHERE employee_id = NEW.employee_id 
          AND leave_type_id = NEW.leave_type_id 
          AND year = YEAR(NEW.start_date);
    END IF;
    
    -- When leave is rejected, remove from pending
    IF NEW.status = 'rejected' AND OLD.status = 'pending' THEN
        UPDATE leave_balances
        SET pending_days = pending_days - NEW.total_days
        WHERE employee_id = NEW.employee_id 
          AND leave_type_id = NEW.leave_type_id 
          AND year = YEAR(NEW.start_date);
    END IF;
    
    -- When leave is cancelled, restore balance
    IF NEW.status = 'cancelled' AND OLD.status = 'approved' THEN
        UPDATE leave_balances
        SET used_days = used_days - NEW.total_days
        WHERE employee_id = NEW.employee_id 
          AND leave_type_id = NEW.leave_type_id 
          AND year = YEAR(NEW.start_date);
    END IF;
END$$

CREATE TRIGGER after_leave_created
AFTER INSERT ON leave_applications
FOR EACH ROW
BEGIN
    -- Add to pending_days when leave is applied
    UPDATE leave_balances
    SET pending_days = pending_days + NEW.total_days
    WHERE employee_id = NEW.employee_id 
      AND leave_type_id = NEW.leave_type_id 
      AND year = YEAR(NEW.start_date);
      
    -- If balance doesn't exist, create it
    INSERT INTO leave_balances (employee_id, leave_type_id, year, total_days, used_days, pending_days)
    SELECT NEW.employee_id, NEW.leave_type_id, YEAR(NEW.start_date), 
           COALESCE((SELECT days_per_year FROM leave_types WHERE id = NEW.leave_type_id), 0),
           0, NEW.total_days
    WHERE NOT EXISTS (
        SELECT 1 FROM leave_balances 
        WHERE employee_id = NEW.employee_id 
          AND leave_type_id = NEW.leave_type_id 
          AND year = YEAR(NEW.start_date)
    );
END$$

DELIMITER ;

-- ============================================
-- 8. SAMPLE DATA (OPTIONAL)
-- ============================================
-- Initialize leave balances for existing employees
INSERT INTO leave_balances (employee_id, leave_type_id, year, total_days, used_days, pending_days)
SELECT 
    e.id as employee_id,
    lt.id as leave_type_id,
    YEAR(CURDATE()) as year,
    lt.days_per_year as total_days,
    0 as used_days,
    0 as pending_days
FROM employees e
CROSS JOIN leave_types lt
WHERE lt.status = 'active' 
  AND lt.days_per_year > 0
  AND NOT EXISTS (
    SELECT 1 FROM leave_balances lb 
    WHERE lb.employee_id = e.id 
      AND lb.leave_type_id = lt.id 
      AND lb.year = YEAR(CURDATE())
  );

-- ============================================
-- END OF LEAVE MANAGEMENT SCHEMA
-- ============================================

