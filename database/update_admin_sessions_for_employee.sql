-- Add employee_id column to admin_sessions table for employee login support

USE ansar;

-- Check if employee_id column exists, if not add it
SET @column_exists = (
    SELECT COUNT(*)
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = 'ansar'
    AND TABLE_NAME = 'admin_sessions'
    AND COLUMN_NAME = 'employee_id'
);

SET @sql = IF(@column_exists = 0,
    'ALTER TABLE admin_sessions ADD COLUMN employee_id INT NULL AFTER client_id',
    'SELECT "Column employee_id already exists" as message'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Update the user_type enum to include 'employee'
ALTER TABLE admin_sessions
MODIFY COLUMN user_type ENUM('admin', 'client', 'employee') DEFAULT 'admin';

SELECT 'Admin sessions table updated successfully for employee login!' as message;

