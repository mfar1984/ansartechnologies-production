-- Create delivery_orders table
CREATE TABLE IF NOT EXISTS delivery_orders (
  id INT PRIMARY KEY AUTO_INCREMENT,
  do_no VARCHAR(50) UNIQUE NOT NULL,
  do_date DATE NOT NULL,
  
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
  status ENUM('draft', 'approved', 'delivered', 'cancelled') DEFAULT 'draft',
  
  -- Source tracking
  source_type ENUM('quotation', 'sales_order', 'direct') DEFAULT 'direct',
  source_quotation_id INT NULL,
  source_sales_order_id INT NULL,
  
  -- Conversion tracking
  converted_to_invoice_id INT NULL,
  conversion_status ENUM('not_converted', 'converted_to_invoice') DEFAULT 'not_converted',
  
  -- Audit
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  FOREIGN KEY (customer_id) REFERENCES customers(id),
  FOREIGN KEY (payment_term_id) REFERENCES accounting_payment_terms(id),
  FOREIGN KEY (source_quotation_id) REFERENCES sales_quotations(id),
  FOREIGN KEY (source_sales_order_id) REFERENCES sales_orders(id),
  
  INDEX idx_do_no (do_no),
  INDEX idx_customer (customer_id),
  INDEX idx_do_date (do_date),
  INDEX idx_status (status),
  INDEX idx_source_quotation (source_quotation_id),
  INDEX idx_source_sales_order (source_sales_order_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create delivery_order_items table
CREATE TABLE IF NOT EXISTS delivery_order_items (
  id INT PRIMARY KEY AUTO_INCREMENT,
  delivery_order_id INT NOT NULL,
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
  
  FOREIGN KEY (delivery_order_id) REFERENCES delivery_orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id),
  FOREIGN KEY (tax_code_id) REFERENCES accounting_tax(id),
  
  INDEX idx_delivery_order (delivery_order_id),
  INDEX idx_product (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert document number configuration
INSERT INTO accounting_document_numbers (module, type, document_number_label, prefix, next_number, padding)
VALUES ('SALES', 'Delivery Order', 'Delivery Order No', 'DO-', 'DO-0001', 4)
ON DUPLICATE KEY UPDATE document_number_label = 'Delivery Order No';

