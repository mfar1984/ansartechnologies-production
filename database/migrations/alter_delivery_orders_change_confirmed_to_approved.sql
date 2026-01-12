-- Change delivery_orders status from 'confirmed' to 'approved'
-- This migration aligns Delivery Orders status with other modules (Quotations, Sales Orders, Pro-forma Invoices)

-- Step 1: Add temporary column to track if record was 'confirmed'
ALTER TABLE delivery_orders
ADD COLUMN temp_was_confirmed TINYINT(1) DEFAULT 0;

-- Step 2: Mark records that are currently 'confirmed'
UPDATE delivery_orders SET temp_was_confirmed = 1 WHERE status = 'confirmed';

-- Step 3: Change all 'confirmed' to 'draft' temporarily (to allow ENUM modification)
UPDATE delivery_orders SET status = 'draft' WHERE status = 'confirmed';

-- Step 4: Modify ENUM to use 'approved' instead of 'confirmed'
ALTER TABLE delivery_orders
MODIFY COLUMN status ENUM('draft', 'approved', 'delivered', 'cancelled') DEFAULT 'draft';

-- Step 5: Restore status to 'approved' for records that were 'confirmed'
UPDATE delivery_orders SET status = 'approved' WHERE temp_was_confirmed = 1;

-- Step 6: Drop temporary column
ALTER TABLE delivery_orders
DROP COLUMN temp_was_confirmed;

