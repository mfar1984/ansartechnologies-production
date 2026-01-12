-- Create chart_of_accounts table
CREATE TABLE IF NOT EXISTS chart_of_accounts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  name VARCHAR(255) NOT NULL,
  account_type VARCHAR(100) NOT NULL,
  description TEXT NULL,
  classification VARCHAR(10) NULL,
  service_type_code VARCHAR(50) NULL,
  tariff_code VARCHAR(50) NULL,
  tariff_description TEXT NULL,
  status VARCHAR(20) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_code (code),
  INDEX idx_account_type (account_type),
  INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default chart of accounts
INSERT INTO chart_of_accounts (code, name, account_type, status) VALUES
-- Equity
('1000/000', 'Capital', 'Equity', 'active'),
('1050/000', 'Retained earnings', 'Retained earnings', 'active'),
('1100/000', 'Drawings', 'Equity', 'active'),

-- Fixed Assets
('2010/000', 'Freehold property', 'Fixed assets', 'active'),
('2020/000', 'Buildings', 'Fixed assets', 'active'),
('2030/000', 'Plant and machinery', 'Fixed assets', 'active'),
('2040/000', 'Computer equipment', 'Fixed assets', 'active'),
('2050/000', 'Motor', 'Fixed assets', 'active'),
('2060/000', 'Furniture and fixtures', 'Fixed assets', 'active'),
('2070/000', 'Investments', 'Fixed assets', 'active'),
('2520/000', 'Accumulated depreciation - Buildings', 'Fixed assets', 'active'),
('2530/000', 'Accumulated depreciation - Plant and machinery', 'Fixed assets', 'active'),
('2540/000', 'Accumulated depreciation - Computer equipment', 'Fixed assets', 'active'),
('2550/000', 'Accumulated depreciation - Motor', 'Fixed assets', 'active'),
('2560/000', 'Accumulated depreciation - Furniture and fixtures', 'Fixed assets', 'active'),

-- Accounts Receivable & Cash
('3000/000', 'Debtors Control Account', 'Accounts receivable', 'active'),
('3010/010', 'Petty cash', 'Cash and bank', 'active'),
('3010/020', 'Current account 1', 'Cash and bank', 'active'),
('3010/030', 'Current account 2', 'Cash and bank', 'active'),
('3010/040', 'Savings account', 'Cash and bank', 'active'),
('3010/050', 'Credit card account', 'Cash and bank', 'active'),

-- Stock & Current Assets
('3030/000', 'Stock on hand', 'Stock', 'active'),
('3040/000', 'Deposit & Prepayment', 'Current assets', 'active'),
('3050/000', 'Input Tax', 'Current assets', 'active'),
('3200/000', 'GST AP Bad Debt Claimable', 'Current assets', 'active'),

-- Accounts Payable & Current Liabilities
('4000/000', 'Creditors Control Account', 'Accounts payable', 'active'),
('4010/000', 'Bank overdraft', 'Current liabilities', 'active'),
('4020/000', 'Accruals', 'Current liabilities', 'active'),
('4030/000', 'Service tax liability', 'Current liabilities', 'active'),
('4030/010', 'Sales tax liability', 'Current liabilities', 'active'),
('4040/000', 'PAYE payable', 'Current liabilities', 'active'),
('4050/000', 'Employees Provident Fund payable', 'Current liabilities', 'active'),
('4060/000', 'SOCSO payable', 'Current liabilities', 'active'),
('4070/000', 'Output Tax', 'Current liabilities', 'active'),
('4100/000', 'GST AR Bad Debt Liability', 'Current liabilities', 'active'),
('4200/000', 'GST Payable /(Claimable)', 'Current liabilities', 'active'),
('4499/000', 'Suspense', 'Current liabilities', 'active'),

-- Long Term Liabilities
('4500/000', 'Loan', 'Long term liabilities', 'active'),
('4510/000', 'Hire purchase loan', 'Long term liabilities', 'active'),

-- Revenues
('5000/000', 'Sales', 'Revenues', 'active'),
('5010/000', 'Sales Return', 'Revenues', 'active'),
('5020/000', 'Discounts allowed', 'Revenues', 'active'),

-- Stock
('6000/000', 'Opening stock', 'Stock opening balance', 'active'),

