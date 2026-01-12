-- ============================================================================
-- ADD NEW COLUMNS TO payroll_records FOR ALLOWANCES, BONUS, COMMISSION, LOAN, ADVANCE
-- ============================================================================
-- This migration adds columns to store detailed compensation breakdown
-- Required before Phase 14 payroll processing integration
-- ============================================================================

USE ansar;

-- Add allowance breakdown columns
ALTER TABLE payroll_records
ADD COLUMN housing_allowance DECIMAL(10,2) DEFAULT 0 COMMENT 'Housing allowance amount' AFTER allowances,
ADD COLUMN transport_allowance DECIMAL(10,2) DEFAULT 0 COMMENT 'Transport allowance amount' AFTER housing_allowance,
ADD COLUMN meal_allowance DECIMAL(10,2) DEFAULT 0 AFTER transport_allowance,
ADD COLUMN other_allowances DECIMAL(10,2) DEFAULT 0 AFTER meal_allowance;

-- Add bonus and commission columns
ALTER TABLE payroll_records
ADD COLUMN bonus DECIMAL(10,2) DEFAULT 0 COMMENT 'Total approved bonuses for period' AFTER other_allowances,
ADD COLUMN commission DECIMAL(10,2) DEFAULT 0 COMMENT 'Total approved commissions for period' AFTER bonus;

-- Add loan and advance deduction columns
ALTER TABLE payroll_records
ADD COLUMN loan_deduction DECIMAL(10,2) DEFAULT 0 COMMENT 'Monthly loan installment deduction' AFTER commission,
ADD COLUMN advance_deduction DECIMAL(10,2) DEFAULT 0 COMMENT 'Monthly advance repayment deduction' AFTER loan_deduction;

-- Verify columns added
SELECT 
    COLUMN_NAME, 
    COLUMN_TYPE, 
    COLUMN_DEFAULT, 
    COLUMN_COMMENT
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'ansar' 
  AND TABLE_NAME = 'payroll_records'
  AND COLUMN_NAME IN (
    'housing_allowance', 'transport_allowance', 'meal_allowance', 'other_allowances',
    'bonus', 'commission', 'loan_deduction', 'advance_deduction'
  )
ORDER BY ORDINAL_POSITION;

-- ============================================================================
-- SUCCESS MESSAGE
-- ============================================================================
SELECT '✅ Payroll records columns added successfully!' AS status;
SELECT 'Ready for Phase 14 payroll processing integration' AS next_step;

