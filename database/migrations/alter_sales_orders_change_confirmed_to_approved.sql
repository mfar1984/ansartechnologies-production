-- Change sales_orders status from 'confirmed' to 'approved'

-- Step 1: Add temporary column to track which records were 'confirmed'
ALTER TABLE sales_orders ADD COLUMN temp_was_confirmed TINYINT(1) DEFAULT 0;

-- Step 2: Mark confirmed records
UPDATE sales_orders SET temp_was_confirmed = 1 WHERE status = 'confirmed';

-- Step 3: Update confirmed to draft temporarily
UPDATE sales_orders SET status = 'draft' WHERE status = 'confirmed';

-- Step 4: Alter ENUM to replace 'confirmed' with 'approved'
ALTER TABLE sales_orders
MODIFY COLUMN status ENUM('draft', 'approved', 'processing', 'completed', 'cancelled') DEFAULT 'draft';

-- Step 5: Update marked records to 'approved'
UPDATE sales_orders SET status = 'approved' WHERE temp_was_confirmed = 1;

-- Step 6: Drop temporary column
ALTER TABLE sales_orders DROP COLUMN temp_was_confirmed;

