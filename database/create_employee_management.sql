-- ============================================
-- Employee Management System Database Schema
-- ============================================
-- Created: 2025-11-01
-- Description: Complete database structure for Employee Management System
-- ============================================

-- ============================================
-- 1. Departments Table
-- ============================================
CREATE TABLE IF NOT EXISTS `departments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(10) NOT NULL COMMENT 'Department code (e.g., IT, HR, FIN)',
  `name` varchar(100) NOT NULL COMMENT 'Department name',
  `description` text DEFAULT NULL COMMENT 'Department description',
  `manager_id` int(11) DEFAULT NULL COMMENT 'Employee ID of department manager',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `idx_status` (`status`),
  KEY `idx_manager_id` (`manager_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Department master data';

-- ============================================
-- 2. Employees Table
-- ============================================
CREATE TABLE IF NOT EXISTS `employees` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(50) NOT NULL COMMENT 'Unique employee ID (e.g., ANSR-2025-IT-001)',
  
  -- Personal Information
  `full_name` varchar(200) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `ic_number` varchar(20) NOT NULL COMMENT 'Identity Card Number',
  `date_of_birth` date NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `nationality` varchar(50) NOT NULL DEFAULT 'Malaysian',
  
  -- Address Information
  `address` text NOT NULL,
  `postcode` varchar(10) NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `country` varchar(100) NOT NULL DEFAULT 'Malaysia',
  
  -- Emergency Contact
  `emergency_contact_name` varchar(200) NOT NULL,
  `emergency_contact_phone` varchar(20) NOT NULL,
  `emergency_contact_relationship` varchar(50) NOT NULL,
  
  -- Employment Information
  `position` varchar(100) NOT NULL COMMENT 'Job position/title',
  `department_id` int(11) NOT NULL,
  `employment_type` enum('Permanent','Contract','Intern','Part-Time') NOT NULL DEFAULT 'Permanent',
  `join_date` date NOT NULL,
  `confirmation_date` date DEFAULT NULL COMMENT 'Date when confirmed as permanent employee',
  `resign_date` date DEFAULT NULL COMMENT 'Last working date if resigned',
  
  -- Salary Information
  `basic_salary` decimal(10,2) NOT NULL DEFAULT 0.00,
  `allowances` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Monthly allowances',
  
  -- Bank Information
  `bank_name` varchar(100) NOT NULL,
  `bank_account_number` varchar(50) NOT NULL,
  
  -- Statutory Information
  `epf_number` varchar(50) DEFAULT NULL COMMENT 'EPF (Employees Provident Fund) number',
  `socso_number` varchar(50) DEFAULT NULL COMMENT 'SOCSO (Social Security Organization) number',
  `tax_number` varchar(50) DEFAULT NULL COMMENT 'Income tax number',
  
  -- Status & System
  `status` enum('active','on_leave','resigned','terminated') NOT NULL DEFAULT 'active',
  `profile_photo` varchar(255) DEFAULT NULL COMMENT 'Path to profile photo',
  `qr_code` varchar(100) NOT NULL COMMENT 'Unique QR code for employee verification',
  `notes` text DEFAULT NULL COMMENT 'Additional notes',
  
  -- Audit Fields
  `created_by` int(11) NOT NULL COMMENT 'Admin ID who created this record',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id`),
  UNIQUE KEY `employee_id` (`employee_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `ic_number` (`ic_number`),
  UNIQUE KEY `qr_code` (`qr_code`),
  KEY `idx_department_id` (`department_id`),
  KEY `idx_status` (`status`),
  KEY `idx_employment_type` (`employment_type`),
  KEY `idx_full_name` (`full_name`),
  KEY `idx_created_by` (`created_by`),
  CONSTRAINT `fk_employees_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_employees_created_by` FOREIGN KEY (`created_by`) REFERENCES `admins` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Employee master data';

