-- Create accounting_uom table
CREATE TABLE IF NOT EXISTS accounting_uom (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  symbol VARCHAR(50) NOT NULL,
  remark TEXT NULL,
  status VARCHAR(20) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_name (name),
  INDEX idx_symbol (symbol),
  INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default UOM data
INSERT INTO accounting_uom (name, symbol, status) VALUES
('Centimetre', 'cm', 'active'),
('daily', 'daily', 'active'),
('day', 'day', 'active'),
('Dozen', 'dz', 'active'),
('Each', 'each', 'active'),
('Feet', 'feet', 'active'),
('Gram', 'g', 'active'),
('Hours', 'hrs', 'active'),
('Inch', 'inch', 'active'),
('Kilogram', 'kg', 'active'),
('Kilometre', 'km', 'active'),
('lot', 'lot', 'active'),
('Metre', 'm', 'active'),
('Millilitre', 'ml', 'active'),
('month', 'month', 'active'),
('monthly', 'monthly', 'active'),
('onetime', 'onetime', 'active'),
('Pieces', 'pcs', 'active'),
('Set', 'set', 'active'),
('Unit', 'unit', 'active'),
('week', 'week', 'active'),
('weekly', 'weekly', 'active'),
('year', 'year', 'active'),
('yearly', 'yearly', 'active'),
('years', 'years', 'active');

