-- Create cash_sales table
CREATE TABLE IF NOT EXISTS cash_sales (
  id INT PRIMARY KEY AUTO_INCREMENT,
  receipt_no VARCHAR(50) UNIQUE NOT NULL,
  receipt_date DATE NOT NULL,
  
  -- Customer
  customer_id INT NOT NULL,
  customer_code VARCHAR(50),
  customer_name VARCHAR(255),
  customer_address TEXT,
  
  -- Contact
  contact_person VARCHAR(255),
  contact_phone VARCHAR(50),
  
  -- Currency
  currency VARCHAR(10) DEFAULT 'MYR',
  exchange_rate DECIMAL(15,6) DEFAULT 1.000000,
  
  -- Payment Details
  payment_method ENUM('Cash', 'Cheque', 'Credit Card', 'EFT', 'E-Wallet', 'Others') NOT NULL DEFAULT 'Cash',
  reference_no VARCHAR(100) COMMENT 'Cheque No, Transaction ID, etc.',
  deposit_to_account_id INT COMMENT 'FK to chart_of_accounts (Cash/Bank accounts)',
  deposit_to_account_code VARCHAR(50),
  deposit_to_account_name VARCHAR(255),
  
  -- Other Details
  location VARCHAR(255),
  salesperson VARCHAR(255),
  tags TEXT,
  remark TEXT,
  
  -- Amounts
  subtotal DECIMAL(15,2) DEFAULT 0,
  tax_amount DECIMAL(15,2) DEFAULT 0,
  total_amount DECIMAL(15,2) DEFAULT 0,
  tax_mode ENUM('inclusive', 'exclusive') DEFAULT 'exclusive',
  
  -- Status
  status ENUM('draft', 'approved', 'cancelled') DEFAULT 'draft',
  
  -- Source Document Tracking
  source_type ENUM('direct', 'quotation', 'sales_order', 'delivery_order') DEFAULT 'direct',
  source_quotation_id INT NULL COMMENT 'FK to sales_quotations',
  source_sales_order_id INT NULL COMMENT 'FK to sales_orders',
  source_delivery_order_id INT NULL COMMENT 'FK to delivery_orders',
  
  -- LHDN e-Invoice fields
  einvoice_status ENUM('not_submitted', 'submitted', 'validated', 'cancelled', 'rejected', 'failed') DEFAULT 'not_submitted',
  einvoice_submission_id INT NULL,
  einvoice_uuid VARCHAR(255),
  einvoice_qr_code TEXT,
  einvoice_validation_link TEXT,
  einvoice_submitted_at TIMESTAMP NULL,
  einvoice_validated_at TIMESTAMP NULL,
  
  -- Accounting
  control_account_id INT NULL COMMENT 'Debtors Control Account',
  
  -- Audit
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  FOREIGN KEY (customer_id) REFERENCES customers(id),
  FOREIGN KEY (deposit_to_account_id) REFERENCES chart_of_accounts(id),
  FOREIGN KEY (source_quotation_id) REFERENCES sales_quotations(id),
  FOREIGN KEY (source_sales_order_id) REFERENCES sales_orders(id),
  FOREIGN KEY (source_delivery_order_id) REFERENCES delivery_orders(id),
  
  INDEX idx_receipt_no (receipt_no),
  INDEX idx_customer (customer_id),
  INDEX idx_receipt_date (receipt_date),
  INDEX idx_status (status),
  INDEX idx_einvoice_status (einvoice_status),
  INDEX idx_deposit_to_account (deposit_to_account_id),
  INDEX idx_source_quotation (source_quotation_id),
  INDEX idx_source_sales_order (source_sales_order_id),
  INDEX idx_source_delivery_order (source_delivery_order_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create cash_sales_items table
CREATE TABLE IF NOT EXISTS cash_sales_items (
  id INT PRIMARY KEY AUTO_INCREMENT,
  cash_sale_id INT NOT NULL,
  line_no INT NOT NULL,
  
  -- Product
  product_id INT,
  item_code VARCHAR(100),
  description TEXT,
  
  -- Quantity & UOM
  quantity DECIMAL(15,3) DEFAULT 1,
  uom VARCHAR(50),
  
  -- Pricing
  unit_price DECIMAL(15,2) DEFAULT 0,
  discount_percent DECIMAL(5,2) DEFAULT 0,
  discount_amount DECIMAL(15,2) DEFAULT 0,
  
  -- Tax
  tax_code_id INT,
  tax_code VARCHAR(50),
  tax_rate DECIMAL(5,2) DEFAULT 0,
  tax_amount DECIMAL(15,2) DEFAULT 0,
  
  -- Total
  line_total DECIMAL(15,2) DEFAULT 0,
  
  -- Audit
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  FOREIGN KEY (cash_sale_id) REFERENCES cash_sales(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id),
  FOREIGN KEY (tax_code_id) REFERENCES accounting_tax(id),
  
  INDEX idx_cash_sale (cash_sale_id),
  INDEX idx_product (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Add converted_to_cash_sale_id to source tables (if not exists)
-- Check and add for sales_quotations
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'sales_quotations' AND COLUMN_NAME = 'converted_to_cash_sale_id');
SET @sql = IF(@col_exists = 0,
  'ALTER TABLE sales_quotations ADD COLUMN converted_to_cash_sale_id INT NULL COMMENT ''FK to cash_sales'', ADD INDEX idx_converted_to_cash_sale (converted_to_cash_sale_id)',
  'SELECT ''Column already exists'' AS message');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Check and add for sales_orders
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'sales_orders' AND COLUMN_NAME = 'converted_to_cash_sale_id');
SET @sql = IF(@col_exists = 0,
  'ALTER TABLE sales_orders ADD COLUMN converted_to_cash_sale_id INT NULL COMMENT ''FK to cash_sales'', ADD INDEX idx_converted_to_cash_sale (converted_to_cash_sale_id)',
  'SELECT ''Column already exists'' AS message');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Check and add for delivery_orders
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'delivery_orders' AND COLUMN_NAME = 'converted_to_cash_sale_id');
SET @sql = IF(@col_exists = 0,
  'ALTER TABLE delivery_orders ADD COLUMN converted_to_cash_sale_id INT NULL COMMENT ''FK to cash_sales'', ADD INDEX idx_converted_to_cash_sale (converted_to_cash_sale_id)',
  'SELECT ''Column already exists'' AS message');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Update document number configuration (already exists in create_accounting_document_numbers.sql)
-- Just ensure it's there
INSERT INTO accounting_document_numbers (module, type, document_number_label, prefix, next_number, padding)
VALUES ('SALES', 'Cash Sales', 'Receipt No', 'CS-', 'CS-0001', 4)
ON DUPLICATE KEY UPDATE document_number_label = 'Receipt No';

