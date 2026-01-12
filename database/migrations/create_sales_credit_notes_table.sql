-- Create sales_credit_notes table (header)
CREATE TABLE IF NOT EXISTS sales_credit_notes (
  id INT PRIMARY KEY AUTO_INCREMENT,
  
  -- Document Info
  credit_note_no VARCHAR(50) UNIQUE NOT NULL,
  credit_note_date DATE NOT NULL,
  
  -- Customer Info
  customer_id INT NOT NULL,
  customer_code VARCHAR(50),
  customer_name VARCHAR(255),
  customer_address TEXT,
  
  -- Contact Info
  contact_person VARCHAR(255),
  contact_phone VARCHAR(50),
  
  -- Reference to Original Invoice
  original_invoice_id INT COMMENT 'FK to sales_invoices',
  original_invoice_no VARCHAR(50),
  reason TEXT COMMENT 'Reason for credit note (e.g., damaged goods, wrong items)',
  
  -- Currency
  currency VARCHAR(10) DEFAULT 'MYR',
  exchange_rate DECIMAL(15,6) DEFAULT 1.000000,
  
  -- Payment Terms
  payment_term_id INT,
  payment_term_description VARCHAR(255),
  
  -- Location (for inventory tracking)
  location VARCHAR(255) COMMENT 'Warehouse/Branch location for stock return',
  
  -- Other Details
  salesperson VARCHAR(255),
  tags TEXT,
  remark TEXT,
  
  -- Amounts
  subtotal DECIMAL(15,2) DEFAULT 0.00,
  tax_amount DECIMAL(15,2) DEFAULT 0.00,
  total_amount DECIMAL(15,2) DEFAULT 0.00,
  tax_mode ENUM('exclusive', 'inclusive') DEFAULT 'exclusive',
  
  -- Status
  status ENUM('draft', 'approved', 'cancelled') DEFAULT 'draft',
  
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
  
  -- Audit Trail
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Indexes
  INDEX idx_credit_note_no (credit_note_no),
  INDEX idx_customer_id (customer_id),
  INDEX idx_credit_note_date (credit_note_date),
  INDEX idx_status (status),
  INDEX idx_einvoice_status (einvoice_status),
  INDEX idx_original_invoice (original_invoice_id),
  
  -- Foreign Keys
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE RESTRICT,
  FOREIGN KEY (original_invoice_id) REFERENCES sales_invoices(id) ON DELETE SET NULL,
  FOREIGN KEY (payment_term_id) REFERENCES accounting_payment_terms(id) ON DELETE SET NULL,
  FOREIGN KEY (control_account_id) REFERENCES chart_of_accounts(id) ON DELETE SET NULL,
  FOREIGN KEY (einvoice_submission_id) REFERENCES lhdn_einvoice_submissions(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create sales_credit_note_items table (line items)
CREATE TABLE IF NOT EXISTS sales_credit_note_items (
  id INT PRIMARY KEY AUTO_INCREMENT,
  
  -- Header Reference
  credit_note_id INT NOT NULL,
  
  -- Line Number
  line_no INT NOT NULL,
  
  -- Product Info (FK to products table)
  product_id INT,
  item_code VARCHAR(100),
  description TEXT,
  
  -- Quantity & UOM
  quantity DECIMAL(15,3) DEFAULT 1.000,
  uom VARCHAR(50),
  
  -- Pricing
  unit_price DECIMAL(15,2) DEFAULT 0.00,
  unit_cost DECIMAL(15,2) DEFAULT 0.00 COMMENT 'For inventory valuation',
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
  INDEX idx_credit_note_id (credit_note_id),
  INDEX idx_product_id (product_id),
  INDEX idx_line_no (line_no),
  
  -- Foreign Keys
  FOREIGN KEY (credit_note_id) REFERENCES sales_credit_notes(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
  FOREIGN KEY (tax_code_id) REFERENCES accounting_tax(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert document number configuration
INSERT INTO accounting_document_numbers (module, type, document_number_label, prefix, next_number, padding)
VALUES ('SALES', 'Sales Credit Note', 'Sales Credit Note No', 'SCN-', 'SCN-0001', 4)
ON DUPLICATE KEY UPDATE document_number_label = 'Sales Credit Note No';

