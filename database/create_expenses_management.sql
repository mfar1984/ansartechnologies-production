-- ============================================
-- EXPENSES MANAGEMENT SYSTEM
-- ============================================
-- Purpose: Manage company operational expenses and budgets
-- Created: 2025-11-01
-- ============================================

-- ============================================
-- 1. CREATE EXPENSE CATEGORIES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS expense_categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget_limit DECIMAL(12,2) DEFAULT NULL, -- NULL means no limit
    color VARCHAR(7) DEFAULT '#6b7280',
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================
-- 2. CREATE EXPENSES TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS expenses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    expense_number VARCHAR(50) NOT NULL UNIQUE,
    category_id INT NOT NULL,
    employee_id INT NOT NULL,
    expense_date DATE NOT NULL,
    vendor_name VARCHAR(200),
    invoice_number VARCHAR(100),
    description TEXT NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL,
    tax_amount DECIMAL(12,2) DEFAULT 0.00,
    payment_method ENUM('cash', 'bank_transfer', 'credit_card', 'cheque', 'online') DEFAULT 'bank_transfer',
    payment_reference VARCHAR(100),
    status ENUM('draft', 'pending', 'approved', 'rejected', 'paid', 'cancelled') DEFAULT 'pending',
    remarks TEXT,
    receipt_url VARCHAR(255),
    applied_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_by INT,
    reviewed_date TIMESTAMP NULL,
    review_remarks TEXT,
    paid_by INT,
    paid_date TIMESTAMP NULL,
    FOREIGN KEY (category_id) REFERENCES expense_categories(id) ON DELETE RESTRICT,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE RESTRICT,
    FOREIGN KEY (reviewed_by) REFERENCES admins(id) ON DELETE SET NULL,
    FOREIGN KEY (paid_by) REFERENCES admins(id) ON DELETE SET NULL,
    INDEX idx_expense_date (expense_date),
    INDEX idx_status (status),
    INDEX idx_employee (employee_id),
    INDEX idx_category (category_id)
);

-- ============================================
-- 3. CREATE EXPENSE ITEMS TABLE (Breakdown)
-- ============================================
CREATE TABLE IF NOT EXISTS expense_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    expense_id INT NOT NULL,
    item_date DATE NOT NULL,
    description VARCHAR(255) NOT NULL,
    quantity DECIMAL(10,2) DEFAULT 1.00,
    unit_price DECIMAL(12,2) NOT NULL,
    total_price DECIMAL(12,2) NOT NULL,
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (expense_id) REFERENCES expenses(id) ON DELETE CASCADE,
    INDEX idx_expense (expense_id)
);

-- ============================================
-- 4. INSERT DEFAULT EXPENSE CATEGORIES
-- ============================================
INSERT INTO expense_categories (code, name, description, budget_limit, color, status) VALUES
('OFF', 'Office Supplies', 'Stationery, printing, office equipment', 5000.00, '#3b82f6', 'active'),
('UTL', 'Utilities', 'Electricity, water, internet, phone', 8000.00, '#f59e0b', 'active'),
('TRP', 'Transportation', 'Vehicle fuel, maintenance, parking, tolls', 10000.00, '#10b981', 'active'),
('MKT', 'Marketing', 'Advertising, promotions, events', 15000.00, '#ef4444', 'active'),
('RNT', 'Rent & Property', 'Office rent, property maintenance', 20000.00, '#8b5cf6', 'active'),
('SAL', 'Salaries & Wages', 'Employee salaries, allowances, bonuses', NULL, '#06b6d4', 'active'),
('TRN', 'Training', 'Employee training, courses, seminars', 8000.00, '#ec4899', 'active'),
('ITQ', 'IT & Equipment', 'Hardware, software, licenses, maintenance', 12000.00, '#6366f1', 'active'),
('INS', 'Insurance', 'Company insurance premiums', NULL, '#14b8a6', 'active'),
('LEG', 'Legal & Professional', 'Legal fees, consultancy, audit', NULL, '#f97316', 'active'),
('MNT', 'Maintenance', 'Building, equipment maintenance', 6000.00, '#84cc16', 'active'),
('MIS', 'Miscellaneous', 'Other operational expenses', NULL, '#6b7280', 'active');

-- ============================================
-- 5. ADD PERMISSIONS FOR EXPENSES MANAGEMENT
-- ============================================
INSERT INTO permissions (module, action, name, description) VALUES
('expenses', 'view', 'expenses_view', 'View expense records'),
('expenses', 'create', 'expenses_create', 'Submit expense records'),
('expenses', 'update', 'expenses_update', 'Edit expense records'),
('expenses', 'delete', 'expenses_delete', 'Delete expense records'),
('expenses', 'approve', 'expenses_approve', 'Approve or reject expense records'),
('expenses', 'payment', 'expenses_payment', 'Process expense payments'),
('expenses', 'report', 'expenses_report', 'Generate expense reports')
ON DUPLICATE KEY UPDATE description=VALUES(description);

-- ============================================
-- 6. ASSIGN PERMISSIONS TO ADMIN ROLE
-- ============================================
SET @admin_role_id = (SELECT id FROM roles WHERE name = 'Super Admin' LIMIT 1);

INSERT INTO role_permissions (role_id, permission_id) 
SELECT @admin_role_id, id FROM permissions WHERE module = 'expenses'
ON DUPLICATE KEY UPDATE role_id=role_id;

-- ============================================
-- 7. CREATE TRIGGER FOR AUTO EXPENSE NUMBER
-- ============================================
-- Note: Trigger removed - expense_number will be generated in backend API

-- ============================================
-- 8. CREATE VIEW FOR EXPENSE SUMMARY
-- ============================================
CREATE OR REPLACE VIEW expense_summary AS
SELECT 
    e.id,
    e.expense_number,
    e.expense_date,
    ec.name as category_name,
    ec.code as category_code,
    ec.color as category_color,
    emp.full_name as employee_name,
    emp.employee_id as employee_code,
    d.name as department_name,
    e.vendor_name,
    e.invoice_number,
    e.description,
    e.total_amount,
    e.tax_amount,
    e.payment_method,
    e.status,
    e.applied_date,
    a.username as reviewed_by_name,
    e.reviewed_date,
    (SELECT COUNT(*) FROM expense_items WHERE expense_id = e.id) as items_count
FROM expenses e
JOIN expense_categories ec ON e.category_id = ec.id
JOIN employees emp ON e.employee_id = emp.id
LEFT JOIN departments d ON emp.department_id = d.id
LEFT JOIN admins a ON e.reviewed_by = a.id;

-- ============================================
-- END OF EXPENSES MANAGEMENT SCHEMA
-- ============================================

