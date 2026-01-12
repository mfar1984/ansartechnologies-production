-- =============================================
-- System Settings / Global Configuration
-- =============================================

-- Main system settings table (single row, key-value store)
CREATE TABLE IF NOT EXISTS `system_settings` (
  `id` INT PRIMARY KEY DEFAULT 1,
  
  -- General Settings
  `site_name` VARCHAR(255) DEFAULT 'ANSAR TECHNOLOGIES SDN BHD',
  `site_tagline` VARCHAR(500) DEFAULT 'Engineering Excellence',
  `site_url` VARCHAR(500) DEFAULT 'https://ansartechnologies.com',
  
  -- Company Information
  `company_name` VARCHAR(255) DEFAULT 'ANSAR TECHNOLOGIES SDN BHD',
  `company_registration_no` VARCHAR(100) DEFAULT '201101012342 (940482-W)',
  `company_address_line1` VARCHAR(255) DEFAULT 'No. 53-2, Jalan Medan Putra 3,',
  `company_address_line2` VARCHAR(255) DEFAULT 'Bandar Manjalara, 52200 Kuala Lumpur',
  `company_phone` VARCHAR(50) DEFAULT '+603-6275 1128',
  `company_email` VARCHAR(255) DEFAULT 'info@ansartechnologies.com',
  `company_website` VARCHAR(255) DEFAULT 'www.ansartechnologies.com',
  
  -- Branding
  `logo_path` VARCHAR(500) DEFAULT '/assets/img/logo.png',
  `favicon_path` VARCHAR(500) DEFAULT '/assets/img/favicon.ico',
  `primary_color` VARCHAR(20) DEFAULT '#1e3a8a',
  `secondary_color` VARCHAR(20) DEFAULT '#3b82f6',
  
  -- Email Settings
  `email_from_name` VARCHAR(255) DEFAULT 'ANSAR TECHNOLOGIES',
  `email_from_address` VARCHAR(255) DEFAULT 'noreply@ansartechnologies.com',
  `email_footer_text` TEXT NULL,
  
  -- System Preferences
  `date_format` VARCHAR(50) DEFAULT 'DD/MM/YYYY',
  `time_format` VARCHAR(50) DEFAULT '24h',
  `timezone` VARCHAR(100) DEFAULT 'Asia/Kuala_Lumpur',
  `currency` VARCHAR(10) DEFAULT 'MYR',
  `currency_symbol` VARCHAR(10) DEFAULT 'RM',
  
  -- Social Media (optional)
  `facebook_url` VARCHAR(500) NULL,
  `linkedin_url` VARCHAR(500) NULL,
  `twitter_url` VARCHAR(500) NULL,
  
  -- Maintenance
  `maintenance_mode` TINYINT(1) DEFAULT 0,
  `maintenance_message` TEXT NULL,
  
  -- Metadata
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT NULL,
  
  CONSTRAINT chk_single_row CHECK (id = 1),
  FOREIGN KEY (`updated_by`) REFERENCES `admins`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default settings (single row)
INSERT INTO `system_settings` (`id`) VALUES (1)
ON DUPLICATE KEY UPDATE `id` = 1;

-- =============================================
-- Permissions for System Settings
-- =============================================

INSERT INTO `permissions` (`module`, `action`, `name`, `description`) VALUES
('system_settings', 'view', 'System Settings: View', 'View system settings'),
('system_settings', 'edit', 'System Settings: Edit', 'Edit system settings')
ON DUPLICATE KEY UPDATE `name` = VALUES(`name`), `description` = VALUES(`description`);

-- Grant permissions to Super Admin (role_id = 1)
INSERT INTO `role_permissions` (`role_id`, `permission_id`)
SELECT 1, `id` FROM `permissions` 
WHERE `module` = 'system_settings'
ON DUPLICATE KEY UPDATE `role_id` = VALUES(`role_id`);

-- =============================================
-- Indexes
-- =============================================

CREATE INDEX idx_system_settings_updated ON `system_settings`(`updated_at`);

