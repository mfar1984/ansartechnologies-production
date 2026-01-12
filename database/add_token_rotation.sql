-- Add token rotation tracking to integrations table
ALTER TABLE integrations 
ADD COLUMN api_token_rotates_daily BOOLEAN DEFAULT TRUE COMMENT 'Enable daily automatic token rotation',
ADD COLUMN api_token_rotation_time TIME DEFAULT '00:00:00' COMMENT 'Time of day for token rotation (MYT)',
ADD COLUMN api_token_last_rotated TIMESTAMP NULL COMMENT 'Last time token was automatically rotated',
ADD COLUMN api_token_next_rotation TIMESTAMP NULL COMMENT 'Next scheduled rotation time';

-- Update existing row to enable rotation by default
UPDATE integrations 
SET 
  api_token_rotates_daily = TRUE,
  api_token_rotation_time = '00:00:00',
  api_token_next_rotation = DATE_ADD(CONCAT(CURDATE(), ' 00:00:00'), INTERVAL 1 DAY)
WHERE id = 1;

-- Create table to log token rotation history
CREATE TABLE IF NOT EXISTS api_token_rotation_log (
  id INT PRIMARY KEY AUTO_INCREMENT,
  old_token_hash VARCHAR(64) NOT NULL COMMENT 'SHA256 hash of old token',
  new_token_hash VARCHAR(64) NOT NULL COMMENT 'SHA256 hash of new token',
  rotation_type ENUM('auto', 'manual') DEFAULT 'auto' COMMENT 'Type of rotation',
  rotated_by INT NULL COMMENT 'Admin ID if manual rotation',
  rotated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX(rotated_at),
  INDEX(old_token_hash)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

