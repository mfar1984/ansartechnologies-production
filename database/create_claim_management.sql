-- ============================================
-- CLAIM MANAGEMENT SYSTEM - DATABASE SCHEMA
-- ============================================
-- Created: 2025-11-01
-- Database: ansar
-- Purpose: Expense claims and reimbursement management
-- ============================================

USE ansar;

-- ============================================
-- 1. CLAIM TYPES TABLE
-- ============================================
-- Stores different types of claims (Travel, Medical, Entertainment, etc.)
CREATE TABLE IF NOT EXISTS claim_types (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    requires_receipt BOOLEAN DEFAULT TRUE,
    max_amount DECIMAL(10,2) DEFAULT NULL,
    requires_approval BOOLEAN DEFAULT TRUE,
    color VARCHAR(7) DEFAULT '#3b82f6',
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_status (status),
    INDEX idx_code (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 2. CLAIMS TABLE
-- ============================================
-- Stores claim applications
CREATE TABLE IF NOT EXISTS claims (
    id INT AUTO_INCREMENT PRIMARY KEY,
    claim_number VARCHAR(50) NOT NULL UNIQUE,
    employee_id INT NOT NULL,
    claim_type_id INT NOT NULL,
    claim_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
    description TEXT NOT NULL,
    remarks TEXT,
    status ENUM('pending', 'approved', 'rejected', 'paid', 'cancelled') DEFAULT 'pending',
    applied_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_by INT,
    reviewed_date TIMESTAMP NULL,
    review_remarks TEXT,
    payment_date DATE NULL,
    payment_method VARCHAR(50),
    payment_reference VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    FOREIGN KEY (claim_type_id) REFERENCES claim_types(id) ON DELETE CASCADE,
    FOREIGN KEY (reviewed_by) REFERENCES admins(id) ON DELETE SET NULL,
    INDEX idx_employee (employee_id),
    INDEX idx_status (status),
    INDEX idx_claim_date (claim_date),
    INDEX idx_claim_number (claim_number)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 3. CLAIM ITEMS TABLE
-- ============================================
-- Stores individual items within a claim
CREATE TABLE IF NOT EXISTS claim_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    claim_id INT NOT NULL,
    item_date DATE NOT NULL,
    description TEXT NOT NULL,
    category VARCHAR(100),
    amount DECIMAL(10,2) NOT NULL,
    receipt_path VARCHAR(255),
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (claim_id) REFERENCES claims(id) ON DELETE CASCADE,
    INDEX idx_claim (claim_id),
    INDEX idx_item_date (item_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 4. INSERT DEFAULT CLAIM TYPES
-- ============================================
INSERT INTO claim_types (code, name, description, requires_receipt, max_amount, requires_approval, color, status) VALUES
('TRV', 'Travel Claim', 'Claims for travel expenses (fuel, toll, parking)', TRUE, 5000.00, TRUE, '#3b82f6', 'active'),
('MED', 'Medical Claim', 'Medical and healthcare expenses', TRUE, 10000.00, TRUE, '#ef4444', 'active'),
('ENT', 'Entertainment Claim', 'Business entertainment and client hospitality', TRUE, 2000.00, TRUE, '#f59e0b', 'active'),
('COM', 'Communication Claim', 'Phone bills, internet, postage', TRUE, 500.00, TRUE, '#8b5cf6', 'active'),
('OFF', 'Office Supplies', 'Stationery and office equipment', TRUE, 1000.00, TRUE, '#10b981', 'active'),
('TRN', 'Training Claim', 'Training courses, seminars, conferences', TRUE, 5000.00, TRUE, '#06b6d4', 'active'),
('ACC', 'Accommodation Claim', 'Hotel and lodging expenses', TRUE, 3000.00, TRUE, '#ec4899', 'active'),
('MLG', 'Mileage Claim', 'Mileage allowance for personal vehicle use', FALSE, NULL, TRUE, '#6366f1', 'active'),
('OTH', 'Other Claims', 'Miscellaneous expense claims', TRUE, NULL, TRUE, '#6b7280', 'active');

-- ============================================
-- 5. ADD PERMISSIONS FOR CLAIM MANAGEMENT
-- ============================================
INSERT INTO permissions (module, action, name, description) VALUES
('claim', 'view', 'claim_view', 'View expense claims'),
('claim', 'create', 'claim_create', 'Submit expense claims'),
('claim', 'update', 'claim_update', 'Edit expense claims'),
('claim', 'delete', 'claim_delete', 'Delete expense claims'),
('claim', 'approve', 'claim_approve', 'Approve or reject expense claims'),
('claim', 'payment', 'claim_payment', 'Process claim payments'),
('claim', 'report', 'claim_report', 'Generate claim reports')
ON DUPLICATE KEY UPDATE description=VALUES(description);

-- ============================================
-- 6. ASSIGN PERMISSIONS TO ADMIN ROLE
-- ============================================
-- Get the admin role ID
SET @admin_role_id = (SELECT id FROM roles WHERE name = 'Super Admin' LIMIT 1);

-- Assign all claim permissions to admin role
INSERT INTO role_permissions (role_id, permission_id) 
SELECT @admin_role_id, id FROM permissions WHERE module = 'claim'
ON DUPLICATE KEY UPDATE role_id=role_id;

-- ============================================
-- 7. CREATE TRIGGER TO AUTO-UPDATE CLAIM TOTAL
-- ============================================
DELIMITER $$

CREATE TRIGGER after_claim_item_insert
AFTER INSERT ON claim_items
FOR EACH ROW
BEGIN
    UPDATE claims
    SET total_amount = (
        SELECT SUM(amount) FROM claim_items WHERE claim_id = NEW.claim_id
    )
    WHERE id = NEW.claim_id;
END$$

CREATE TRIGGER after_claim_item_update
AFTER UPDATE ON claim_items
FOR EACH ROW
BEGIN
    UPDATE claims
    SET total_amount = (
        SELECT SUM(amount) FROM claim_items WHERE claim_id = NEW.claim_id
    )
    WHERE id = NEW.claim_id;
END$$

CREATE TRIGGER after_claim_item_delete
AFTER DELETE ON claim_items
FOR EACH ROW
BEGIN
    UPDATE claims
    SET total_amount = (
        SELECT COALESCE(SUM(amount), 0) FROM claim_items WHERE claim_id = OLD.claim_id
    )
    WHERE id = OLD.claim_id;
END$$

DELIMITER ;

-- ============================================
-- END OF CLAIM MANAGEMENT SCHEMA
-- ============================================

