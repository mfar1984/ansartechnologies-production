-- ============================================
-- HELPDESK SYSTEM DATABASE SCHEMA
-- ============================================

-- 1. Client Users Table (for client registration)
CREATE TABLE IF NOT EXISTS client_users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(255) NOT NULL,
    contact_person VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    address TEXT,
    status ENUM('pending_verification', 'active', 'suspended') DEFAULT 'pending_verification',
    email_verified TINYINT(1) DEFAULT 0,
    email_verification_token VARCHAR(255),
    token_expires_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_verification_token (email_verification_token),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Update admin_sessions to support client sessions
-- Check and add columns if they don't exist
SET @dbname = DATABASE();
SET @tablename = 'admin_sessions';
SET @columnname1 = 'user_type';
SET @columnname2 = 'client_id';

-- Add user_type column if not exists
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
   WHERE (table_name = @tablename)
   AND (table_schema = @dbname)
   AND (column_name = @columnname1)) > 0,
  'SELECT 1',
  CONCAT('ALTER TABLE ', @tablename, ' ADD COLUMN user_type ENUM(''admin'', ''client'') DEFAULT ''admin''')
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- Add client_id column if not exists
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
   WHERE (table_name = @tablename)
   AND (table_schema = @dbname)
   AND (column_name = @columnname2)) > 0,
  'SELECT 1',
  CONCAT('ALTER TABLE ', @tablename, ' ADD COLUMN client_id INT NULL')
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- Add indexes (ignore if already exist)
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.STATISTICS
   WHERE table_schema = @dbname
   AND table_name = @tablename
   AND index_name = 'idx_user_type') > 0,
  'SELECT 1',
  CONCAT('ALTER TABLE ', @tablename, ' ADD INDEX idx_user_type (user_type)')
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.STATISTICS
   WHERE table_schema = @dbname
   AND table_name = @tablename
   AND index_name = 'idx_client_id') > 0,
  'SELECT 1',
  CONCAT('ALTER TABLE ', @tablename, ' ADD INDEX idx_client_id (client_id)')
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- 3. Helpdesk Tickets Table
CREATE TABLE IF NOT EXISTS helpdesk_tickets (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_no VARCHAR(50) UNIQUE NOT NULL,
    client_id INT NOT NULL,
    subject VARCHAR(255) NOT NULL,
    category ENUM(
        'Hardware Issues',
        'Software Issues',
        'Network & Connectivity',
        'System Performance',
        'Security & Access',
        'Billing & Payments',
        'General Inquiry',
        'Bug Report',
        'Feature Request',
        'Project Support'
    ) NOT NULL,
    priority ENUM('Low', 'Medium', 'High', 'Urgent') NOT NULL DEFAULT 'Medium',
    status ENUM('pending', 'open', 'in_progress', 'waiting_client', 'resolved', 'closed') DEFAULT 'pending',
    description TEXT NOT NULL,
    attachments JSON,
    assigned_to INT NULL,
    assigned_to_email VARCHAR(255) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP NULL,
    closed_at TIMESTAMP NULL,
    FOREIGN KEY (client_id) REFERENCES client_users(id) ON DELETE CASCADE,
    FOREIGN KEY (assigned_to) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_ticket_no (ticket_no),
    INDEX idx_client_id (client_id),
    INDEX idx_status (status),
    INDEX idx_priority (priority),
    INDEX idx_assigned_to (assigned_to),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Helpdesk Replies Table (conversation thread)
CREATE TABLE IF NOT EXISTS helpdesk_replies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_id INT NOT NULL,
    replied_by_type ENUM('client', 'admin', 'assigned_user') NOT NULL,
    replied_by_id INT NULL,
    replied_by_name VARCHAR(255) NOT NULL,
    replied_by_email VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    attachments JSON,
    is_internal_note TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ticket_id) REFERENCES helpdesk_tickets(id) ON DELETE CASCADE,
    INDEX idx_ticket_id (ticket_id),
    INDEX idx_replied_by_type (replied_by_type),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Helpdesk Assignments Table (track who's assigned to tickets)
CREATE TABLE IF NOT EXISTS helpdesk_assignments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_id INT NOT NULL,
    assigned_by INT NOT NULL,
    assigned_to INT NULL,
    assigned_to_email VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    FOREIGN KEY (ticket_id) REFERENCES helpdesk_tickets(id) ON DELETE CASCADE,
    FOREIGN KEY (assigned_by) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (assigned_to) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_ticket_id (ticket_id),
    INDEX idx_assigned_to (assigned_to)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. Add Helpdesk Permissions
INSERT IGNORE INTO permissions (module, action, name, description, category, created_at) VALUES
('helpdesk', 'view', 'View Helpdesk', 'View all helpdesk tickets', 'Helpdesk', NOW()),
('helpdesk', 'manage', 'Manage Helpdesk', 'Manage helpdesk tickets (assign, update status, etc)', 'Helpdesk', NOW()),
('helpdesk', 'reply', 'Reply to Tickets', 'Reply to helpdesk tickets', 'Helpdesk', NOW()),
('helpdesk', 'delete', 'Delete Tickets', 'Delete helpdesk tickets', 'Helpdesk', NOW()),
('helpdesk', 'assign', 'Assign Tickets', 'Assign tickets to users', 'Helpdesk', NOW());

-- ============================================
-- HELPDESK SYSTEM SETUP COMPLETE
-- ============================================

