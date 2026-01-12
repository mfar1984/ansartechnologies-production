-- Create Stock Groups table
CREATE TABLE IF NOT EXISTS stock_groups (
  id INT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  is_active TINYINT(1) DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_code (code),
  INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Product Classifications table
CREATE TABLE IF NOT EXISTS product_classifications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  is_active TINYINT(1) DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_code (code),
  INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default Stock Groups
INSERT INTO stock_groups (code, name, description) VALUES
('Product', 'Product Items', 'Physical products for sale'),
('Service', 'Service Items', 'Service-based items')
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- Insert default Product Classifications (from screenshot)
INSERT INTO product_classifications (code, name, description) VALUES
('AJS', 'Approved Jeweller Scheme', 'Supplies under Approved Jeweller Scheme'),
('DS', 'Deemed Supply', 'Deemed Supply items'),
('ES', 'Exempt Supply', 'Exempt Supply items'),
('GS', 'General Supply', 'General Supply items'),
('IES', 'Import Exempt Supply', 'Import Exempt Supply items'),
('NS', 'Non-Supply', 'Non-Supply items'),
('NTX', 'Non-Taxable', 'Non-Taxable items'),
('AJP', 'Approved Jeweller Purchase', 'Purchase under Approved Jeweller Scheme'),
('BL', 'Blocked Input Tax', 'Blocked Input Tax items'),
('IM', 'Import', 'Import items'),
('IM-CG', 'Import Capital Goods', 'Import Capital Goods'),
('IS', 'Input Supply', 'Input Supply items'),
('NR', 'Not Registered', 'Not Registered items'),
('OP', 'Out of Scope Purchase', 'Out of Scope Purchase items')
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- Check and add columns one by one (MySQL doesn't support IF NOT EXISTS for columns)
-- Add stock_group_id
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'stock_group_id';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN stock_group_id INT AFTER category', 'SELECT "Column stock_group_id already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add classification_id
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'classification_id';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN classification_id INT AFTER stock_group_id', 'SELECT "Column classification_id already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add supply_tax_id
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'supply_tax_id';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN supply_tax_id INT AFTER tax_code_id', 'SELECT "Column supply_tax_id already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add purchase_tax_id
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'purchase_tax_id';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN purchase_tax_id INT AFTER supply_tax_id', 'SELECT "Column purchase_tax_id already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add stock_control
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'stock_control';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN stock_control TINYINT(1) DEFAULT 0 AFTER track_inventory', 'SELECT "Column stock_control already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add costing_method
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'costing_method';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN costing_method ENUM(\'Fixed Cost\', \'Weighted Average\', \'FIFO\') DEFAULT \'Fixed Cost\' AFTER stock_control', 'SELECT "Column costing_method already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add contain_serial_no
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'contain_serial_no';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN contain_serial_no TINYINT(1) DEFAULT 0 AFTER costing_method', 'SELECT "Column contain_serial_no already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add base_uom_id
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'base_uom_id';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN base_uom_id INT AFTER uom_id', 'SELECT "Column base_uom_id already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add selling_price
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'selling_price';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN selling_price DECIMAL(15,2) DEFAULT 0.00 AFTER unit_price', 'SELECT "Column selling_price already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add purchase_price
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'purchase_price';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN purchase_price DECIMAL(15,2) DEFAULT 0.00 AFTER selling_price', 'SELECT "Column purchase_price already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add standard_cost
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND COLUMN_NAME = 'standard_cost';
SET @query = IF(@col_exists = 0, 'ALTER TABLE products ADD COLUMN standard_cost DECIMAL(15,2) DEFAULT 0.00 AFTER purchase_price', 'SELECT "Column standard_cost already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add foreign keys (with error handling)
SET @fk_exists = 0;
SELECT COUNT(*) INTO @fk_exists FROM information_schema.TABLE_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND CONSTRAINT_NAME = 'fk_products_stock_group';
SET @query = IF(@fk_exists = 0, 'ALTER TABLE products ADD CONSTRAINT fk_products_stock_group FOREIGN KEY (stock_group_id) REFERENCES stock_groups(id) ON DELETE SET NULL', 'SELECT "FK fk_products_stock_group already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @fk_exists = 0;
SELECT COUNT(*) INTO @fk_exists FROM information_schema.TABLE_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND CONSTRAINT_NAME = 'fk_products_classification';
SET @query = IF(@fk_exists = 0, 'ALTER TABLE products ADD CONSTRAINT fk_products_classification FOREIGN KEY (classification_id) REFERENCES product_classifications(id) ON DELETE SET NULL', 'SELECT "FK fk_products_classification already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @fk_exists = 0;
SELECT COUNT(*) INTO @fk_exists FROM information_schema.TABLE_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND CONSTRAINT_NAME = 'fk_products_supply_tax';
SET @query = IF(@fk_exists = 0, 'ALTER TABLE products ADD CONSTRAINT fk_products_supply_tax FOREIGN KEY (supply_tax_id) REFERENCES accounting_tax(id) ON DELETE SET NULL', 'SELECT "FK fk_products_supply_tax already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @fk_exists = 0;
SELECT COUNT(*) INTO @fk_exists FROM information_schema.TABLE_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND CONSTRAINT_NAME = 'fk_products_purchase_tax';
SET @query = IF(@fk_exists = 0, 'ALTER TABLE products ADD CONSTRAINT fk_products_purchase_tax FOREIGN KEY (purchase_tax_id) REFERENCES accounting_tax(id) ON DELETE SET NULL', 'SELECT "FK fk_products_purchase_tax already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @fk_exists = 0;
SELECT COUNT(*) INTO @fk_exists FROM information_schema.TABLE_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'ansar' AND TABLE_NAME = 'products' AND CONSTRAINT_NAME = 'fk_products_base_uom';
SET @query = IF(@fk_exists = 0, 'ALTER TABLE products ADD CONSTRAINT fk_products_base_uom FOREIGN KEY (base_uom_id) REFERENCES accounting_uom(id) ON DELETE SET NULL', 'SELECT "FK fk_products_base_uom already exists"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

