-- Add security settings to integrations table
ALTER TABLE `integrations`
ADD COLUMN `api_enabled` TINYINT(1) DEFAULT 1 COMMENT 'Enable/disable API access globally' AFTER `api_cors_allow_all`,
ADD COLUMN `api_require_token` TINYINT(1) DEFAULT 1 COMMENT 'Require API token for public APIs' AFTER `api_enabled`,
ADD COLUMN `api_rate_limit_enabled` TINYINT(1) DEFAULT 1 COMMENT 'Enable rate limiting' AFTER `api_require_token`,
ADD COLUMN `api_rate_limit_max` INT(11) DEFAULT 1000 COMMENT 'Max requests per hour' AFTER `api_rate_limit_enabled`,
ADD COLUMN `api_ip_whitelist` TEXT NULL COMMENT 'JSON array of whitelisted IPs (optional)' AFTER `api_rate_limit_max`,
ADD COLUMN `api_log_requests` TINYINT(1) DEFAULT 1 COMMENT 'Log all API requests' AFTER `api_ip_whitelist`;

-- Create API logs table for audit trail
CREATE TABLE IF NOT EXISTS `api_logs` (
  `id` BIGINT(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `endpoint` VARCHAR(255) NOT NULL,
  `method` VARCHAR(10) NOT NULL DEFAULT 'GET',
  `identifier` VARCHAR(255) NULL COMMENT 'token:xxx or ip:xxx',
  `ip_address` VARCHAR(45) NULL,
  `origin` VARCHAR(255) NULL,
  `user_agent` TEXT NULL,
  `success` TINYINT(1) DEFAULT 1,
  `error_message` TEXT NULL,
  `response_time_ms` INT(11) NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_endpoint` (`endpoint`),
  INDEX `idx_identifier` (`identifier`),
  INDEX `idx_ip_address` (`ip_address`),
  INDEX `idx_created_at` (`created_at`),
  INDEX `idx_success` (`success`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='API request audit logs';

-- Update existing integrations record with default security settings
UPDATE `integrations` 
SET 
  `api_enabled` = 1,
  `api_require_token` = 1,
  `api_rate_limit_enabled` = 1,
  `api_rate_limit_max` = 1000,
  `api_log_requests` = 1
WHERE `id` = 1;

