-- ============================================
-- PAYROLL MANAGEMENT SYSTEM
-- ============================================
-- Purpose: Manage employee payroll, salaries, deductions and payments
-- Created: 2025-11-01
-- ============================================

-- ============================================
-- 1. CREATE PAYROLL PERIODS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS payroll_periods (
    id INT AUTO_INCREMENT PRIMARY KEY,
    period_name VARCHAR(100) NOT NULL,
    period_month INT NOT NULL, -- 1-12
    period_year INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    payment_date DATE NOT NULL,
    status ENUM('draft', 'processing', 'approved', 'paid', 'closed') DEFAULT 'draft',
    total_employees INT DEFAULT 0,
    total_gross_salary DECIMAL(15,2) DEFAULT 0.00,
    total_deductions DECIMAL(15,2) DEFAULT 0.00,
    total_net_salary DECIMAL(15,2) DEFAULT 0.00,
    processed_by INT,
    processed_date TIMESTAMP NULL,
    approved_by INT,
    approved_date TIMESTAMP NULL,
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (processed_by) REFERENCES admins(id) ON DELETE SET NULL,
    FOREIGN KEY (approved_by) REFERENCES admins(id) ON DELETE SET NULL,
    UNIQUE KEY unique_period (period_month, period_year),
    INDEX idx_period (period_year, period_month),
    INDEX idx_status (status)
);

-- ============================================
-- 2. CREATE PAYROLL RECORDS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS payroll_records (
    id INT AUTO_INCREMENT PRIMARY KEY,
    payroll_period_id INT NOT NULL,
    employee_id INT NOT NULL,
    payslip_number VARCHAR(50) NOT NULL UNIQUE,
    
    -- Salary Components
    basic_salary DECIMAL(12,2) NOT NULL,
    housing_allowance DECIMAL(12,2) DEFAULT 0.00,
    transport_allowance DECIMAL(12,2) DEFAULT 0.00,
    meal_allowance DECIMAL(12,2) DEFAULT 0.00,
    other_allowances DECIMAL(12,2) DEFAULT 0.00,
    overtime_amount DECIMAL(12,2) DEFAULT 0.00,
    bonus_amount DECIMAL(12,2) DEFAULT 0.00,
    commission_amount DECIMAL(12,2) DEFAULT 0.00,
    
    -- Calculated Gross
    gross_salary DECIMAL(12,2) GENERATED ALWAYS AS (
        basic_salary + housing_allowance + transport_allowance + 
        meal_allowance + other_allowances + overtime_amount + 
        bonus_amount + commission_amount
    ) STORED,
    
    -- Deductions
    epf_employee DECIMAL(12,2) DEFAULT 0.00, -- 11% of basic
    socso_employee DECIMAL(12,2) DEFAULT 0.00,
    eis_employee DECIMAL(12,2) DEFAULT 0.00,
    tax_deduction DECIMAL(12,2) DEFAULT 0.00,
    loan_deduction DECIMAL(12,2) DEFAULT 0.00,
    advance_deduction DECIMAL(12,2) DEFAULT 0.00,
    other_deductions DECIMAL(12,2) DEFAULT 0.00,
    
    -- Calculated Total Deductions
    total_deductions DECIMAL(12,2) GENERATED ALWAYS AS (
        epf_employee + socso_employee + eis_employee + 
        tax_deduction + loan_deduction + advance_deduction + other_deductions
    ) STORED,
    
    -- Net Salary
    net_salary DECIMAL(12,2) GENERATED ALWAYS AS (
        basic_salary + housing_allowance + transport_allowance + 
        meal_allowance + other_allowances + overtime_amount + 
        bonus_amount + commission_amount -
        (epf_employee + socso_employee + eis_employee + 
         tax_deduction + loan_deduction + advance_deduction + other_deductions)
    ) STORED,
    
    -- Employer Contributions
    epf_employer DECIMAL(12,2) DEFAULT 0.00, -- 12% of basic
    socso_employer DECIMAL(12,2) DEFAULT 0.00,
    eis_employer DECIMAL(12,2) DEFAULT 0.00,
    
    -- Payment Info
    payment_method ENUM('bank_transfer', 'cash', 'cheque') DEFAULT 'bank_transfer',
    payment_reference VARCHAR(100),
    payment_date DATE,
    
    -- Status & Metadata
    status ENUM('draft', 'pending', 'approved', 'paid', 'cancelled') DEFAULT 'draft',
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (payroll_period_id) REFERENCES payroll_periods(id) ON DELETE CASCADE,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE RESTRICT,
    UNIQUE KEY unique_employee_period (employee_id, payroll_period_id),
    INDEX idx_period (payroll_period_id),
    INDEX idx_employee (employee_id),
    INDEX idx_status (status)
);

