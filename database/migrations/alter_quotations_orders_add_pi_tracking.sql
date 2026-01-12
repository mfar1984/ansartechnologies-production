-- Add proforma invoice tracking to sales_quotations
ALTER TABLE sales_quotations
ADD COLUMN converted_to_pi_id INT NULL AFTER converted_to_so_id;

ALTER TABLE sales_quotations
MODIFY COLUMN conversion_status ENUM('not_converted', 'converted_to_so', 'converted_to_pi') DEFAULT 'not_converted';

-- Add proforma invoice tracking to sales_orders
ALTER TABLE sales_orders
ADD COLUMN converted_to_pi_id INT NULL AFTER source_quotation_id;

ALTER TABLE sales_orders
MODIFY COLUMN conversion_status ENUM('not_converted', 'converted_to_do', 'converted_to_invoice', 'converted_to_pi') DEFAULT 'not_converted';

