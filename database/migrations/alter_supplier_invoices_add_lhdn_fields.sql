-- Add LHDN e-Invoice fields to supplier_invoices table
-- These fields are OPTIONAL - only used when supplier provides LHDN e-Invoice

-- Add supplier's invoice number (from supplier's invoice document)
ALTER TABLE supplier_invoices
ADD COLUMN supplier_invoice_no VARCHAR(100) NULL COMMENT 'Invoice number from supplier document' AFTER delivery_order_no;

-- Add LHDN e-Invoice fields (all optional)
ALTER TABLE supplier_invoices
ADD COLUMN lhdn_document_id VARCHAR(255) NULL COMMENT 'LHDN document ID/UUID from supplier' AFTER rejection_reason,
ADD COLUMN lhdn_submission_uid VARCHAR(255) NULL COMMENT 'LHDN submission UID' AFTER lhdn_document_id,
ADD COLUMN lhdn_qr_code TEXT NULL COMMENT 'QR code from LHDN validation' AFTER lhdn_submission_uid,
ADD COLUMN lhdn_validation_link TEXT NULL COMMENT 'LHDN validation URL' AFTER lhdn_qr_code,
ADD COLUMN lhdn_status ENUM('not_applicable', 'pending_validation', 'validated', 'invalid', 'rejected') DEFAULT 'not_applicable' COMMENT 'LHDN validation status' AFTER lhdn_validation_link,
ADD COLUMN lhdn_validated_at TIMESTAMP NULL COMMENT 'When LHDN validation was performed' AFTER lhdn_status,
ADD COLUMN lhdn_error_message TEXT NULL COMMENT 'Error message if validation failed' AFTER lhdn_validated_at;

-- Add index for LHDN document ID
ALTER TABLE supplier_invoices
ADD INDEX idx_lhdn_document_id (lhdn_document_id),
ADD INDEX idx_lhdn_status (lhdn_status);

-- Update source_type enum to include 'supplier_einvoice'
ALTER TABLE supplier_invoices
MODIFY COLUMN source_type ENUM('direct', 'from_grn', 'supplier_einvoice') DEFAULT 'direct';

