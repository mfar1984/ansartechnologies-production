-- Update any existing 'sent' status to 'approved' FIRST
UPDATE sales_quotations SET status = 'draft' WHERE status = 'sent';

-- Fix sales_quotations status ENUM to include 'approved'
ALTER TABLE sales_quotations
MODIFY COLUMN status ENUM('draft', 'approved', 'rejected', 'cancelled') DEFAULT 'draft';

-- Now update draft to approved (these were the 'sent' ones)
UPDATE sales_quotations SET status = 'approved' WHERE status = 'draft';

