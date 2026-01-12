-- Add columns for payroll period status management
-- For Mark as Paid and Close Period functionality

USE ansar;

-- Add payment_proof column to store attachment (bukti bayaran)
ALTER TABLE payroll_periods
ADD COLUMN payment_proof VARCHAR(500) DEFAULT NULL AFTER approved_date,
ADD COLUMN paid_by INT DEFAULT NULL AFTER payment_proof,
ADD COLUMN paid_date TIMESTAMP NULL DEFAULT NULL AFTER paid_by,
ADD COLUMN closed_by INT DEFAULT NULL AFTER paid_date,
ADD COLUMN closed_date TIMESTAMP NULL DEFAULT NULL AFTER closed_by;

-- Add foreign keys
ALTER TABLE payroll_periods
ADD CONSTRAINT payroll_periods_paid_by_fk FOREIGN KEY (paid_by) REFERENCES admins(id) ON DELETE SET NULL,
ADD CONSTRAINT payroll_periods_closed_by_fk FOREIGN KEY (closed_by) REFERENCES admins(id) ON DELETE SET NULL;

-- Add new permissions for payroll approval workflow
INSERT INTO permissions (module, action, name, category, description) VALUES
('payroll', 'approve', 'Approve Payroll', 'human_resources', 'Approve payroll periods'),
('payroll', 'pay', 'Mark as Paid', 'human_resources', 'Mark payroll periods as paid'),
('payroll', 'close', 'Close Period', 'human_resources', 'Close payroll periods for audit')
ON DUPLICATE KEY UPDATE description = VALUES(description);

-- Assign new permissions to Super Admin role (role_id = 1)
INSERT INTO role_permissions (role_id, permission_id)
SELECT 1, id FROM permissions 
WHERE module = 'payroll' AND action IN ('approve', 'pay', 'close')
ON DUPLICATE KEY UPDATE role_id = role_id;

SELECT 'Payroll status columns and permissions added successfully!' as message;

