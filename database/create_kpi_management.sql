-- ============================================
-- KPI MANAGEMENT SYSTEM - DATABASE SCHEMA
-- ============================================
-- Created: 2025-11-05
-- Database: ansar
-- Purpose: KPI templates, periods, assignments, updates and reviews
-- ============================================

USE ansar;

-- ============================================
-- 1. KPI PERIODS
-- ============================================
CREATE TABLE IF NOT EXISTS kpi_periods (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  has_midyear TINYINT(1) NOT NULL DEFAULT 0,
  mid_review_start_date DATE NULL,
  mid_review_end_date DATE NULL,
  status ENUM('draft','open','closed') DEFAULT 'draft',
  created_by INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_status (status),
  INDEX idx_dates (start_date, end_date),
  FOREIGN KEY (created_by) REFERENCES admins(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 2. KPI TEMPLATES
-- ============================================
CREATE TABLE IF NOT EXISTS kpi_templates (
  id INT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  title VARCHAR(150) NOT NULL,
  description TEXT,
  unit ENUM('number','percent','boolean') NOT NULL,
  default_weight DECIMAL(5,2) NOT NULL DEFAULT 10.00,
  owner_scope ENUM('company','department','role') DEFAULT 'company',
  is_active TINYINT(1) DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 3. KPI ASSIGNMENTS
-- ============================================
CREATE TABLE IF NOT EXISTS kpi_assignments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  period_id INT NOT NULL,
  employee_id INT NOT NULL,
  template_id INT NOT NULL,
  target_value DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  weight DECIMAL(5,2) NOT NULL DEFAULT 10.00,
  reviewer_admin_id INT NULL,
  status ENUM('draft','in_progress','submitted','reviewed','approved','rejected') DEFAULT 'draft',
  submitted_at DATETIME NULL,
  approved_at DATETIME NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_assignment (period_id, employee_id, template_id),
  INDEX idx_employee_period (employee_id, period_id),
  INDEX idx_status (status),
  FOREIGN KEY (period_id) REFERENCES kpi_periods(id) ON DELETE CASCADE,
  FOREIGN KEY (template_id) REFERENCES kpi_templates(id) ON DELETE RESTRICT,
  FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  FOREIGN KEY (reviewer_admin_id) REFERENCES admins(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 4. KPI UPDATES (progress & evidence)
-- ============================================
CREATE TABLE IF NOT EXISTS kpi_updates (
  id INT AUTO_INCREMENT PRIMARY KEY,
  assignment_id INT NOT NULL,
  update_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  actual_value DECIMAL(12,2) DEFAULT NULL,
  remarks TEXT,
  evidence_url VARCHAR(255) DEFAULT NULL,
  INDEX idx_assignment (assignment_id),
  FOREIGN KEY (assignment_id) REFERENCES kpi_assignments(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 5. KPI REVIEWS (PPP/PPK)
-- ============================================
CREATE TABLE IF NOT EXISTS kpi_reviews (
  id INT AUTO_INCREMENT PRIMARY KEY,
  assignment_id INT NOT NULL,
  reviewer_admin_id INT NOT NULL,
  reviewer_role ENUM('PPP','PPK','HR') DEFAULT 'PPP',
  phase ENUM('mid','final') DEFAULT 'final',
  score DECIMAL(5,2) NOT NULL,
  remarks TEXT,
  decision ENUM('approve','reject') NOT NULL,
  decided_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_assignment (assignment_id),
  FOREIGN KEY (assignment_id) REFERENCES kpi_assignments(id) ON DELETE CASCADE,
  FOREIGN KEY (reviewer_admin_id) REFERENCES admins(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 6A. KPI COMPETENCIES (LNPT Rubrics)
-- ============================================
CREATE TABLE IF NOT EXISTS kpi_competencies (
  id INT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(50) NOT NULL UNIQUE,
  title VARCHAR(150) NOT NULL,
  description TEXT,
  weight DECIMAL(5,2) NOT NULL DEFAULT 10.00,
  is_active TINYINT(1) DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS kpi_competency_scores (
  id INT AUTO_INCREMENT PRIMARY KEY,
  period_id INT NOT NULL,
  employee_id INT NOT NULL,
  competency_id INT NOT NULL,
  phase ENUM('mid','final') DEFAULT 'final',
  score DECIMAL(5,2) NOT NULL,
  reviewer_admin_id INT NOT NULL,
  reviewed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_comp_score (period_id, employee_id, competency_id, phase),
  FOREIGN KEY (period_id) REFERENCES kpi_periods(id) ON DELETE CASCADE,
  FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
  FOREIGN KEY (competency_id) REFERENCES kpi_competencies(id) ON DELETE RESTRICT,
  FOREIGN KEY (reviewer_admin_id) REFERENCES admins(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 6B. KPI GRADE BANDS & FINAL RESULTS
-- ============================================
CREATE TABLE IF NOT EXISTS kpi_grade_bands (
  id INT AUTO_INCREMENT PRIMARY KEY,
  min_score DECIMAL(5,2) NOT NULL,
  max_score DECIMAL(5,2) NOT NULL,
  grade VARCHAR(10) NOT NULL,
  description VARCHAR(255) NULL,
  bonus_type ENUM('fixed','percent') DEFAULT 'fixed',
  bonus_value DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  UNIQUE KEY uq_band (min_score, max_score)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS kpi_employee_results (
  id INT AUTO_INCREMENT PRIMARY KEY,
  period_id INT NOT NULL,
  employee_id INT NOT NULL,
  final_score DECIMAL(6,3) NOT NULL,
  grade VARCHAR(10) NULL,
  bonus_amount DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  computed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_result (period_id, employee_id),
  FOREIGN KEY (period_id) REFERENCES kpi_periods(id) ON DELETE CASCADE,
  FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 6C. DEFAULT SEED DATA (Optional)
-- ============================================
-- Seed sample competencies
INSERT INTO kpi_competencies (code, title, description, weight, is_active) VALUES
('COMP_TEAM', 'Teamwork', 'Works collaboratively across teams', 10.00, 1),
('COMP_COMM', 'Communication', 'Clear written and verbal communication', 10.00, 1),
('COMP_INTEG', 'Integrity', 'Acts with honesty and ethics', 10.00, 1)
ON DUPLICATE KEY UPDATE title = VALUES(title), description = VALUES(description), weight = VALUES(weight), is_active = VALUES(is_active);

-- Seed grade bands (A, B, C, D)
INSERT INTO kpi_grade_bands (min_score, max_score, grade, description, bonus_type, bonus_value) VALUES
(90.00, 100.00, 'A', 'Cemerlang', 'percent', 10.00),
(80.00, 89.99, 'B', 'Baik', 'percent', 6.00),
(70.00, 79.99, 'C', 'Memuaskan', 'percent', 3.00),
(0.00, 69.99, 'D', 'Perlu Penambahbaikan', 'fixed', 0.00)
ON DUPLICATE KEY UPDATE grade = VALUES(grade), description = VALUES(description), bonus_type = VALUES(bonus_type), bonus_value = VALUES(bonus_value);

-- ============================================
-- 6. PERMISSIONS (HR category)
-- ============================================
INSERT INTO permissions (module, action, name, description, category) VALUES
('kpi_templates','view','kpi_templates_view','View KPI templates','human_resources'),
('kpi_templates','create','kpi_templates_create','Create KPI templates','human_resources'),
('kpi_templates','edit','kpi_templates_edit','Edit KPI templates','human_resources'),
('kpi_templates','delete','kpi_templates_delete','Delete KPI templates','human_resources'),
('kpi_periods','view','kpi_periods_view','View KPI periods','human_resources'),
('kpi_periods','create','kpi_periods_create','Create KPI periods','human_resources'),
('kpi_periods','edit','kpi_periods_edit','Edit KPI periods','human_resources'),
('kpi_periods','close','kpi_periods_close','Close KPI periods','human_resources'),
('kpi_assignments','view','kpi_assignments_view','View KPI assignments','human_resources'),
('kpi_assignments','create','kpi_assignments_create','Create/assign KPIs','human_resources'),
('kpi_assignments','edit','kpi_assignments_edit','Edit KPI assignments','human_resources'),
('kpi_assignments','delete','kpi_assignments_delete','Delete KPI assignments','human_resources'),
('kpi_reviews','view','kpi_reviews_view','View KPI reviews','human_resources'),
('kpi_reviews','approve','kpi_reviews_approve','Approve KPI submissions','human_resources'),
('kpi_reviews','reject','kpi_reviews_reject','Reject KPI submissions','human_resources'),
('kpi_competencies','view','kpi_competencies_view','View KPI competencies','human_resources'),
('kpi_competencies','create','kpi_competencies_create','Create KPI competencies','human_resources'),
('kpi_competencies','edit','kpi_competencies_edit','Edit KPI competencies','human_resources'),
('kpi_competencies','delete','kpi_competencies_delete','Delete KPI competencies','human_resources'),
('kpi_grades','view','kpi_grades_view','View KPI grade bands','human_resources'),
('kpi_grades','create','kpi_grades_create','Create KPI grade bands','human_resources'),
('kpi_grades','edit','kpi_grades_edit','Edit KPI grade bands','human_resources'),
('kpi_grades','delete','kpi_grades_delete','Delete KPI grade bands','human_resources')
ON DUPLICATE KEY UPDATE description=VALUES(description), category=VALUES(category);

-- ============================================
-- 7. ASSIGN ALL KPI PERMISSIONS TO SUPER ADMIN (optional)
-- ============================================
SET @admin_role_id = (SELECT id FROM roles WHERE name = 'Super Admin' LIMIT 1);
INSERT INTO role_permissions (role_id, permission_id)
SELECT @admin_role_id, p.id
FROM permissions p
WHERE p.module IN ('kpi_templates','kpi_periods','kpi_assignments','kpi_reviews')
   OR p.module IN ('kpi_competencies','kpi_grades')
ON DUPLICATE KEY UPDATE role_id = role_id;

-- ============================================
-- END OF KPI MANAGEMENT SCHEMA
-- ============================================


