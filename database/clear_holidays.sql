-- Clear existing holiday data (to re-sync with correct national/regional classification)
-- Run this before syncing holidays again in the UI

DELETE FROM public_holidays WHERE year = 2025;
DELETE FROM public_holidays WHERE year = 2024;

-- Also clear custom holidays if needed
-- DELETE FROM custom_holidays;

SELECT 'Holiday tables cleared. Now go to Integrations > Public Holidays tab and click "Sync Cuti Terkini"' AS message;

