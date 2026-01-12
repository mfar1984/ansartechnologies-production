-- Create accounting_payment_terms table
CREATE TABLE IF NOT EXISTS accounting_payment_terms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(100) NOT NULL UNIQUE,
  term_type VARCHAR(50) NOT NULL DEFAULT 'due in number of days',
  due_in_days INT NOT NULL DEFAULT 0,
  description TEXT NULL,
  is_default BOOLEAN DEFAULT FALSE,
  status VARCHAR(20) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_code (code),
  INDEX idx_status (status),
  INDEX idx_is_default (is_default)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default payment terms
INSERT INTO accounting_payment_terms (code, term_type, due_in_days, description, is_default, status) VALUES
('CIA', 'due in number of days', 0, 'Cash in Advance - Payment required before delivery', FALSE, 'active'),
('Due on receipt', 'due in number of days', 0, 'Payment due immediately upon receipt of invoice', FALSE, 'active'),
('Net 15 days', 'due in number of days', 15, 'Payment due within 15 days from invoice date', FALSE, 'active'),
('Net 30 days', 'due in number of days', 30, 'Payment due within 30 days from invoice date', TRUE, 'active'),
('Net 45 days', 'due in number of days', 45, 'Payment due within 45 days from invoice date', FALSE, 'active'),
('Net 60 days', 'due in number of days', 60, 'Payment due within 60 days from invoice date', FALSE, 'active'),
('Net 90 days', 'due in number of days', 90, 'Payment due within 90 days from invoice date', FALSE, 'active');

