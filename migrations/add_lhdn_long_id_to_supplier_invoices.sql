-- Add lhdn_long_id field to supplier_invoices table
-- This field stores the longId from LHDN API response
-- Used to construct validation link: {baseurl}/{uuid}/share/{longId}

ALTER TABLE supplier_invoices
ADD COLUMN lhdn_long_id VARCHAR(255) NULL AFTER lhdn_submission_uid;

