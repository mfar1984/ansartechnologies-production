-- ============================================================================
-- PAYROLL & COMPENSATION MODULES - DATABASE TABLES
-- ============================================================================
-- Created: November 3, 2025
-- Purpose: Support employee-specific allowances, bonuses, commissions, loans, and advances
-- ============================================================================

-- ============================================================================
-- 1. EMPLOYEE ALLOWANCES
-- ============================================================================
-- Purpose: Store monthly allowances per employee (housing, transport, meal, other)
-- Employee-specific: Each employee can have different allowances
-- Conditional display: Only show in payslip if > 0

CREATE TABLE IF NOT EXISTS employee_allowances (
  id INT AUTO_INCREMENT PRIMARY KEY,
  employee_id INT NOT NULL,
  housing_allowance DECIMAL(10,2) DEFAULT 0.00 COMMENT 'Housing/Accommodation allowance',
  transport_allowance DECIMAL(10,2) DEFAULT 0.00 COMMENT 'Transport/Travel allowance',
  meal_allowance DECIMAL(10,2) DEFAULT 0.00 COMMENT 'Meal/Food allowance',
  other_allowances DECIMAL(10,2) DEFAULT 0.00 COMMENT 'Other miscellaneous allowances',
  effective_date DATE NOT NULL COMMENT 'Date this allowance setup becomes effective',
  remarks TEXT DEFAULT NULL,
  status ENUM('active', 'inactive') DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  created_by INT DEFAULT NULL,
  updated_by INT DEFAULT NULL,
  FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  FOREIGN KEY (created_by) REFERENCES admins(id) ON DELETE SET NULL,
  FOREIGN KEY (updated_by) REFERENCES admins(id) ON DELETE SET NULL,
  INDEX idx_employee (employee_id),
  INDEX idx_status (status),
  INDEX idx_effective_date (effective_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Employee monthly allowances (housing, transport, meal, other)';

-- ============================================================================
-- 2. EMPLOYEE BONUSES
-- ============================================================================
-- Purpose: Track one-time bonuses per employee for specific payroll periods
-- Employee-specific: Not all employees get bonuses
-- Period-specific: Linked to specific payroll period
-- Conditional display: Only show in payslip if bonus exists for that period

CREATE TABLE IF NOT EXISTS employee_bonuses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  bonus_number VARCHAR(50) UNIQUE NOT NULL COMMENT 'Unique bonus reference (e.g., BNS-202511-001)',
  employee_id INT NOT NULL,
  payroll_period_id INT DEFAULT NULL COMMENT 'Link to specific payroll period',
  bonus_type ENUM('performance', 'annual', 'festival', 'project', 'attendance', 'other') DEFAULT 'performance',
  bonus_name VARCHAR(255) NOT NULL COMMENT 'Bonus description',
  amount DECIMAL(10,2) NOT NULL,
  bonus_date DATE NOT NULL COMMENT 'Date bonus was awarded',
  remarks TEXT DEFAULT NULL,
  status ENUM('pending', 'approved', 'paid', 'cancelled') DEFAULT 'pending',
  approved_by INT DEFAULT NULL,
  approved_date DATETIME DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  created_by INT DEFAULT NULL,
  FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  FOREIGN KEY (payroll_period_id) REFERENCES payroll_periods(id) ON DELETE SET NULL,
  FOREIGN KEY (approved_by) REFERENCES admins(id) ON DELETE SET NULL,
  FOREIGN KEY (created_by) REFERENCES admins(id) ON DELETE SET NULL,
  INDEX idx_employee (employee_id),
  INDEX idx_period (payroll_period_id),
  INDEX idx_status (status),
  INDEX idx_bonus_date (bonus_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Employee bonuses (performance, annual, festival, etc.)';

-- ============================================================================
-- 3. EMPLOYEE COMMISSIONS
-- ============================================================================
-- Purpose: Track sales commissions per employee for specific payroll periods
-- Employee-specific: Usually only sales staff
-- Period-specific: Linked to specific payroll period
-- Conditional display: Only show in payslip if commission exists for that period

CREATE TABLE IF NOT EXISTS employee_commissions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  commission_number VARCHAR(50) UNIQUE NOT NULL COMMENT 'Unique commission reference (e.g., COM-202511-001)',
  employee_id INT NOT NULL,
  payroll_period_id INT DEFAULT NULL COMMENT 'Link to specific payroll period',
  commission_type ENUM('sales', 'project', 'referral', 'other') DEFAULT 'sales',
  commission_name VARCHAR(255) NOT NULL COMMENT 'Commission description',
  amount DECIMAL(10,2) NOT NULL,
  commission_date DATE NOT NULL COMMENT 'Date commission was earned',
  remarks TEXT DEFAULT NULL,
  status ENUM('pending', 'approved', 'paid', 'cancelled') DEFAULT 'pending',
  approved_by INT DEFAULT NULL,
  approved_date DATETIME DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  created_by INT DEFAULT NULL,
  FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  FOREIGN KEY (payroll_period_id) REFERENCES payroll_periods(id) ON DELETE SET NULL,
  FOREIGN KEY (approved_by) REFERENCES admins(id) ON DELETE SET NULL,
  FOREIGN KEY (created_by) REFERENCES admins(id) ON DELETE SET NULL,
  INDEX idx_employee (employee_id),
  INDEX idx_period (payroll_period_id),
  INDEX idx_status (status),
  INDEX idx_commission_date (commission_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Employee sales commissions';

-- ============================================================================
-- 4. EMPLOYEE LOANS
-- ============================================================================
-- Purpose: Track employee loans with fixed monthly installments
-- Employee-specific: Only employees with loans
-- Auto-deduct: System automatically deducts monthly installment from payroll
-- Auto-track balance: System updates remaining_balance after each deduction
-- Conditional display: Only show in payslip if active loan exists

CREATE TABLE IF NOT EXISTS employee_loans (
  id INT AUTO_INCREMENT PRIMARY KEY,
  loan_number VARCHAR(50) UNIQUE NOT NULL COMMENT 'Unique loan reference (e.g., LON-202511-001)',
  employee_id INT NOT NULL,
  loan_amount DECIMAL(10,2) NOT NULL COMMENT 'Original loan amount',
  monthly_installment DECIMAL(10,2) NOT NULL COMMENT 'Fixed monthly installment amount',
  remaining_balance DECIMAL(10,2) NOT NULL COMMENT 'Current outstanding balance (auto-updated)',
  total_installments INT NOT NULL COMMENT 'Total number of installments',
  paid_installments INT DEFAULT 0 COMMENT 'Number of installments already paid (auto-updated)',
  start_date DATE NOT NULL COMMENT 'Date first installment starts',
  loan_date DATE NOT NULL COMMENT 'Date loan was disbursed',
  purpose VARCHAR(255) DEFAULT NULL COMMENT 'Loan purpose/reason',
  remarks TEXT DEFAULT NULL,
  status ENUM('pending', 'active', 'completed', 'cancelled') DEFAULT 'pending',
  approved_by INT DEFAULT NULL,
  approved_date DATETIME DEFAULT NULL,
  completed_date DATE DEFAULT NULL COMMENT 'Date loan was fully paid',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  created_by INT DEFAULT NULL,
  FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  FOREIGN KEY (approved_by) REFERENCES admins(id) ON DELETE SET NULL,
  FOREIGN KEY (created_by) REFERENCES admins(id) ON DELETE SET NULL,
  INDEX idx_employee (employee_id),
  INDEX idx_status (status),
  INDEX idx_start_date (start_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Employee loans with fixed monthly installments';

-- ============================================================================
-- 5. EMPLOYEE ADVANCES
-- ============================================================================
-- Purpose: Track salary advances with DYNAMIC repayment periods
-- Employee-specific: Only employees with advances
-- Dynamic repayment: Admin can set repayment_months (1, 2, 3, 6, 12, etc.)
-- Auto-calculate: System calculates monthly_deduction = amount / repayment_months
-- Auto-deduct: System automatically deducts from payroll
-- Auto-track balance: System updates remaining_balance after each deduction
-- Conditional display: Only show in payslip if active advance exists

CREATE TABLE IF NOT EXISTS employee_advances (
  id INT AUTO_INCREMENT PRIMARY KEY,
  advance_number VARCHAR(50) UNIQUE NOT NULL COMMENT 'Unique advance reference (e.g., ADV-202511-001)',
  employee_id INT NOT NULL,
  advance_amount DECIMAL(10,2) NOT NULL COMMENT 'Original advance amount',
  repayment_months INT NOT NULL COMMENT 'Number of months to repay (DYNAMIC: 1, 2, 3, 6, 12, etc.)',
  monthly_deduction DECIMAL(10,2) NOT NULL COMMENT 'Monthly deduction amount (auto-calculated from amount/repayment_months)',
  remaining_balance DECIMAL(10,2) NOT NULL COMMENT 'Current outstanding balance (auto-updated)',
  paid_months INT DEFAULT 0 COMMENT 'Number of months already deducted (auto-updated)',
  start_date DATE NOT NULL COMMENT 'Date first deduction starts (usually next month after advance given)',
  advance_date DATE NOT NULL COMMENT 'Date advance was given to employee',
  reason VARCHAR(255) DEFAULT NULL COMMENT 'Advance reason',
  remarks TEXT DEFAULT NULL,
  status ENUM('pending', 'active', 'completed', 'cancelled') DEFAULT 'pending',
  approved_by INT DEFAULT NULL,
  approved_date DATETIME DEFAULT NULL,
  completed_date DATE DEFAULT NULL COMMENT 'Date advance was fully recovered',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  created_by INT DEFAULT NULL,
  FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  FOREIGN KEY (approved_by) REFERENCES admins(id) ON DELETE SET NULL,
  FOREIGN KEY (created_by) REFERENCES admins(id) ON DELETE SET NULL,
  INDEX idx_employee (employee_id),
  INDEX idx_status (status),
  INDEX idx_start_date (start_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Employee salary advances with dynamic repayment periods';

-- ============================================================================
-- 6. INSERT PERMISSIONS FOR NEW MODULES
-- ============================================================================

-- Allowances permissions
INSERT IGNORE INTO permissions (module, action, category, description) VALUES
('allowances', 'view', 'human_resources', 'View employee allowances'),
('allowances', 'create', 'human_resources', 'Create employee allowances'),
('allowances', 'update', 'human_resources', 'Update employee allowances'),
('allowances', 'delete', 'human_resources', 'Delete employee allowances');

-- Bonuses permissions
INSERT IGNORE INTO permissions (module, action, category, description) VALUES
('bonuses', 'view', 'human_resources', 'View employee bonuses'),
('bonuses', 'create', 'human_resources', 'Create employee bonuses'),
('bonuses', 'approve', 'human_resources', 'Approve employee bonuses'),
('bonuses', 'update', 'human_resources', 'Update employee bonuses'),
('bonuses', 'delete', 'human_resources', 'Delete employee bonuses');

-- Commissions permissions
INSERT IGNORE INTO permissions (module, action, category, description) VALUES
('commissions', 'view', 'human_resources', 'View employee commissions'),
('commissions', 'create', 'human_resources', 'Create employee commissions'),
('commissions', 'approve', 'human_resources', 'Approve employee commissions'),
('commissions', 'update', 'human_resources', 'Update employee commissions'),
('commissions', 'delete', 'human_resources', 'Delete employee commissions');

-- Loans permissions
INSERT IGNORE INTO permissions (module, action, category, description) VALUES
('loans', 'view', 'human_resources', 'View employee loans'),
('loans', 'create', 'human_resources', 'Create employee loans'),
('loans', 'approve', 'human_resources', 'Approve employee loans'),
('loans', 'update', 'human_resources', 'Update employee loans'),
('loans', 'delete', 'human_resources', 'Delete employee loans');

-- Advances permissions
INSERT IGNORE INTO permissions (module, action, category, description) VALUES
('advances', 'view', 'human_resources', 'View employee advances'),
('advances', 'create', 'human_resources', 'Create employee advances'),
('advances', 'approve', 'human_resources', 'Approve employee advances'),
('advances', 'update', 'human_resources', 'Update employee advances'),
('advances', 'delete', 'human_resources', 'Delete employee advances');

-- ============================================================================
-- 7. ASSIGN ALL NEW PERMISSIONS TO SUPER ADMIN ROLE
-- ============================================================================

INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT 1, id FROM permissions 
WHERE module IN ('allowances', 'bonuses', 'commissions', 'loans', 'advances')
AND id NOT IN (SELECT permission_id FROM role_permissions WHERE role_id = 1);

-- ============================================================================
-- SUMMARY
-- ============================================================================
-- Tables Created:
--   1. employee_allowances - Monthly allowances (housing, transport, meal, other)
--   2. employee_bonuses - One-time bonuses (performance, annual, festival)
--   3. employee_commissions - Sales commissions
--   4. employee_loans - Loans with fixed installments
--   5. employee_advances - Advances with dynamic repayment
--
-- Permissions Created: 23 permissions (view, create, update, delete, approve)
-- All assigned to Super Admin role (role_id = 1)
-- ============================================================================

