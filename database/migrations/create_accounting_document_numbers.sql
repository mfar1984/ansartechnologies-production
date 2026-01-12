-- Create accounting_document_numbers table
CREATE TABLE IF NOT EXISTS accounting_document_numbers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  module VARCHAR(50) NOT NULL,
  type VARCHAR(100) NOT NULL,
  document_number_label VARCHAR(100) NOT NULL,
  last_number_used VARCHAR(50) NULL,
  next_number VARCHAR(50) NOT NULL,
  prefix VARCHAR(20) NOT NULL,
  padding INT DEFAULT 4,
  editable BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_module (module),
  INDEX idx_type (type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default document numbers for all modules

-- Module: AP (Account Payable)
INSERT INTO accounting_document_numbers (module, type, document_number_label, last_number_used, next_number, prefix, padding, editable) VALUES
('AP', 'AP Credit Note', 'Ref. No.', NULL, 'APCN0001', 'APCN', 4, TRUE),
('AP', 'AP Debit Note', 'Ref. No.', NULL, 'APDN0001', 'APDN', 4, TRUE),
('AP', 'AP Invoice', 'Ref. No.', 'VI0003', 'VI0004', 'VI', 4, TRUE),
('AP', 'Make Payment', 'Payment No.', 'PV0005', 'PV0006', 'PV', 4, TRUE),
('AP', 'Supplier Refund', 'Ref. No.', NULL, 'SREF0001', 'SREF', 4, TRUE);

-- Module: AR (Account Receivable)
INSERT INTO accounting_document_numbers (module, type, document_number_label, last_number_used, next_number, prefix, padding, editable) VALUES
('AR', 'AR Credit Note', 'Credit Note No.', NULL, 'ARCN0001', 'ARCN', 4, TRUE),
('AR', 'AR Debit Note', 'Debit Note No.', NULL, 'ARDN0001', 'ARDN', 4, TRUE),
('AR', 'AR Invoice', 'Invoice No.', 'IV1303', 'IV1304', 'IV', 4, TRUE),
('AR', 'Contra', 'Contra No.', NULL, 'CT0001', 'CT', 4, TRUE),
('AR', 'Receive Payment', 'Receipt No.', 'OR0009', 'OR0010', 'OR', 4, TRUE),
('AR', 'Refund', 'Payment No.', NULL, 'REF0001', 'REF', 4, TRUE);

-- Module: CASH
INSERT INTO accounting_document_numbers (module, type, document_number_label, last_number_used, next_number, prefix, padding, editable) VALUES
('CASH', 'Cash Payment', 'Payment No.', NULL, 'CP0001', 'CP', 4, TRUE),
('CASH', 'Cash Receipt', 'Receipt No.', NULL, 'CR0001', 'CR', 4, TRUE),
('CASH', 'Transfer Fund', 'Ref. No.', NULL, 'TT0001', 'TT', 4, TRUE);

-- Module: GENERAL LEDGER
INSERT INTO accounting_document_numbers (module, type, document_number_label, last_number_used, next_number, prefix, padding, editable) VALUES
('GENERAL LEDGER', 'Consolidated E-Invoice', 'Ref. No.', NULL, 'CEI0001', 'CEI', 4, TRUE),
('GENERAL LEDGER', 'Consolidated Self-billed E-Invoice', 'Ref. No.', NULL, 'CSB0001', 'CSB', 4, TRUE),
('GENERAL LEDGER', 'Customer Bad Debt Relief', 'Ref. No.', NULL, 'CBDR0001', 'CBDR', 4, TRUE),
('GENERAL LEDGER', 'GST Gift Rule', 'Ref. No.', NULL, 'GGR0001', 'GGR', 4, TRUE),
('GENERAL LEDGER', 'Journal Entry', 'Journal No.', NULL, 'GJ0001', 'GJ', 4, TRUE),
('GENERAL LEDGER', 'Supplier Bad Debt Relief', 'Ref. No.', NULL, 'SBDR0001', 'SBDR', 4, TRUE);

-- Module: PURCHASES
INSERT INTO accounting_document_numbers (module, type, document_number_label, last_number_used, next_number, prefix, padding, editable) VALUES
('PURCHASES', 'Cash Purchase', 'Payment No.', 'CD0001', 'CD0002', 'CD', 4, TRUE),
('PURCHASES', 'Goods Received Note', 'Ref. No.', NULL, 'GRN0001', 'GRN', 4, TRUE),
('PURCHASES', 'Goods Return', 'Ref. No.', NULL, 'GR0001', 'GR', 4, TRUE),
('PURCHASES', 'Purchase Order', 'Order No.', 'PO0003', 'PO0004', 'PO', 4, TRUE),
('PURCHASES', 'Purchase Request', 'Request No.', 'PQ0001', 'PQ0002', 'PQ', 4, TRUE),
('PURCHASES', 'Supplier Credit Note', 'Ref. No.', NULL, 'SCN0001', 'SCN', 4, TRUE),
('PURCHASES', 'Supplier Debit Note', 'Ref. No.', NULL, 'SDN0001', 'SDN', 4, TRUE),
('PURCHASES', 'Supplier Invoice', 'Ref. No.', NULL, 'SPI0001', 'SPI', 4, TRUE);

-- Module: SALES
INSERT INTO accounting_document_numbers (module, type, document_number_label, last_number_used, next_number, prefix, padding, editable) VALUES
('SALES', 'Cash Sales', 'Receipt No.', NULL, 'CS0001', 'CS', 4, TRUE),
('SALES', 'Delivery Order', 'Delivery Order No.', NULL, 'DO0001', 'DO', 4, TRUE),
('SALES', 'Delivery Return', 'Delivery Return No.', NULL, 'DR0001', 'DR', 4, TRUE),
('SALES', 'Sales Credit Note', 'Ref. No.', NULL, 'SCR0001', 'SCR', 4, TRUE),
('SALES', 'Sales Debit Note', 'Ref. No.', NULL, 'SDR0001', 'SDR', 4, TRUE),
('SALES', 'Sales Invoice', 'Invoice No.', NULL, 'SI0001', 'SI', 4, TRUE),
('SALES', 'Sales Order', 'Order No.', 'SO440', 'SO441', 'SO', 3, TRUE),
('SALES', 'Sales Pre-Quotation', 'Quotation No.', NULL, 'SPQ0001', 'SPQ', 4, TRUE),
('SALES', 'Sales Quotation', 'Quotation No.', 'SQ3607', 'SQ3608', 'SQ', 4, TRUE),
('SALES', 'Pro-forma Invoice', 'Invoice No.', NULL, 'PFI0001', 'PFI', 4, TRUE);

-- Module: STOCK (Inventory)
INSERT INTO accounting_document_numbers (module, type, document_number_label, last_number_used, next_number, prefix, padding, editable) VALUES
('STOCK', 'Stock Adjustment', 'Stock Adjustment No.', NULL, 'IA0001', 'IA', 4, TRUE),
('STOCK', 'Stock Issue', 'Stock Issue No.', NULL, 'II0001', 'II', 4, TRUE),
('STOCK', 'Stock Received', 'Stock Received No.', NULL, 'IR0001', 'IR', 4, TRUE),
('STOCK', 'Stock Transfer', 'Stock Transfer No.', NULL, 'IT0001', 'IT', 4, TRUE);

