-- Create Classifications table
CREATE TABLE IF NOT EXISTS classifications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(10) NOT NULL UNIQUE,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  is_active TINYINT(1) DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_code (code),
  INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert MSIC Classification Codes (e-Invoice Malaysia)
INSERT INTO classifications (code, name) VALUES
('001', 'Breastfeeding equipment'),
('002', 'Child care centres and kindergartens fees'),
('003', 'Computer, smartphone or tablet'),
('004', 'Consolidated e-Invoice'),
('005', 'Construction materials (as specified under Fourth Schedule of the Lembaga Pembangunan Industri Pembinaan)'),
('006', 'Dental services'),
('007', 'Dialysis'),
('008', 'Education fees'),
('009', 'Electricity'),
('010', 'Foreign exchange'),
('011', 'Goods for own use'),
('012', 'Government'),
('013', 'Healthcare services'),
('014', 'Insurance'),
('015', 'Interest'),
('016', 'Internet subscription'),
('017', 'Life insurance'),
('018', 'Medical equipment'),
('019', 'Medical services'),
('020', 'Medicines'),
('021', 'Motor vehicle'),
('022', 'Newspapers, magazines and journals'),
('023', 'Parking'),
('024', 'Petroleum'),
('025', 'Postage'),
('026', 'Private healthcare facilities and services'),
('027', 'Professional services'),
('028', 'Public transport'),
('029', 'Real property'),
('030', 'Residential property'),
('031', 'Scholarship, grant or similar assistance'),
('032', 'Securities'),
('033', 'Self-billed e-Invoice'),
('034', 'Sports equipment'),
('035', 'Telecommunication services'),
('036', 'Toll'),
('037', 'Training or course fees'),
('038', 'Transportation'),
('039', 'Utilities'),
('040', 'Vaccination'),
('041', 'Water'),
('042', 'Wedding expenses'),
('043', 'Welfare services'),
('044', 'Others'),
('045', 'Not Applicable')
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- Update product_classifications table name to avoid confusion
-- Drop old product_classifications table (it has wrong data)

-- First, drop the foreign key constraint
SET @fk_exists = 0;
SELECT COUNT(*) INTO @fk_exists
FROM information_schema.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'ansar'
  AND TABLE_NAME = 'products'
  AND CONSTRAINT_NAME = 'fk_products_classification';
SET @query = IF(@fk_exists > 0, 'ALTER TABLE products DROP FOREIGN KEY fk_products_classification', 'SELECT "FK does not exist"');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Now drop the old table
DROP TABLE IF EXISTS product_classifications;

-- Add foreign key to new classifications table
ALTER TABLE products
ADD CONSTRAINT fk_products_classification
FOREIGN KEY (classification_id) REFERENCES classifications(id) ON DELETE SET NULL;

-- Update chart_of_accounts to use classification code (already VARCHAR(10))
-- No changes needed for chart_of_accounts as it stores classification code directly

