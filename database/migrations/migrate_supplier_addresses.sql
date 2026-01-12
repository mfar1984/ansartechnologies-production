-- Migrate existing supplier addresses to address_line_1 and address_line_2
-- This script parses the comma-separated billing_address and delivery_address strings
-- and populates the new address_line_1 and address_line_2 columns

-- For the example: "No. 7A, Jalan Kampung Hilir, Sibu, Sarawak, 96000, Malaysia"
-- We want:
-- address_line_1 = "No. 7A"
-- address_line_2 = "Jalan Kampung Hilir"
-- city = "Sibu" (already exists)
-- postcode = "96000" (already exists)

-- Update billing_address_line_1 and billing_address_line_2
UPDATE suppliers
SET 
  billing_address_line_1 = SUBSTRING_INDEX(billing_address, ',', 1),
  billing_address_line_2 = TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(billing_address, ',', 2), ',', -1))
WHERE billing_address IS NOT NULL 
  AND billing_address != ''
  AND billing_address_line_1 IS NULL;

-- Update delivery_address_line_1 and delivery_address_line_2
UPDATE suppliers
SET 
  delivery_address_line_1 = SUBSTRING_INDEX(delivery_address, ',', 1),
  delivery_address_line_2 = TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(delivery_address, ',', 2), ',', -1))
WHERE delivery_address IS NOT NULL 
  AND delivery_address != ''
  AND delivery_address_line_1 IS NULL;

-- Verify the migration
SELECT 
  code, 
  name,
  billing_address,
  billing_address_line_1,
  billing_address_line_2,
  billing_city
FROM suppliers
WHERE billing_address IS NOT NULL
LIMIT 5;

