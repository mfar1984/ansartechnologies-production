-- Public Holidays System
-- Integrated with date-holidays npm package

-- Main holidays table (auto-synced from npm package)
CREATE TABLE IF NOT EXISTS public_holidays (
  id INT PRIMARY KEY AUTO_INCREMENT,
  date DATE NOT NULL,
  day_name VARCHAR(20) NOT NULL COMMENT 'e.g., Monday, Tuesday',
  name VARCHAR(255) NOT NULL COMMENT 'Holiday name in BM',
  name_en VARCHAR(255) NULL COMMENT 'Holiday name in English',
  type ENUM('national', 'regional') DEFAULT 'national' COMMENT 'National (all states) or Regional (specific states)',
  state_codes JSON NULL COMMENT 'Array of state codes if regional, NULL if national',
  year INT NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX(date),
  INDEX(year),
  INDEX(type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Custom holidays table (manually added by admin)
CREATE TABLE IF NOT EXISTS custom_holidays (
  id INT PRIMARY KEY AUTO_INCREMENT,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  name VARCHAR(255) NOT NULL COMMENT 'Custom holiday name',
  state_codes JSON NULL COMMENT 'Array of state codes, NULL = all states',
  notes TEXT NULL COMMENT 'Optional notes/remarks',
  created_by INT NOT NULL COMMENT 'Admin ID who created',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX(start_date),
  INDEX(end_date),
  FOREIGN KEY (created_by) REFERENCES admins(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Overtime rate multipliers based on day type
CREATE TABLE IF NOT EXISTS overtime_rate_multipliers (
  id INT PRIMARY KEY AUTO_INCREMENT,
  day_type ENUM('weekday', 'weekend', 'public_holiday', 'public_holiday_weekend') NOT NULL,
  multiplier DECIMAL(3,2) NOT NULL COMMENT 'e.g., 1.50 for 1.5x, 2.00 for 2x',
  description VARCHAR(255) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY unique_day_type (day_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default multipliers
INSERT INTO overtime_rate_multipliers (day_type, multiplier, description) VALUES
('weekday', 1.50, 'Hari Biasa (Weekday)'),
('weekend', 2.00, 'Hujung Minggu (Weekend)'),
('public_holiday', 3.00, 'Cuti Umum (Public Holiday)'),
('public_holiday_weekend', 3.50, 'Cuti Umum + Hujung Minggu')
ON DUPLICATE KEY UPDATE multiplier = VALUES(multiplier);

-- Holidays columns already exist in integrations table from previous migration
-- Just add the sync_year column if missing
SET @query = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS 
   WHERE TABLE_SCHEMA = 'ansar' AND TABLE_NAME = 'integrations' AND COLUMN_NAME = 'holidays_sync_year') = 0,
  'ALTER TABLE integrations ADD COLUMN holidays_sync_year INT DEFAULT 2025 COMMENT "Current year being synced"',
  'SELECT "Column already exists" AS message'
);
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Update existing integrations row (using existing column names)
UPDATE integrations 
SET 
  holidays_enabled = TRUE,
  holidays_auto_sync = TRUE,
  holidays_include_states = JSON_ARRAY('14'), -- Default to KL
  holidays_sync_year = 2025
WHERE id = 1 AND holidays_sync_year IS NULL;

-- Add permissions
INSERT INTO permissions (name, module, action, description) VALUES
('holidays_view', 'holidays', 'view', 'View public holidays'),
('holidays_sync', 'holidays', 'sync', 'Sync public holidays from npm package'),
('holidays_custom_create', 'holidays', 'create', 'Create custom holidays'),
('holidays_custom_edit', 'holidays', 'edit', 'Edit custom holidays'),
('holidays_custom_delete', 'holidays', 'delete', 'Delete custom holidays')
ON DUPLICATE KEY UPDATE description = VALUES(description);

-- Grant permissions to Super Admin role
INSERT INTO role_permissions (role_id, permission_id)
SELECT 
  (SELECT id FROM roles WHERE name = 'Super Admin' LIMIT 1),
  id
FROM permissions 
WHERE module = 'holidays'
ON DUPLICATE KEY UPDATE permission_id = VALUES(permission_id);