-- Cost of Sales
('6010/000', 'Purchases', 'Cost of sales', 'active'),
('6015/000', 'Purchase Returns', 'Cost of sales', 'active'),
('6020/000', 'Materials', 'Cost of sales', 'active'),
('6030/000', 'Discounts taken', 'Cost of sales', 'active'),
('6040/000', 'Packaging', 'Cost of sales', 'active'),
('6050/000', 'Carriage inwards', 'Cost of sales', 'active'),
('6060/000', 'Direct labour', 'Cost of sales', 'active'),
('6070/000', 'Sub-contractors', 'Cost of sales', 'active'),
('6080/000', 'Closing stock', 'Stock closing balance', 'active'),

-- Other Income
('8010/000', 'Interest received', 'Other income', 'active'),
('8020/000', 'Rent and hire received', 'Other income', 'active'),
('8030/000', 'Realised Forex Gains', 'Other income', 'active'),
('8040/000', 'Unrealised Forex Gains', 'Other income', 'active'),
('8070/000', 'Bad Debt Recovered', 'Other income', 'active'),

-- Operating Expenses
('9010/000', 'Salaries', 'Operating expenses', 'active'),
('9020/000', 'Employees Provident Fund', 'Operating expenses', 'active'),
('9030/000', 'SOCSO', 'Operating expenses', 'active'),
('9040/000', 'Staff training', 'Operating expenses', 'active'),
('9050/000', 'Medical fees', 'Operating expenses', 'active'),
('9060/000', 'Rent', 'Operating expenses', 'active'),
('9070/000', 'Electricity expenses', 'Operating expenses', 'active'),
('9080/000', 'Water expenses', 'Operating expenses', 'active'),
('9090/000', 'Quit rent & assessment', 'Operating expenses', 'active'),
('9100/000', 'Fuel and oil', 'Operating expenses', 'active'),
('9110/000', 'Motor vehicle expenses', 'Operating expenses', 'active'),
('9120/000', 'Repairs and maintenance', 'Operating expenses', 'active'),
('9130/000', 'Vehicle insurance', 'Operating expenses', 'active'),
('9140/000', 'Travelling', 'Operating expenses', 'active'),
('9150/000', 'Car hire', 'Operating expenses', 'active'),
('9160/000', 'Entertainment', 'Operating expenses', 'active'),
('9170/000', 'Printing and stationery', 'Operating expenses', 'active'),
('9180/000', 'Postage, freight and courier', 'Operating expenses', 'active'),
('9190/000', 'Telephone and internet', 'Operating expenses', 'active'),
('9200/000', 'IT software and consumables', 'Operating expenses', 'active'),
('9210/000', 'Legal fees', 'Operating expenses', 'active'),
('9211/000', 'Sales and service tax', 'Operating expenses', 'active'),
('9220/000', 'Accountancy fees', 'Operating expenses', 'active'),
('9230/000', 'Consultancy fees', 'Operating expenses', 'active'),
('9240/000', 'Professional fees', 'Operating expenses', 'active'),
('9250/000', 'Bank charges', 'Operating expenses', 'active'),
('9260/000', 'Bank interest paid', 'Operating expenses', 'active'),
('9270/000', 'Loan interest paid', 'Operating expenses', 'active'),
('9280/000', 'Operating lease payments', 'Operating expenses', 'active'),
('9290/000', 'Bank revaluations', 'Operating expenses', 'active'),
('9300/000', 'Realised Forex Loss', 'Operating expenses', 'active'),
('9310/000', 'Unrealised Forex Loss', 'Operating expenses', 'active'),
('9320/000', 'Depreciation - Buildings', 'Operating expenses', 'active'),
('9330/000', 'Depreciation - Plant and machiner', 'Operating expenses', 'active'),
('9340/000', 'Depreciation - Computer equipment', 'Operating expenses', 'active'),
('9350/000', 'Depreciation - Motor', 'Operating expenses', 'active'),
('9360/000', 'Depreciation - Furniture and fixtures', 'Operating expenses', 'active'),
('9370/000', 'Cleaning', 'Operating expenses', 'active'),
('9380/000', 'Donations', 'Operating expenses', 'active'),
('9390/000', 'Subscriptions', 'Operating expenses', 'active'),
('9400/000', 'Insurance', 'Operating expenses', 'active'),
('9410/000', 'Advertising and marketing', 'Operating expenses', 'active'),
('9420/000', 'Sundry expense', 'Operating expenses', 'active'),
('9440/000', 'Bad Debt', 'Operating expenses', 'active'),
('9450/000', 'Input Tax - Not Claimable', 'Operating expenses', 'active'),
('9460/000', 'GST on gift', 'Operating expenses', 'active');

