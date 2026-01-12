-- ============================================
-- FIX HR PERMISSIONS STRUCTURE
-- ============================================
-- Purpose: Standardize all HR permissions and add missing submodules
-- Date: 2025-11-01
-- ============================================

-- ============================================
-- STEP 1: UPDATE ALL HR PERMISSIONS TO USE 'human_resources' CATEGORY
-- ============================================

-- Update employees & departments to human_resources
UPDATE permissions SET category = 'human_resources' WHERE module IN ('employees', 'departments');

-- Update NULL categories for HR modules
UPDATE permissions SET category = 'human_resources' WHERE module IN ('leave', 'claims', 'claim', 'overtime', 'expenses', 'payroll') AND category IS NULL;

-- ============================================
-- STEP 2: ADD MISSING SUBMODULE PERMISSIONS
-- ============================================

-- Department Management (already exists, just ensuring consistency)
INSERT INTO permissions (module, action, name, description, category) VALUES
('departments', 'view', 'departments_view', 'View department list', 'human_resources'),
('departments', 'create', 'departments_create', 'Create new department', 'human_resources'),
('departments', 'edit', 'departments_edit', 'Edit department', 'human_resources'),
('departments', 'delete', 'departments_delete', 'Delete department', 'human_resources'),
('departments', 'export', 'departments_export', 'Export departments data', 'human_resources')
ON DUPLICATE KEY UPDATE 
  name = VALUES(name),
  description = VALUES(description),
  category = VALUES(category);

-- Leave Types Management
INSERT INTO permissions (module, action, name, description, category) VALUES
('leave_types', 'view', 'leave_types_view', 'View leave types', 'human_resources'),
('leave_types', 'create', 'leave_types_create', 'Create leave types', 'human_resources'),
('leave_types', 'edit', 'leave_types_edit', 'Edit leave types', 'human_resources'),
('leave_types', 'delete', 'leave_types_delete', 'Delete leave types', 'human_resources'),
('leave_types', 'export', 'leave_types_export', 'Export leave types data', 'human_resources')
ON DUPLICATE KEY UPDATE 
  name = VALUES(name),
  description = VALUES(description),
  category = VALUES(category);

-- Claim Types Management
INSERT INTO permissions (module, action, name, description, category) VALUES
('claim_types', 'view', 'claim_types_view', 'View claim types', 'human_resources'),
('claim_types', 'create', 'claim_types_create', 'Create claim types', 'human_resources'),
('claim_types', 'edit', 'claim_types_edit', 'Edit claim types', 'human_resources'),
('claim_types', 'delete', 'claim_types_delete', 'Delete claim types', 'human_resources'),
('claim_types', 'export', 'claim_types_export', 'Export claim types data', 'human_resources')
ON DUPLICATE KEY UPDATE 
  name = VALUES(name),
  description = VALUES(description),
  category = VALUES(category);

-- Overtime Rates Management
INSERT INTO permissions (module, action, name, description, category) VALUES
('overtime_rates', 'view', 'overtime_rates_view', 'View overtime rates', 'human_resources'),
('overtime_rates', 'create', 'overtime_rates_create', 'Create overtime rates', 'human_resources'),
('overtime_rates', 'edit', 'overtime_rates_edit', 'Edit overtime rates', 'human_resources'),
('overtime_rates', 'delete', 'overtime_rates_delete', 'Delete overtime rates', 'human_resources'),
('overtime_rates', 'export', 'overtime_rates_export', 'Export overtime rates data', 'human_resources')
ON DUPLICATE KEY UPDATE 
  name = VALUES(name),
  description = VALUES(description),
  category = VALUES(category);

-- Expense Categories Management
INSERT INTO permissions (module, action, name, description, category) VALUES
('expense_categories', 'view', 'expense_categories_view', 'View expense categories', 'human_resources'),
('expense_categories', 'create', 'expense_categories_create', 'Create expense categories', 'human_resources'),
('expense_categories', 'edit', 'expense_categories_edit', 'Edit expense categories', 'human_resources'),
('expense_categories', 'delete', 'expense_categories_delete', 'Delete expense categories', 'human_resources'),
('expense_categories', 'export', 'expense_categories_export', 'Export expense categories data', 'human_resources')
ON DUPLICATE KEY UPDATE 
  name = VALUES(name),
  description = VALUES(description),
  category = VALUES(category);

-- ============================================
-- STEP 3: ASSIGN ALL NEW PERMISSIONS TO SUPER ADMIN
-- ============================================

SET @super_admin_role = (SELECT id FROM roles WHERE name = 'Super Admin' LIMIT 1);

INSERT INTO role_permissions (role_id, permission_id)
SELECT @super_admin_role, id
FROM permissions
WHERE module IN ('departments', 'leave_types', 'claim_types', 'overtime_rates', 'expense_categories')
ON DUPLICATE KEY UPDATE role_id = VALUES(role_id);

-- ============================================
-- STEP 4: VERIFY RESULTS
-- ============================================

SELECT 'HR Permissions Summary:' as '';
SELECT 
    module,
    COUNT(*) as permission_count,
    GROUP_CONCAT(DISTINCT action ORDER BY action) as actions,
    MAX(category) as category
FROM permissions
WHERE category = 'human_resources'
GROUP BY module
ORDER BY module;

-- ============================================
-- END OF SCRIPT
-- ============================================

