-- Create purchase_requests table (header)
CREATE TABLE IF NOT EXISTS purchase_requests (
  id INT AUTO_INCREMENT PRIMARY KEY,
  
  -- Document Info
  request_no VARCHAR(50) UNIQUE NOT NULL,
  request_date DATE NOT NULL,
  required_date DATE COMMENT 'Date when items are needed',
  
  -- Supplier Info (FK to suppliers table)
  supplier_id INT NOT NULL,
  supplier_code VARCHAR(50),
  supplier_name VARCHAR(255),
  supplier_address TEXT,
  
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
  department VARCHAR(255) COMMENT 'Requesting department',
  requester VARCHAR(255) COMMENT 'Person requesting',
  tags TEXT COMMENT 'Comma-separated tags',
  remark TEXT,
  purpose TEXT COMMENT 'Purpose of purchase',
  
  -- Amounts
  subtotal DECIMAL(15,2) DEFAULT 0.00,
  tax_amount DECIMAL(15,2) DEFAULT 0.00,
  total_amount DECIMAL(15,2) DEFAULT 0.00,
  tax_mode ENUM('inclusive', 'exclusive') DEFAULT 'exclusive',
  
  -- Status
  status ENUM('draft', 'approved', 'rejected', 'cancelled') DEFAULT 'draft',
  
  -- Approval Info
  approved_by INT NULL COMMENT 'Admin ID who approved',
  approved_at TIMESTAMP NULL,
  rejected_by INT NULL COMMENT 'Admin ID who rejected',
  rejected_at TIMESTAMP NULL,
  rejection_reason TEXT NULL,
  review_remarks TEXT NULL,
  
  -- Conversion tracking
  converted_to_po_id INT NULL COMMENT 'Link to purchase order if converted',
  conversion_status ENUM('not_converted', 'converted_to_po') DEFAULT 'not_converted',
  
  -- Audit Trail
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Indexes
  INDEX idx_request_no (request_no),
  INDEX idx_supplier_id (supplier_id),
  INDEX idx_request_date (request_date),
  INDEX idx_required_date (required_date),
  INDEX idx_status (status),
  INDEX idx_conversion_status (conversion_status),
  
  -- Foreign Keys
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE RESTRICT,
  FOREIGN KEY (payment_term_id) REFERENCES accounting_payment_terms(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create purchase_request_items table (line items)
CREATE TABLE IF NOT EXISTS purchase_request_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  
  -- Header Reference
  request_id INT NOT NULL,
  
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
  INDEX idx_request_id (request_id),
  INDEX idx_product_id (product_id),
  INDEX idx_line_no (line_no),
  
  -- Foreign Keys
  FOREIGN KEY (request_id) REFERENCES purchase_requests(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
  FOREIGN KEY (tax_code_id) REFERENCES accounting_tax(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

