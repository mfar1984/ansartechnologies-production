-- Create supplier_debit_notes table (header)
-- Purpose: Track debit notes RECEIVED from suppliers (additional charges, delivery fees, late fees)
-- LHDN: Document Type 03 (Debit Note) - VALIDATION ONLY (not submission)

CREATE TABLE IF NOT EXISTS supplier_debit_notes (
  id INT PRIMARY KEY AUTO_INCREMENT,
  
  -- Document Info
  debit_note_no VARCHAR(50) UNIQUE NOT NULL COMMENT 'Our internal debit note number (SDN0001)',
  debit_note_date DATE NOT NULL,
  
  -- Supplier Info
  supplier_id INT NOT NULL,
  supplier_code VARCHAR(50),
  supplier_name VARCHAR(255),
  supplier_address TEXT,
  
  -- Contact Info
  contact_person VARCHAR(255),
  contact_phone VARCHAR(50),
  
  -- Reference to Original Supplier Invoice
  original_invoice_id INT COMMENT 'FK to supplier_invoices',
  original_invoice_no VARCHAR(50) COMMENT 'Our internal invoice number',
  supplier_original_invoice_no VARCHAR(100) COMMENT 'Supplier original invoice number',
  reason TEXT COMMENT 'Reason for debit note (e.g., delivery charges, installation fee, late payment)',
  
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
  
  -- Accounting
  control_account_id INT NULL COMMENT 'Creditors Control Account',
  
  -- Approval
  approved_by INT NULL,
  approved_at TIMESTAMP NULL,
  rejected_by INT NULL,
  rejected_at TIMESTAMP NULL,
  rejection_reason TEXT,
  
  -- LHDN e-Invoice Validation (RECEIVE from supplier)
  supplier_debit_note_no VARCHAR(100) COMMENT 'Supplier debit note number',
  lhdn_document_id VARCHAR(255) COMMENT 'LHDN Document UUID from supplier',
  lhdn_submission_uid VARCHAR(255),
  lhdn_long_id VARCHAR(255) COMMENT 'Long ID for validation link',
  lhdn_qr_code TEXT,
  lhdn_validation_link TEXT,
  lhdn_status ENUM('not_applicable', 'pending_validation', 'validated', 'invalid', 'rejected') DEFAULT 'not_applicable',
  lhdn_validated_at TIMESTAMP NULL,
  lhdn_error_message TEXT,
  
  -- Audit Trail
  created_by INT DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Indexes
  INDEX idx_debit_note_no (debit_note_no),
  INDEX idx_supplier_id (supplier_id),
  INDEX idx_debit_note_date (debit_note_date),
  INDEX idx_status (status),
  INDEX idx_lhdn_status (lhdn_status),
  INDEX idx_lhdn_document_id (lhdn_document_id),
  INDEX idx_original_invoice_id (original_invoice_id),
  
  -- Foreign Keys
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE RESTRICT,
  FOREIGN KEY (original_invoice_id) REFERENCES supplier_invoices(id) ON DELETE SET NULL,
  FOREIGN KEY (payment_term_id) REFERENCES accounting_payment_terms(id) ON DELETE SET NULL,
  FOREIGN KEY (control_account_id) REFERENCES chart_of_accounts(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create supplier_debit_note_items table (line items)
CREATE TABLE IF NOT EXISTS supplier_debit_note_items (
  id INT PRIMARY KEY AUTO_INCREMENT,
  
  -- Header Reference
  debit_note_id INT NOT NULL,
  
  -- Line Number
  line_no INT NOT NULL,
  
  -- Product Info (FK to products table) - Usually services/charges
  product_id INT,
  item_code VARCHAR(100),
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
  INDEX idx_debit_note_id (debit_note_id),
  INDEX idx_product_id (product_id),
  INDEX idx_line_no (line_no),
  
  -- Foreign Keys
  FOREIGN KEY (debit_note_id) REFERENCES supplier_debit_notes(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
  FOREIGN KEY (tax_code_id) REFERENCES accounting_tax(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

