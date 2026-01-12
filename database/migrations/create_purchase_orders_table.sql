-- Create purchase_orders table (header)
CREATE TABLE IF NOT EXISTS purchase_orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  
  -- Document Info
  order_no VARCHAR(50) UNIQUE NOT NULL,
  order_date DATE NOT NULL,
  delivery_date DATE COMMENT 'Expected delivery date',
  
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
  department VARCHAR(100),
  requester VARCHAR(255),
  tags TEXT COMMENT 'Comma-separated tags',
  remark TEXT,
  purpose TEXT,
  
  -- Totals
  subtotal DECIMAL(15,2) DEFAULT 0.00,
  tax_amount DECIMAL(15,2) DEFAULT 0.00,
  total_amount DECIMAL(15,2) DEFAULT 0.00,
  tax_mode ENUM('exclusive', 'inclusive') DEFAULT 'exclusive',
  
  -- Status
  status ENUM('draft', 'approved', 'rejected', 'cancelled', 'completed') DEFAULT 'draft',
  
  -- Source Document (Transfer from Purchase Request)
  source_request_id INT COMMENT 'FK to purchase_requests.id if transferred from Purchase Request',
  
  -- Approval Info
  approved_by INT,
  approved_at TIMESTAMP NULL,
  review_remarks TEXT,
  rejection_reason TEXT,
  
  -- Audit Trail
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Indexes
  INDEX idx_order_no (order_no),
  INDEX idx_supplier_id (supplier_id),
  INDEX idx_order_date (order_date),
  INDEX idx_status (status),
  INDEX idx_source_request (source_request_id),
  
  -- Foreign Keys
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE RESTRICT,
  FOREIGN KEY (payment_term_id) REFERENCES accounting_payment_terms(id) ON DELETE SET NULL,
  FOREIGN KEY (source_request_id) REFERENCES purchase_requests(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create purchase_order_items table (line items)
CREATE TABLE IF NOT EXISTS purchase_order_items (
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
  
  -- Audit Trail
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Indexes
  INDEX idx_order_id (order_id),
  INDEX idx_product_id (product_id),
  
  -- Foreign Keys
  FOREIGN KEY (order_id) REFERENCES purchase_orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
  FOREIGN KEY (tax_code_id) REFERENCES accounting_tax(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert document number configuration for Purchase Orders
INSERT INTO accounting_document_numbers (module, type, prefix, next_number, last_number_used, padding, document_number_label, created_at)
VALUES ('PURCHASES', 'Purchase Order', 'PO', 'PO0001', NULL, 4, 'Purchase Order No.', NOW())
ON DUPLICATE KEY UPDATE updated_at = NOW();

