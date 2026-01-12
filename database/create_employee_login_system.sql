-- Employee Login System - Hybrid Approach
-- Add employee login capability using admins table
-- Similar to client_users approach for MyTicket

USE ansar;

-- Step 1: Add columns to admins table for employee login
ALTER TABLE admins
ADD COLUMN user_type ENUM('admin', 'employee') DEFAULT 'admin' AFTER username,
ADD COLUMN employee_id INT NULL AFTER user_type,
ADD COLUMN last_login TIMESTAMP NULL AFTER status;

-- Step 2: Add foreign key constraint
ALTER TABLE admins
ADD CONSTRAINT fk_admins_employee 
  FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE;

-- Step 3: Add indexes for performance
CREATE INDEX idx_user_type ON admins(user_type);
CREATE INDEX idx_employee_id ON admins(employee_id);

-- Step 4: Update existing admins to have user_type = 'admin'
UPDATE admins SET user_type = 'admin' WHERE user_type IS NULL;

SELECT 'Employee login system created successfully!' as message;
SELECT 'Admins table now supports both admin and employee user types' as info;

