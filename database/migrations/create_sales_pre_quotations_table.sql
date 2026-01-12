-- Create sales_pre_quotations table (header)
CREATE TABLE IF NOT EXISTS sales_pre_quotations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  
  -- Document Info
  quotation_no VARCHAR(50) UNIQUE NOT NULL,
  quotation_date DATE NOT NULL,
  
  -- Customer Info (FK to customers table)
  customer_id INT NOT NULL,
  customer_code VARCHAR(50),
  customer_name VARCHAR(255),
  customer_address TEXT,
  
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
  
  -- Status
  status ENUM('draft', 'sent', 'accepted', 'rejected', 'expired') DEFAULT 'draft',
  
  -- Audit Trail
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Indexes
  INDEX idx_quotation_no (quotation_no),
  INDEX idx_customer_id (customer_id),
  INDEX idx_quotation_date (quotation_date),
  INDEX idx_status (status),
  
  -- Foreign Keys
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE RESTRICT,
  FOREIGN KEY (payment_term_id) REFERENCES accounting_payment_terms(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create sales_pre_quotation_items table (line items)
CREATE TABLE IF NOT EXISTS sales_pre_quotation_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  
  -- Header Reference
  pre_quotation_id INT NOT NULL,
  
  -- Line Number
  line_no INT NOT NULL,
  
  -- Product Info (FK to products table)
  product_id INT,
  item_code VARCHAR(50),
  description TEXT,
  
  -- Quantity & UOM
  quantity DECIMAL(15,3) DEFAULT 1.000,
  uom VARCHAR(50),
  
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
  INDEX idx_pre_quotation_id (pre_quotation_id),
  INDEX idx_product_id (product_id),
  INDEX idx_line_no (line_no),
  
  -- Foreign Keys
  FOREIGN KEY (pre_quotation_id) REFERENCES sales_pre_quotations(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
  FOREIGN KEY (tax_code_id) REFERENCES accounting_tax(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Sample data will be added after customers are created

