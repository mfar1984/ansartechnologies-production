-- Add marital_status and document fields to employees table
-- Run this to add missing columns from applicants

-- Add marital status
ALTER TABLE `employees` 
ADD COLUMN `marital_status` ENUM('single', 'married', 'divorced', 'widowed') NULL DEFAULT 'single' COMMENT 'Marital status' 
AFTER `nationality`;

-- Add document paths (from applicant data)
ALTER TABLE `employees`
ADD COLUMN `resume_path` VARCHAR(500) NULL COMMENT 'Path to resume/CV file' AFTER `profile_photo`,
ADD COLUMN `cover_letter_path` VARCHAR(500) NULL COMMENT 'Path to cover letter file' AFTER `resume_path`,
ADD COLUMN `certificates_path` VARCHAR(500) NULL COMMENT 'Path to certificates file' AFTER `cover_letter_path`;

-- Add education fields
ALTER TABLE `employees`
ADD COLUMN `highest_education` VARCHAR(100) NULL COMMENT 'Highest education level' AFTER `certificates_path`,
ADD COLUMN `field_of_study` VARCHAR(255) NULL COMMENT 'Field of study' AFTER `highest_education`,
ADD COLUMN `institution` VARCHAR(255) NULL COMMENT 'Educational institution' AFTER `field_of_study`,
ADD COLUMN `graduation_year` VARCHAR(10) NULL COMMENT 'Year of graduation' AFTER `institution`;

-- Add professional experience
ALTER TABLE `employees`
ADD COLUMN `years_of_experience` INT DEFAULT 0 COMMENT 'Years of work experience' AFTER `graduation_year`;

SELECT 'Marital status and document columns added to employees table successfully!' as message;

