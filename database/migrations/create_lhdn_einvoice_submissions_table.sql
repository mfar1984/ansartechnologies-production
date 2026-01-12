-- Create lhdn_einvoice_submissions table
CREATE TABLE IF NOT EXISTS lhdn_einvoice_submissions (
  id INT PRIMARY KEY AUTO_INCREMENT,
  
  -- Document Info
  document_type ENUM('01','02','03','04','11','12','13','14') NOT NULL,
  document_version VARCHAR(10) DEFAULT '1.1',
  
  -- Source Document
  source_type ENUM('sales_invoice','credit_note','debit_note','purchase_invoice') NOT NULL,
  source_id INT NOT NULL,
  
  -- LHDN Response
  submission_uid VARCHAR(255) UNIQUE,
  lhdn_document_id VARCHAR(255),
  qr_code TEXT,
  validation_link TEXT,
  
  -- Status
  status ENUM('draft','submitted','validated','cancelled','rejected','failed') DEFAULT 'draft',
  submitted_at TIMESTAMP NULL,
  validated_at TIMESTAMP NULL,
  
  -- Error Handling
  error_code VARCHAR(50),
  error_message TEXT,
  retry_count INT DEFAULT 0,
  
  -- Request/Response Data (for debugging)
  request_json TEXT,
  response_json TEXT,
  
  -- Audit
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  INDEX idx_source (source_type, source_id),
  INDEX idx_status (status),
  INDEX idx_submission_uid (submission_uid),
  INDEX idx_document_type (document_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

