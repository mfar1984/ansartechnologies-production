-- Create integrations table for API, Email, Weather, and Public Holidays configuration
CREATE TABLE IF NOT EXISTS `integrations` (
  `id` INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  
  -- API Configuration
  `api_token` VARCHAR(255) NULL DEFAULT NULL COMMENT 'Global API token for mobile/external integrations',
  `api_token_created_at` DATETIME NULL DEFAULT NULL,
  `api_token_last_used` DATETIME NULL DEFAULT NULL,
  `api_token_usage_count` INT(11) DEFAULT 0,
  `api_allowed_origins` TEXT NULL DEFAULT NULL COMMENT 'JSON array of allowed CORS origins',
  `api_cors_allow_all` TINYINT(1) DEFAULT 0,
  
  -- Email SMTP Configuration
  `smtp_host` VARCHAR(255) NULL DEFAULT NULL,
  `smtp_port` INT(11) DEFAULT 587,
  `smtp_encryption` VARCHAR(20) NULL DEFAULT 'tls' COMMENT 'tls, ssl, or null',
  `smtp_authentication` TINYINT(1) DEFAULT 1,
  `smtp_username` VARCHAR(255) NULL DEFAULT NULL,
  `smtp_password` TEXT NULL DEFAULT NULL COMMENT 'Encrypted password',
  `smtp_from_address` VARCHAR(255) NULL DEFAULT NULL,
  `smtp_from_name` VARCHAR(255) NULL DEFAULT NULL,
  `smtp_reply_to` VARCHAR(255) NULL DEFAULT NULL,
  `smtp_connection_timeout` INT(11) DEFAULT 30 COMMENT 'Seconds',
  `smtp_max_retries` INT(11) DEFAULT 3,
  `smtp_last_test` DATETIME NULL DEFAULT NULL,
  `smtp_test_status` VARCHAR(20) NULL DEFAULT NULL COMMENT 'success, failed, pending',
  `smtp_test_message` TEXT NULL DEFAULT NULL,
  
  -- Weather API Configuration (OpenWeatherMap)
  `weather_provider` VARCHAR(50) DEFAULT 'OpenWeatherMap',
  `weather_api_key` VARCHAR(255) NULL DEFAULT NULL,
  `weather_base_url` VARCHAR(255) DEFAULT 'https://api.openweathermap.org/data/2.5',
  `weather_default_location` VARCHAR(255) NULL DEFAULT NULL,
  `weather_default_lat` DECIMAL(10, 8) NULL DEFAULT NULL,
  `weather_default_long` DECIMAL(11, 8) NULL DEFAULT NULL,
  `weather_units` VARCHAR(20) DEFAULT 'metric' COMMENT 'metric, imperial, or standard',
  `weather_update_frequency` INT(11) DEFAULT 30 COMMENT 'Minutes',
  `weather_cache_duration` INT(11) DEFAULT 60 COMMENT 'Minutes',
  `weather_last_update` DATETIME NULL DEFAULT NULL,
  `weather_current_data` TEXT NULL DEFAULT NULL COMMENT 'JSON cached weather data',
  
  -- Public Holidays Configuration (afiqiqmal/malaysiaholiday)
  `holidays_enabled` TINYINT(1) DEFAULT 1,
  `holidays_auto_sync` TINYINT(1) DEFAULT 1 COMMENT 'Auto sync with package',
  `holidays_include_states` TEXT NULL DEFAULT NULL COMMENT 'JSON array of state codes (JHR, KDH, etc.)',
  `holidays_last_sync` DATETIME NULL DEFAULT NULL,
  `holidays_cache_duration` INT(11) DEFAULT 1440 COMMENT 'Minutes (24 hours default)',
  
  -- Metadata
  `created_by` VARCHAR(100) NULL DEFAULT NULL,
  `updated_by` VARCHAR(100) NULL DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Integration configurations for API, Email, Weather, and Public Holidays';

-- Insert default record (singleton pattern - only 1 record should exist)
INSERT INTO `integrations` (`id`, `weather_provider`, `weather_base_url`, `weather_units`, `weather_update_frequency`, `weather_cache_duration`, `holidays_enabled`, `holidays_auto_sync`, `holidays_cache_duration`)
VALUES (1, 'OpenWeatherMap', 'https://api.openweathermap.org/data/2.5', 'metric', 30, 60, 1, 1, 1440)
ON DUPLICATE KEY UPDATE `id` = `id`;

-- Add permissions for integration management
INSERT INTO `permissions` (`module`, `action`, `name`, `description`, `category`, `created_at`)
VALUES 
  ('integrations', 'view', 'integrations_view', 'View integration settings', 'integrations', NOW()),
  ('integrations', 'edit', 'integrations_edit', 'Edit integration settings', 'integrations', NOW())
ON DUPLICATE KEY UPDATE `name` = VALUES(`name`);

-- Get Super Admin role ID and grant permissions
SET @admin_role_id = (SELECT id FROM `roles` WHERE name = 'Super Admin' LIMIT 1);

INSERT INTO `role_permissions` (`role_id`, `permission_id`, `created_at`)
SELECT @admin_role_id, p.id, NOW()
FROM `permissions` p
WHERE p.name IN ('integrations_view', 'integrations_edit')
ON DUPLICATE KEY UPDATE `role_id` = VALUES(`role_id`);

