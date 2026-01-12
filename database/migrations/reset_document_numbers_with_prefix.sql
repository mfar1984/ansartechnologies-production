-- Migration: Reset Document Numbers with Separate Prefix System
-- Date: 2025-01-11
-- Purpose: 
--   1. Make prefix column editable
--   2. Reset all last_number_used to NULL (fresh start)
--   3. Set all next_number to prefix + 0001
--   4. Extract and store prefix separately from next_number

-- Step 1: Reset last_number_used to NULL for fresh start
UPDATE accounting_document_numbers 
SET last_number_used = NULL;

-- Step 2: Update next_number to prefix + 0001 format
-- Extract current prefix and set next_number with 4-digit padding

-- Module: AP (Account Payable)
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AP' AND type = 'AP Credit Note';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AP' AND type = 'AP Debit Note';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AP' AND type = 'AP Invoice';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AP' AND type = 'Make Payment';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AP' AND type = 'Supplier Refund';

-- Module: AR (Account Receivable)
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AR' AND type = 'AR Credit Note';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AR' AND type = 'AR Debit Note';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AR' AND type = 'AR Invoice';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AR' AND type = 'Contra';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AR' AND type = 'Receive Payment';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'AR' AND type = 'Refund';

-- Module: CASH
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'CASH' AND type = 'Cash Payment';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'CASH' AND type = 'Cash Receipt';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'CASH' AND type = 'Transfer Fund';

-- Module: GENERAL LEDGER
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'GENERAL LEDGER' AND type = 'Consolidated E-Invoice';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'GENERAL LEDGER' AND type = 'Consolidated Self-billed E-Invoice';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'GENERAL LEDGER' AND type = 'Customer Bad Debt Relief';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'GENERAL LEDGER' AND type = 'GST Gift Rule';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'GENERAL LEDGER' AND type = 'Journal Entry';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'GENERAL LEDGER' AND type = 'Supplier Bad Debt Relief';

-- Module: PURCHASES
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'PURCHASES' AND type = 'Cash Purchase';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'PURCHASES' AND type = 'Goods Received Note';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'PURCHASES' AND type = 'Goods Return';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'PURCHASES' AND type = 'Purchase Order';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'PURCHASES' AND type = 'Purchase Request';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'PURCHASES' AND type = 'Supplier Credit Note';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'PURCHASES' AND type = 'Supplier Debit Note';

-- Module: SALES
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'SALES' AND type = 'Cash Sales';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'SALES' AND type = 'Delivery Order';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'SALES' AND type = 'Delivery Return';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'SALES' AND type = 'Sales Credit Note';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'SALES' AND type = 'Sales Debit Note';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'SALES' AND type = 'Sales Invoice';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'SALES' AND type = 'Sales Order';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'SALES' AND type = 'Sales Pre-Quotation';
UPDATE accounting_document_numbers SET next_number = CONCAT(prefix, '0001'), padding = 4 WHERE module = 'SALES' AND type = 'Sales Quotation';

-- Step 3: Verify the changes
SELECT 
  id,
  module,
  type,
  prefix,
  last_number_used,
  next_number,
  padding
FROM accounting_document_numbers
ORDER BY module, type;