-- ============================================
-- 3. Employee Documents Table
-- ============================================
CREATE TABLE IF NOT EXISTS `employee_documents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `employee_id` int(11) NOT NULL,
  `document_type` varchar(100) NOT NULL COMMENT 'Type of document (e.g., Resume, Certificate, Contract)',
  `document_name` varchar(255) NOT NULL COMMENT 'Document name/title',
  `file_path` varchar(255) NOT NULL COMMENT 'Path to uploaded file',
  `file_size` bigint(20) NOT NULL COMMENT 'File size in bytes',
  `uploaded_by` int(11) NOT NULL COMMENT 'Admin ID who uploaded',
  `uploaded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id`),
  KEY `idx_employee_id` (`employee_id`),
  KEY `idx_document_type` (`document_type`),
  KEY `idx_uploaded_by` (`uploaded_by`),
  CONSTRAINT `fk_employee_documents_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_employee_documents_uploaded_by` FOREIGN KEY (`uploaded_by`) REFERENCES `admins` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Employee documents storage';

-- ============================================
-- 4. Add Foreign Key for Department Manager
-- ============================================
-- Note: This is added after employees table is created to avoid circular dependency
-- Check if constraint exists first
SET @constraint_exists = (
  SELECT COUNT(*) 
  FROM information_schema.TABLE_CONSTRAINTS 
  WHERE CONSTRAINT_SCHEMA = DATABASE()
  AND CONSTRAINT_NAME = 'fk_departments_manager'
  AND TABLE_NAME = 'departments'
);

SET @sql = IF(@constraint_exists = 0, 
  'ALTER TABLE `departments` ADD CONSTRAINT `fk_departments_manager` FOREIGN KEY (`manager_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL ON UPDATE CASCADE',
  'SELECT "Constraint fk_departments_manager already exists" AS message'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- ============================================
-- 5. Insert Default Departments
-- ============================================
INSERT INTO `departments` (`code`, `name`, `description`, `status`) VALUES
('IT', 'Information Technology', 'Technology and systems department', 'active'),
('HR', 'Human Resources', 'Human resources and recruitment department', 'active'),
('FIN', 'Finance', 'Finance and accounting department', 'active'),
('OPS', 'Operations', 'Operations and logistics department', 'active'),
('MKT', 'Marketing', 'Marketing and communications department', 'active'),
('PMC', 'Project Management', 'Project management consultancy department', 'active'),
('CE', 'Civil Engineering', 'Civil engineering department', 'active'),
('ME', 'Mechanical & Electrical', 'Mechanical and electrical engineering department', 'active'),
('ADMIN', 'Administration', 'General administration department', 'active')
ON DUPLICATE KEY UPDATE `name` = VALUES(`name`), `description` = VALUES(`description`);

-- ============================================
-- 6. Create Permissions for Employee Management
-- ============================================
-- Insert permissions
INSERT INTO `permissions` (`module`, `action`, `name`, `description`, `category`) VALUES
('employees', 'view', 'View Employees', 'View employee list', 'Employee Management'),
('employees', 'create', 'Create Employee', 'Create new employee', 'Employee Management'),
('employees', 'edit', 'Edit Employee', 'Update employee information', 'Employee Management'),
('employees', 'delete', 'Delete Employee', 'Delete employee', 'Employee Management'),
('employees', 'document_upload', 'Upload Employee Document', 'Upload employee documents', 'Employee Management'),
('employees', 'document_delete', 'Delete Employee Document', 'Delete employee documents', 'Employee Management'),
('departments', 'view', 'View Departments', 'View department list', 'Employee Management'),
('departments', 'create', 'Create Department', 'Create new department', 'Employee Management'),
('departments', 'edit', 'Edit Department', 'Update department', 'Employee Management'),
('departments', 'delete', 'Delete Department', 'Delete department', 'Employee Management')
ON DUPLICATE KEY UPDATE 
  `name` = VALUES(`name`), 
  `description` = VALUES(`description`),
  `category` = VALUES(`category`);

-- ============================================
-- 7. Grant Permissions to Super Admin Role
-- ============================================
-- Get Super Admin role ID
SET @super_admin_role = (SELECT `id` FROM `roles` WHERE `name` = 'Super Admin' LIMIT 1);

-- Grant all employee management permissions to Super Admin
INSERT INTO `role_permissions` (`role_id`, `permission_id`)
SELECT @super_admin_role, `id`
FROM `permissions`
WHERE `module` IN ('employees', 'departments')
ON DUPLICATE KEY UPDATE `role_id` = VALUES(`role_id`);

-- ============================================
-- 8. Create Indexes for Performance
-- ============================================
-- Additional indexes for better query performance
ALTER TABLE `employees` 
  ADD INDEX `idx_qr_code_lookup` (`qr_code`, `status`),
  ADD INDEX `idx_department_status` (`department_id`, `status`),
  ADD INDEX `idx_join_date` (`join_date`);

ALTER TABLE `employee_documents`
  ADD INDEX `idx_employee_type` (`employee_id`, `document_type`);

-- ============================================
-- End of Script
-- ============================================

