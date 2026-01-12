-- ============================================
-- INITIALIZE LEAVE BALANCES FOR EXISTING EMPLOYEES
-- ============================================
-- Purpose: Create leave balances for all active employees who don't have them
-- Run this ONCE after creating the leave management system
-- ============================================

USE ansar;

-- Set current year
SET @current_year = YEAR(CURDATE());

-- Initialize leave balances for all active employees
-- This will create balances for each active leave type
INSERT INTO leave_balances (employee_id, leave_type_id, year, total_days, used_days, carried_forward)
SELECT 
    e.id as employee_id,
    lt.id as leave_type_id,
    @current_year as year,
    lt.days_per_year as total_days,
    0 as used_days,
    0 as carried_forward
FROM employees e
CROSS JOIN leave_types lt
WHERE e.status = 'active'
  AND lt.status = 'active'
  AND lt.days_per_year > 0
  AND NOT EXISTS (
    SELECT 1 FROM leave_balances lb
    WHERE lb.employee_id = e.id
      AND lb.leave_type_id = lt.id
      AND lb.year = @current_year
  );

-- Show results
SELECT 
    e.employee_id,
    e.full_name,
    lt.code as leave_type,
    lt.name as leave_type_name,
    lb.total_days,
    lb.remaining_days,
    lb.year
FROM leave_balances lb
JOIN employees e ON lb.employee_id = e.id
JOIN leave_types lt ON lb.leave_type_id = lt.id
WHERE e.status = 'active'
  AND lb.year = @current_year
ORDER BY e.employee_id, lt.code;

-- Summary
SELECT 
    'Total Active Employees' as metric,
    COUNT(DISTINCT e.id) as count
FROM employees e
WHERE e.status = 'active'
UNION ALL
SELECT 
    'Employees with Leave Balances' as metric,
    COUNT(DISTINCT lb.employee_id) as count
FROM leave_balances lb
JOIN employees e ON lb.employee_id = e.id
WHERE e.status = 'active'
  AND lb.year = @current_year
UNION ALL
SELECT 
    'Total Leave Balance Records' as metric,
    COUNT(*) as count
FROM leave_balances lb
WHERE lb.year = @current_year;

