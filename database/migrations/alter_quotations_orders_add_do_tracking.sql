-- Add delivery order tracking to sales_quotations
-- Check if column exists first, if not add it
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS 
  WHERE TABLE_SCHEMA = 'ansar' 
  AND TABLE_NAME = 'sales_quotations' 
  AND COLUMN_NAME = 'converted_to_do_id');

SET @sql = IF(@col_exists = 0,
  'ALTER TABLE sales_quotations ADD COLUMN converted_to_do_id INT NULL AFTER converted_to_so_id',
  'SELECT "Column converted_to_do_id already exists in sales_quotations" AS message');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

ALTER TABLE sales_quotations
MODIFY COLUMN conversion_status ENUM('not_converted', 'converted_to_so', 'converted_to_pi', 'converted_to_do') DEFAULT 'not_converted';

-- Add delivery order tracking to sales_orders (if not exists)
SET @col_exists2 = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS 
  WHERE TABLE_SCHEMA = 'ansar' 
  AND TABLE_NAME = 'sales_orders' 
  AND COLUMN_NAME = 'converted_to_do_id');

SET @sql2 = IF(@col_exists2 = 0,
  'ALTER TABLE sales_orders ADD COLUMN converted_to_do_id INT NULL AFTER source_quotation_id',
  'SELECT "Column converted_to_do_id already exists in sales_orders" AS message');
PREPARE stmt2 FROM @sql2;
EXECUTE stmt2;
DEALLOCATE PREPARE stmt2;

ALTER TABLE sales_orders
MODIFY COLUMN conversion_status ENUM('not_converted', 'converted_to_do', 'converted_to_invoice', 'converted_to_pi') DEFAULT 'not_converted';

