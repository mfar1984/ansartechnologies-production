-- Add address_line_1 and address_line_2 columns to suppliers table

ALTER TABLE suppliers
ADD COLUMN billing_address_line_1 TEXT AFTER billing_address,
ADD COLUMN billing_address_line_2 TEXT AFTER billing_address_line_1,
ADD COLUMN delivery_address_line_1 TEXT AFTER delivery_address,
ADD COLUMN delivery_address_line_2 TEXT AFTER delivery_address_line_1;

-- Note: Keep billing_address and delivery_address for backward compatibility
-- New records will use address_line_1 and address_line_2
-- Old records will continue to use billing_address and delivery_address

