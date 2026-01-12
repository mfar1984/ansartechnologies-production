-- Email Profiles Table for Multi-Email SMTP Configuration
CREATE TABLE IF NOT EXISTS email_profiles (
  id INT PRIMARY KEY AUTO_INCREMENT,
  
  -- Profile Identification
  profile_key VARCHAR(50) UNIQUE NOT NULL, -- 'support', 'hr', 'info', 'sales'
  profile_name VARCHAR(100) NOT NULL, -- Display name: 'Support Email', 'HR Department'
  
  -- Provider Type
  provider_type ENUM('gmail', 'custom_smtp') NOT NULL DEFAULT 'gmail',
  
  -- Email Configuration
  email_address VARCHAR(100) NOT NULL,
  from_name VARCHAR(150) NOT NULL, -- Display name for sender
  reply_to VARCHAR(100) NULL,
  
  -- SMTP Server Configuration
  smtp_host VARCHAR(150) NOT NULL, -- smtp.gmail.com or mail.yourdomain.com
  smtp_port INT NOT NULL DEFAULT 587,
  smtp_encryption ENUM('tls', 'ssl', 'none') NOT NULL DEFAULT 'tls',
  smtp_authentication BOOLEAN NOT NULL DEFAULT 1,
  
  -- Credentials (Encrypted)
  smtp_username VARCHAR(150) NOT NULL,
  smtp_password TEXT NOT NULL, -- Will be encrypted using crypto
  
  -- Connection Settings
  connection_timeout INT DEFAULT 30, -- seconds
  max_retries INT DEFAULT 3,
  
  -- Status & Testing
  is_active BOOLEAN DEFAULT 1,
  last_test_at TIMESTAMP NULL,
  test_status ENUM('success', 'failed', 'not_tested') DEFAULT 'not_tested',
  test_message TEXT NULL,
  
  -- Metadata
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  created_by VARCHAR(50) NULL,
  updated_by VARCHAR(50) NULL,
  
  INDEX idx_profile_key (profile_key),
  INDEX idx_is_active (is_active),
  INDEX idx_provider_type (provider_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default profiles (Support & HR)
INSERT INTO email_profiles (
  profile_key, 
  profile_name, 
  provider_type, 
  email_address, 
  from_name, 
  reply_to, 
  smtp_host, 
  smtp_port, 
  smtp_encryption, 
  smtp_username, 
  smtp_password
) VALUES 
(
  'support',
  'Support Email',
  'gmail',
  'support@ansartechnologies.my',
  'ANSAR TECHNOLOGIES - Support',
  'support@ansartechnologies.my',
  'smtp.gmail.com',
  587,
  'tls',
  'support@ansartechnologies.my',
  'gvvu wdfq qrpt zjnj' -- Will be encrypted in code
),
(
  'hr',
  'HR Department Email',
  'gmail',
  'hr@ansartechnologies.my',
  'ANSAR TECHNOLOGIES - HR Department',
  'hr@ansartechnologies.my',
  'smtp.gmail.com',
  587,
  'tls',
  'hr@ansartechnologies.my',
  'toim jetm qyps youu' -- Will be encrypted in code
);

-- Add permissions for email profiles management
INSERT INTO permissions (module, action, name, description) VALUES
('email_profiles', 'view', 'email_profiles_view', 'View email profiles configuration'),
('email_profiles', 'edit', 'email_profiles_edit', 'Edit email profiles configuration'),
('email_profiles', 'test', 'email_profiles_test', 'Test email profiles connection');

-- Grant permissions to Super Admin role
INSERT INTO role_permissions (role_id, permission_id)
SELECT 
  (SELECT id FROM roles WHERE name = 'Super Admin' LIMIT 1),
  id
FROM permissions 
WHERE module = 'email_profiles';

