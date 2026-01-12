-- Add converted_to_invoice_id column to sales_pre_quotations
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = 'ansar'
  AND TABLE_NAME = 'sales_pre_quotations'
  AND COLUMN_NAME = 'converted_to_invoice_id');

SET @sql = IF(@col_exists = 0,
  'ALTER TABLE sales_pre_quotations ADD COLUMN converted_to_invoice_id INT NULL COMMENT ''Link to sales invoice if converted'' AFTER status',
  'SELECT "Column converted_to_invoice_id already exists in sales_pre_quotations" AS message');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

