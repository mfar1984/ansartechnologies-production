-- Create procurement_applications table
CREATE TABLE IF NOT EXISTS procurement_applications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  application_no VARCHAR(50) UNIQUE NOT NULL,
  
  -- Company Information
  company_name VARCHAR(255) NOT NULL,
  ssm_number VARCHAR(100) NOT NULL,
  company_type VARCHAR(100),
  incorporation_date DATE,
  business_address TEXT,
  city VARCHAR(100),
  state VARCHAR(100),
  postcode VARCHAR(20),
  office_phone VARCHAR(50),
  mobile_phone VARCHAR(50),
  email VARCHAR(255) NOT NULL,
  website VARCHAR(255),
  
  -- Registration & Compliance
  mof_number VARCHAR(100),
  cidb_number VARCHAR(100),
  cidb_grade VARCHAR(50),
  bumiputera_status VARCHAR(50),
  paid_up_capital VARCHAR(100),
  num_employees VARCHAR(50),
  annual_turnover VARCHAR(100),
  years_in_business INT,
  
  -- Banking Information
  bank_name VARCHAR(255),
  bank_account_number VARCHAR(100),
  bank_account_name VARCHAR(255),
  
  -- Services Offered
  service_civil VARCHAR(3) DEFAULT 'No',
  service_mne VARCHAR(3) DEFAULT 'No',
  service_ict VARCHAR(3) DEFAULT 'No',
  service_pmc VARCHAR(3) DEFAULT 'No',
  service_trading VARCHAR(3) DEFAULT 'No',
  service_others VARCHAR(3) DEFAULT 'No',
  nature_of_business TEXT,
  products_services TEXT,
  
  -- Director Information
  director_name VARCHAR(255),
  director_ic VARCHAR(50),
  director_position VARCHAR(100),
  director_contact VARCHAR(50),
  
  -- Document Attachments (stored as JSON with file paths)
  attachments JSON,
  
  -- Status Management
  status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
  lo_value DECIMAL(15, 2) NULL,
  approval_date DATETIME NULL,
  approval_notes TEXT NULL,
  rejection_reason TEXT NULL,
  rejected_date DATETIME NULL,
  
  -- Timestamps
  submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  INDEX idx_status (status),
  INDEX idx_submitted_at (submitted_at),
  INDEX idx_company_name (company_name),
  INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create procurement permissions
INSERT IGNORE INTO permissions (module, action, name, description, category) VALUES
('procurement', 'view', 'procurement_view', 'View procurement applications', 'Procurement Management'),
('procurement', 'add', 'procurement_add', 'Approve procurement applications', 'Procurement Management'),
('procurement', 'edit', 'procurement_edit', 'Edit procurement application details', 'Procurement Management'),
('procurement', 'delete', 'procurement_delete', 'Delete procurement applications', 'Procurement Management');

