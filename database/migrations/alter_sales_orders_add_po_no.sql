-- Add po_no field to sales_orders table
ALTER TABLE sales_orders
  ADD COLUMN po_no VARCHAR(100) AFTER order_date;

-- Drop indexes first
ALTER TABLE sales_orders
  DROP INDEX idx_delivery_date,
  DROP INDEX idx_delivery_status;

-- Remove delivery fields from sales_orders table
ALTER TABLE sales_orders
  DROP COLUMN delivery_date,
  DROP COLUMN delivery_address,
  DROP COLUMN delivery_status;

-- Remove delivered_quantity from sales_order_items
ALTER TABLE sales_order_items
  DROP COLUMN delivered_quantity;

