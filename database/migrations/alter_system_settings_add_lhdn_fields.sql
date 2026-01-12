-- Add missing supplier information columns to system_settings for LHDN e-Invoice integration

SET @table_name := 'system_settings';

-- company_tin
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_tin'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_tin VARCHAR(50) NULL AFTER company_registration_no',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- company_brn (12 digit SSM / Business Registration Number)
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_brn'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_brn VARCHAR(20) NULL AFTER company_tin',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- company_ssm_no (formatted registration number)
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_ssm_no'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_ssm_no VARCHAR(20) NULL AFTER company_brn',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- company_sst_registration_no
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_sst_registration_no'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_sst_registration_no VARCHAR(50) NULL AFTER company_ssm_no',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- company_msic
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_msic'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_msic VARCHAR(10) NULL AFTER company_sst_registration_no',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- company_address_line3
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_address_line3'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_address_line3 VARCHAR(255) NULL AFTER company_address_line2',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- company_city
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_city'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_city VARCHAR(100) NULL AFTER company_address_line3',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- company_state
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_state'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_state VARCHAR(100) NULL AFTER company_city',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- company_postcode
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_postcode'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_postcode VARCHAR(20) NULL AFTER company_state',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- company_country
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_country'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_country VARCHAR(100) NULL AFTER company_postcode',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- company_phone_alt
SET @col_exists := (
  SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = @table_name
    AND COLUMN_NAME = 'company_phone_alt'
);
SET @stmt := IF(
  @col_exists = 0,
  'ALTER TABLE system_settings ADD COLUMN company_phone_alt VARCHAR(50) NULL AFTER company_phone',
  'SELECT 1'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Populate system_settings with the provided Ansar Technologies supplier data
UPDATE system_settings
SET
  company_name = 'Ansar Technologies Sdn Bhd',
  company_tin = 'C23976830020',
  company_brn = '201101012342',
  company_ssm_no = '940482-W',
  company_sst_registration_no = 'W24-2104-32000006',
  company_msic = '62099',
  company_address_line1 = 'B2-1-34, Jalan Pinggiran 1/3',
  company_address_line2 = 'Taman Pinggiran Putra',
  company_address_line3 = 'Selangor Darul Ehsan',
  company_city = 'Seri Kembangan',
  company_state = 'Selangor',
  company_postcode = '43300',
  company_country = 'Malaysia',
  company_phone = '0173762509',
  company_phone_alt = '0389590530',
  company_email = 'rashid@ansartechnologies.my'
WHERE id = 1;

