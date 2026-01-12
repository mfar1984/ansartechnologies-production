-- Update tax_type_code for existing tax codes
-- Based on LHDN MyInvois Tax Type Codes:
-- 01 = Sales Tax
-- 02 = Service Tax
-- 03 = Tourism Tax
-- 04 = High-Value Goods Tax
-- 05 = Sales Tax on Low Value Goods
-- 06 = Not Applicable
-- E = Tax exemption

-- Service Tax codes (02)
UPDATE accounting_tax SET tax_type_code = '02' WHERE tax_code IN (
  'AJS', 'AJP', 
  'Service Tax 6%', 
  'Service Tax 6% Exempted', 
  'Service Tax Exempted',
  'SVE - Group Relief',
  'SVE - Other',
  'SVU - 6%',
  'SVZ'
);

-- Tourism Tax codes (03)
-- (None by default, but can be added by user)

-- Exempted/Zero-rated codes (E)
UPDATE accounting_tax SET tax_type_code = 'E' WHERE tax_code IN (
  'ES', 'ZP', 'ZRL', 'ZRE', 'RS', 'GS',
  'Sales Tax Exempted',
  'IES', 'NS', 'NTX', 'OS', 'OS-TXM',
  'PTE - SC-RM-EST', 'PTE - SC-RM-RMF', 'PTE - SC-VWP-EST',
  'STE - ESADA', 'STE - SA-COP', 'STE - SB-MSNTG',
  'STE - SC-RM-EST', 'STE - SC-RM-RMF', 'STE - SC-VWP-EST',
  'ZDA', 'NR', 'OP', 'IS'
);

-- Sales Tax codes (01) - Default for all others
UPDATE accounting_tax SET tax_type_code = '01' WHERE tax_type_code IS NULL;

