-- Create sales_orders table (header)
CREATE TABLE IF NOT EXISTS sales_orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  
  -- Document Info
  order_no VARCHAR(50) UNIQUE NOT NULL,
  order_date DATE NOT NULL,
  delivery_date DATE COMMENT 'Expected delivery date',
  
  -- Customer Info (FK to customers table)
  customer_id INT NOT NULL,
  customer_code VARCHAR(50),
  customer_name VARCHAR(255),
  customer_address TEXT COMMENT 'Billing address',
  
  -- Delivery Info
  delivery_address TEXT COMMENT 'Delivery address (can differ from billing)',
  
  -- Contact Info
  contact_person VARCHAR(255),
  contact_phone VARCHAR(50),
  
  -- Financial Info
  currency VARCHAR(10) DEFAULT 'MYR',
  exchange_rate DECIMAL(15,6) DEFAULT 1.000000,
  
  -- Terms & Conditions
  payment_term_id INT,
  payment_term_description VARCHAR(255),
  
  -- Additional Info
  location VARCHAR(100),
  salesperson VARCHAR(255),
  tags TEXT COMMENT 'Comma-separated tags',
  remark TEXT,
  
  -- Amounts
  subtotal DECIMAL(15,2) DEFAULT 0.00,
  tax_amount DECIMAL(15,2) DEFAULT 0.00,
  total_amount DECIMAL(15,2) DEFAULT 0.00,
  
  -- Tax Calculation Mode
  tax_mode ENUM('exclusive', 'inclusive') DEFAULT 'exclusive',
  
  -- Source & Conversion
  source_quotation_id INT NULL COMMENT 'Link to quotation if converted',
  converted_to_do_id INT NULL COMMENT 'Link to delivery order if converted',
  converted_to_invoice_id INT NULL COMMENT 'Link to sales invoice if converted',
  conversion_status ENUM('not_converted','converted_to_do','converted_to_invoice') DEFAULT 'not_converted',
  
  -- Delivery Status
  delivery_status ENUM('not_delivered', 'partially_delivered', 'fully_delivered') DEFAULT 'not_delivered',
  
  -- Status
  status ENUM('draft', 'confirmed', 'processing', 'completed', 'cancelled') DEFAULT 'draft',
  
  -- Audit Trail
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Indexes
  INDEX idx_order_no (order_no),
  INDEX idx_customer_id (customer_id),
  INDEX idx_order_date (order_date),
  INDEX idx_delivery_date (delivery_date),
  INDEX idx_status (status),
  INDEX idx_delivery_status (delivery_status),
  INDEX idx_source_quotation (source_quotation_id),
  
  -- Foreign Keys
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE RESTRICT,
  FOREIGN KEY (payment_term_id) REFERENCES accounting_payment_terms(id) ON DELETE SET NULL,
  FOREIGN KEY (source_quotation_id) REFERENCES sales_quotations(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create sales_order_items table (line items)
CREATE TABLE IF NOT EXISTS sales_order_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  
  -- Header Reference
  order_id INT NOT NULL,
  
  -- Line Number
  line_no INT NOT NULL,
  
  -- Product Info (FK to products table)
  product_id INT,
  item_code VARCHAR(50),
  description TEXT,
  
  -- Quantity & UOM
  quantity DECIMAL(15,3) DEFAULT 1.000,
  uom VARCHAR(50),
  
  -- Delivered Quantity (for tracking partial deliveries)
  delivered_quantity DECIMAL(15,3) DEFAULT 0.000,
  
  -- Pricing
  unit_price DECIMAL(15,2) DEFAULT 0.00,
  discount_percent DECIMAL(5,2) DEFAULT 0.00,
  discount_amount DECIMAL(15,2) DEFAULT 0.00,
  
  -- Tax
  tax_code_id INT,
  tax_code VARCHAR(50),
  tax_rate DECIMAL(5,2) DEFAULT 0.00,
  tax_amount DECIMAL(15,2) DEFAULT 0.00,
  
  -- Line Total
  line_total DECIMAL(15,2) DEFAULT 0.00,
  
  -- Audit
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Indexes
  INDEX idx_order_id (order_id),
  INDEX idx_product_id (product_id),
  INDEX idx_line_no (line_no),
  
  -- Foreign Keys
  FOREIGN KEY (order_id) REFERENCES sales_orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
  FOREIGN KEY (tax_code_id) REFERENCES accounting_tax(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert document number configuration for Sales Orders
INSERT INTO accounting_document_numbers (module, type, prefix, next_number, padding, document_number_label, created_at, updated_at)
VALUES ('SALES', 'Sales Order', 'SO-', 'SO-0001', 4, 'Sales Order No.', NOW(), NOW())
ON DUPLICATE KEY UPDATE updated_at = NOW();

