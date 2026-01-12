-- Create sales_invoices table
CREATE TABLE IF NOT EXISTS sales_invoices (
  id INT PRIMARY KEY AUTO_INCREMENT,
  invoice_no VARCHAR(50) UNIQUE NOT NULL,
  invoice_date DATE NOT NULL,
  due_date DATE,
  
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
  status ENUM('draft', 'approved', 'paid', 'cancelled') DEFAULT 'draft',
  
  -- Source tracking (5 sources)
  source_type ENUM('pre_quotation', 'quotation', 'sales_order', 'delivery_order', 'proforma_invoice', 'direct') DEFAULT 'direct',
  source_pre_quotation_id INT NULL,
  source_quotation_id INT NULL,
  source_sales_order_id INT NULL,
  source_delivery_order_id INT NULL,
  source_proforma_invoice_id INT NULL,
  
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
  FOREIGN KEY (payment_term_id) REFERENCES accounting_payment_terms(id),
  FOREIGN KEY (source_pre_quotation_id) REFERENCES sales_pre_quotations(id),
  FOREIGN KEY (source_quotation_id) REFERENCES sales_quotations(id),
  FOREIGN KEY (source_sales_order_id) REFERENCES sales_orders(id),
  FOREIGN KEY (source_delivery_order_id) REFERENCES delivery_orders(id),
  FOREIGN KEY (source_proforma_invoice_id) REFERENCES proforma_invoices(id),
  FOREIGN KEY (einvoice_submission_id) REFERENCES lhdn_einvoice_submissions(id),
  
  INDEX idx_invoice_no (invoice_no),
  INDEX idx_customer (customer_id),
  INDEX idx_invoice_date (invoice_date),
  INDEX idx_status (status),
  INDEX idx_einvoice_status (einvoice_status),
  INDEX idx_source_pre_quotation (source_pre_quotation_id),
  INDEX idx_source_quotation (source_quotation_id),
  INDEX idx_source_sales_order (source_sales_order_id),
  INDEX idx_source_delivery_order (source_delivery_order_id),
  INDEX idx_source_proforma_invoice (source_proforma_invoice_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create sales_invoice_items table
CREATE TABLE IF NOT EXISTS sales_invoice_items (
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
  
  FOREIGN KEY (invoice_id) REFERENCES sales_invoices(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id),
  FOREIGN KEY (tax_code_id) REFERENCES accounting_tax(id),
  
  INDEX idx_invoice (invoice_id),
  INDEX idx_product (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert document number configuration
INSERT INTO accounting_document_numbers (module, type, document_number_label, prefix, next_number, padding)
VALUES ('SALES', 'Sales Invoice', 'Sales Invoice No', 'SI-', 'SI-0001', 4)
ON DUPLICATE KEY UPDATE document_number_label = 'Sales Invoice No';

