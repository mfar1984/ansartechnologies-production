-- Products/Items Master Data Table
-- For Sales and Purchase transactions

CREATE TABLE IF NOT EXISTS products (
  id INT PRIMARY KEY AUTO_INCREMENT,
  
  -- Basic Info
  code VARCHAR(50) UNIQUE NOT NULL,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  
  -- Category & Classification
  category VARCHAR(100),
  subcategory VARCHAR(100),
  
  -- LHDN Classification (for e-Invoice)
  classification_code VARCHAR(50) COMMENT 'MSIC code for LHDN e-Invoice',
  
  -- Unit of Measure
  uom_id INT,
  uom_name VARCHAR(50),
  
  -- Pricing
  unit_price DECIMAL(15,2) DEFAULT 0.00 COMMENT 'Selling price',
  cost_price DECIMAL(15,2) DEFAULT 0.00 COMMENT 'Cost price',
  
  -- Tax
  tax_code_id INT,
  is_taxable BOOLEAN DEFAULT TRUE,
  
  -- Accounts (for accounting entry)
  revenue_account_id INT COMMENT 'Sales revenue account',
  expense_account_id INT COMMENT 'Cost of sales account',
  
  -- Inventory (optional - for future)
  track_inventory BOOLEAN DEFAULT FALSE,
  current_stock DECIMAL(15,3) DEFAULT 0,
  reorder_level DECIMAL(15,3) DEFAULT 0,
  
  -- Status
  is_active BOOLEAN DEFAULT TRUE,
  
  -- Audit
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Indexes
  INDEX idx_product_code (code),
  INDEX idx_product_name (name),
  INDEX idx_product_category (category),
  INDEX idx_product_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert sample products for testing
INSERT INTO products (code, name, description, category, uom_name, unit_price, cost_price, is_taxable, is_active, created_by) VALUES
('PROD-001', 'Laptop Dell Inspiron 15', 'Dell Inspiron 15 3000 Series, Intel Core i5, 8GB RAM, 256GB SSD', 'Electronics', 'Unit', 2500.00, 2000.00, TRUE, TRUE, 1),
('PROD-002', 'Office Chair Ergonomic', 'Ergonomic office chair with lumbar support, adjustable height', 'Furniture', 'Unit', 450.00, 300.00, TRUE, TRUE, 1),
('PROD-003', 'A4 Paper 80gsm', 'A4 size paper, 80gsm, 500 sheets per ream', 'Stationery', 'Ream', 15.00, 10.00, TRUE, TRUE, 1),
('PROD-004', 'Consulting Service - Hourly', 'Professional consulting service charged per hour', 'Services', 'Hour', 200.00, 0.00, TRUE, TRUE, 1),
('PROD-005', 'Installation Service', 'Installation and setup service', 'Services', 'Job', 500.00, 0.00, TRUE, TRUE, 1);

