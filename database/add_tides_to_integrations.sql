-- ============================================================================
-- Add Tides Configuration to Integrations Table
-- ============================================================================

-- Add tides columns to integrations table (one by one for older MySQL)
ALTER TABLE integrations ADD COLUMN tides_enabled BOOLEAN DEFAULT 1 AFTER holidays_cache_duration;
ALTER TABLE integrations ADD COLUMN tides_location VARCHAR(100) DEFAULT 'Pelabuhan Kelang' AFTER tides_enabled;
ALTER TABLE integrations ADD COLUMN tides_data JSON NULL AFTER tides_location;
ALTER TABLE integrations ADD COLUMN tides_last_sync TIMESTAMP NULL AFTER tides_data;

-- Set default values for existing row
UPDATE integrations
SET 
    tides_enabled = 1,
    tides_location = 'Pelabuhan Kelang',
    tides_data = NULL,
    tides_last_sync = NULL
WHERE id = 1;

-- ============================================================================
-- Tides Migration Complete
-- ============================================================================

