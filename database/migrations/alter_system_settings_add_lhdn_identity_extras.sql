-- Add additional LHDN identity fields for supplier profile

SET @table_name := 'system_settings';

-- Helper procedure to add column if missing
SET @column := 'company_additional_account_id';
SET @stmt := IF (
  EXISTS (
    SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = @table_name
      AND COLUMN_NAME = @column
  ),
  'SELECT 1',
  'ALTER TABLE system_settings ADD COLUMN company_additional_account_id VARCHAR(100) NULL AFTER company_auth_id_value'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @column := 'company_ttx_number';
SET @stmt := IF (
  EXISTS (
    SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = @table_name
      AND COLUMN_NAME = @column
  ),
  'SELECT 1',
  'ALTER TABLE system_settings ADD COLUMN company_ttx_number VARCHAR(50) NULL AFTER company_sst_registration_no'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @column := 'company_country_subentity_code';
SET @stmt := IF (
  EXISTS (
    SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = @table_name
      AND COLUMN_NAME = @column
  ),
  'SELECT 1',
  'ALTER TABLE system_settings ADD COLUMN company_country_subentity_code VARCHAR(10) NULL AFTER company_country'
);
PREPARE stmt FROM @stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Seed sandbox profile (Rashid Bin Rahmat) for quick testing
UPDATE system_settings
SET
  company_name = 'Rashid Bin Rahmat (Sandbox)',
  company_tin = 'IG11899338000',
  company_auth_id_type = 'NRIC',
  company_auth_id_value = '810909105547',
  company_additional_account_id = 'CPT-CCN-W-211111-KL-000002',
  company_brn = NULL,
  company_ssm_no = NULL,
  company_sst_registration_no = '1257912591251251',
  company_ttx_number = '12579125015',
  company_msic = '62099',
  company_address_line1 = '43, JALAN PUJ4/4',
  company_address_line2 = 'TAMAN PUNCAK JALIL',
  company_address_line3 = 'Selangor',
  company_city = 'Seri Kembangan',
  company_state = 'Selangor',
  company_postcode = '43300',
  company_country = 'Malaysia',
  company_country_subentity_code = '10',
  company_phone = '01000000509',
  company_email = 'rashid.rahmat@gmail.com'
WHERE id = 1;