-- ============================================
-- 3. CREATE PAYROLL ADJUSTMENTS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS payroll_adjustments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    payroll_record_id INT NOT NULL,
    adjustment_type ENUM('addition', 'deduction') NOT NULL,
    category VARCHAR(100) NOT NULL, -- e.g., 'Bonus', 'Fine', 'Loan Repayment'
    description TEXT NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (payroll_record_id) REFERENCES payroll_records(id) ON DELETE CASCADE,
    FOREIGN KEY (created_by) REFERENCES admins(id) ON DELETE SET NULL,
    INDEX idx_record (payroll_record_id)
);

-- ============================================
-- 4. CREATE PAYROLL HISTORY TABLE (Audit Trail)
-- ============================================
CREATE TABLE IF NOT EXISTS payroll_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    payroll_record_id INT NOT NULL,
    action ENUM('created', 'updated', 'approved', 'rejected', 'paid', 'cancelled') NOT NULL,
    action_by INT NOT NULL,
    action_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    remarks TEXT,
    FOREIGN KEY (payroll_record_id) REFERENCES payroll_records(id) ON DELETE CASCADE,
    FOREIGN KEY (action_by) REFERENCES admins(id) ON DELETE RESTRICT,
    INDEX idx_record (payroll_record_id),
    INDEX idx_date (action_date)
);

-- ============================================
-- 5. ADD PERMISSIONS FOR PAYROLL MANAGEMENT
-- ============================================
INSERT INTO permissions (module, action, name, description) VALUES
('payroll', 'view', 'payroll_view', 'View payroll records'),
('payroll', 'create', 'payroll_create', 'Create payroll records'),
('payroll', 'update', 'payroll_update', 'Edit payroll records'),
('payroll', 'delete', 'payroll_delete', 'Delete payroll records'),
('payroll', 'approve', 'payroll_approve', 'Approve payroll records'),
('payroll', 'process', 'payroll_process', 'Process payroll for periods'),
('payroll', 'payment', 'payroll_payment', 'Mark payroll as paid'),
('payroll', 'report', 'payroll_report', 'Generate payroll reports')
ON DUPLICATE KEY UPDATE description=VALUES(description);

-- ============================================
-- 6. ASSIGN PERMISSIONS TO ADMIN ROLE
-- ============================================
SET @admin_role_id = (SELECT id FROM roles WHERE name = 'Super Admin' LIMIT 1);

INSERT INTO role_permissions (role_id, permission_id) 
SELECT @admin_role_id, id FROM permissions WHERE module = 'payroll'
ON DUPLICATE KEY UPDATE role_id=role_id;

-- ============================================
-- 7. AUTO PAYSLIP NUMBER
-- ============================================
-- Note: Trigger removed - payslip_number will be generated in backend API or stored procedure

-- ============================================
-- 8. CREATE VIEW FOR PAYROLL SUMMARY
-- ============================================
CREATE OR REPLACE VIEW payroll_summary AS
SELECT 
    pr.id,
    pr.payslip_number,
    pp.period_name,
    pp.period_month,
    pp.period_year,
    pp.payment_date,
    e.full_name as employee_name,
    e.employee_id as employee_code,
    d.name as department_name,
    pr.basic_salary,
    pr.gross_salary,
    pr.total_deductions,
    pr.net_salary,
    pr.status,
    pr.payment_date as actual_payment_date,
    pr.created_at
FROM payroll_records pr
JOIN payroll_periods pp ON pr.payroll_period_id = pp.id
JOIN employees e ON pr.employee_id = e.id
LEFT JOIN departments d ON e.department_id = d.id;

-- ============================================
-- 9. STORED PROCEDURE TO GENERATE PAYROLL
-- ============================================
-- Note: Stored procedure will be created via backend API for better control
-- Payroll generation logic will be handled in TypeScript/Node.js

-- ============================================
-- END OF PAYROLL MANAGEMENT SCHEMA
-- ============================================

