-- Create supplier_invoices table (header)
CREATE TABLE IF NOT EXISTS supplier_invoices (
  id INT PRIMARY KEY AUTO_INCREMENT,
  
  -- Document Info
  invoice_no VARCHAR(50) UNIQUE NOT NULL COMMENT 'Our internal invoice number',
  invoice_date DATE NOT NULL,
  due_date DATE,
  
  -- Supplier Info
  supplier_id INT NOT NULL,
  supplier_code VARCHAR(50),
  supplier_name VARCHAR(255),
  supplier_address TEXT,

  -- Delivery Order Reference
  delivery_order_no VARCHAR(100) COMMENT 'Delivery order number from supplier',
  
  -- Contact Info
  contact_person VARCHAR(255),
  contact_phone VARCHAR(50),
  
  -- Currency
  currency VARCHAR(10) DEFAULT 'MYR',
  exchange_rate DECIMAL(15,6) DEFAULT 1.000000,
  
  -- Payment Terms
  payment_term_id INT,
  payment_term_description VARCHAR(255),
  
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
  status ENUM('draft', 'approved', 'rejected', 'cancelled') DEFAULT 'draft',
  
  -- Source Document Tracking
  source_type ENUM('direct', 'from_grn') DEFAULT 'direct',
  source_grn_id INT NULL COMMENT 'FK to goods_received_notes if created from GRN',
  
  -- Accounting
  control_account_id INT NULL COMMENT 'Creditors Control Account',
  
  -- Approval
  approved_by INT NULL,
  approved_at TIMESTAMP NULL,
  rejected_by INT NULL,
  rejected_at TIMESTAMP NULL,
  rejection_reason TEXT,
  
  -- Audit
  created_by INT DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Indexes
  INDEX idx_invoice_no (invoice_no),
  INDEX idx_supplier_id (supplier_id),
  INDEX idx_invoice_date (invoice_date),
  INDEX idx_status (status),
  INDEX idx_source_grn (source_grn_id),
  
  -- Foreign Keys
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE RESTRICT,
  FOREIGN KEY (payment_term_id) REFERENCES accounting_payment_terms(id) ON DELETE SET NULL,
  FOREIGN KEY (source_grn_id) REFERENCES goods_received_notes(id) ON DELETE SET NULL
  -- Note: approved_by, rejected_by, created_by do NOT have foreign key constraints
  -- They store admin IDs from admins table, but no FK to allow flexibility
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create supplier_invoice_items table (line items)
CREATE TABLE IF NOT EXISTS supplier_invoice_items (
  id INT PRIMARY KEY AUTO_INCREMENT,
  invoice_id INT NOT NULL,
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
  
  -- Indexes
  INDEX idx_invoice (invoice_id),
  INDEX idx_product (product_id),
  
  -- Foreign Keys
  FOREIGN KEY (invoice_id) REFERENCES supplier_invoices(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
  FOREIGN KEY (tax_code_id) REFERENCES accounting_tax(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert document number configuration
INSERT INTO accounting_document_numbers (module, type, document_number_label, prefix, next_number, padding)
VALUES ('PURCHASES', 'Supplier Invoice', 'Supplier Invoice No', 'VI-', 'VI-0001', 4)
ON DUPLICATE KEY UPDATE document_number_label = 'Supplier Invoice No';

