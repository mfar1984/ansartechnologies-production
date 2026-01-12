-- ========================================
-- PREVENT ALL DUPLICATE DATA ISSUES
-- Add UNIQUE constraints to critical tables
-- ========================================

-- 1. PUBLIC HOLIDAYS - Already fixed above
-- UNIQUE (date, name, type)

-- 2. CUSTOM HOLIDAYS - Prevent duplicate custom entries
ALTER TABLE custom_holidays
ADD UNIQUE KEY unique_custom_holiday (start_date, name, end_date);

-- 3. ROLE_PERMISSIONS - Prevent duplicate role-permission assignments
ALTER TABLE role_permissions
ADD UNIQUE KEY unique_role_permission (role_id, permission_id);

-- 4. ADMIN_ROLES - Prevent duplicate admin-role assignments
ALTER TABLE admin_roles
ADD UNIQUE KEY unique_admin_role (admin_id, role_id);

-- 5. PERMISSIONS - Prevent duplicate permission definitions
ALTER TABLE permissions
ADD UNIQUE KEY unique_permission_def (module, action);

-- 6. OVERTIME_APPLICATIONS - Prevent duplicate overtime numbers
ALTER TABLE overtime_applications
ADD UNIQUE KEY unique_overtime_number (overtime_number);

-- 7. LEAVE_APPLICATIONS - Check if unique constraint exists
-- ALTER TABLE leave_applications
-- ADD UNIQUE KEY unique_leave_number (leave_number);

-- 8. CLAIM_APPLICATIONS - Check if unique constraint exists
-- ALTER TABLE claim_applications  
-- ADD UNIQUE KEY unique_claim_number (claim_number);

-- 9. EXPENSES - Check if unique constraint exists
-- ALTER TABLE expenses
-- ADD UNIQUE KEY unique_expense_number (expense_number);

-- ========================================
-- VERIFICATION: Show all UNIQUE constraints
-- ========================================
SELECT 
  TABLE_NAME,
  INDEX_NAME,
  GROUP_CONCAT(COLUMN_NAME ORDER BY SEQ_IN_INDEX) as columns
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = 'ansar'
  AND NON_UNIQUE = 0
  AND INDEX_NAME != 'PRIMARY'
  AND TABLE_NAME IN (
    'public_holidays',
    'custom_holidays', 
    'role_permissions',
    'admin_roles',
    'permissions',
    'overtime_applications',
    'leave_applications',
    'claim_applications',
    'expenses'
  )
GROUP BY TABLE_NAME, INDEX_NAME
ORDER BY TABLE_NAME, INDEX_NAME;

