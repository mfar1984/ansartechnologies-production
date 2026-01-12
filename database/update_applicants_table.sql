-- Update applicants table with detailed fields
-- Run this script to add new columns to the existing applicants table

-- Drop existing table and recreate with all fields
DROP TABLE IF EXISTS applicants;

CREATE TABLE applicants (
  id INT AUTO_INCREMENT PRIMARY KEY,
  application_no VARCHAR(50) UNIQUE NOT NULL,
  
  -- Job Information
  job_id INT NOT NULL,
  
  -- Personal Information
  full_name VARCHAR(255) NOT NULL,
  identity_card VARCHAR(20) NOT NULL,
  email VARCHAR(255) NOT NULL,
  phone VARCHAR(20) NOT NULL,
  date_of_birth DATE,
  gender ENUM('Male', 'Female'),
  nationality VARCHAR(100),
  marital_status VARCHAR(50),
  
  -- Address Information (IC Address)
  ic_address TEXT,
  ic_postcode VARCHAR(10),
  ic_city VARCHAR(100),
  ic_state VARCHAR(100),
  
  -- Correspondence Address
  correspondence_address TEXT,
  correspondence_postcode VARCHAR(10),
  correspondence_city VARCHAR(100),
  correspondence_state VARCHAR(100),
  same_as_ic_address BOOLEAN DEFAULT FALSE,
  
  -- Education & Professional Experience
  highest_education VARCHAR(100),
  field_of_study VARCHAR(255),
  institution VARCHAR(255),
  graduation_year VARCHAR(10),
  years_of_experience INT DEFAULT 0,
  current_position VARCHAR(255),
  current_company VARCHAR(255),
  expected_salary VARCHAR(100),
  notice_period VARCHAR(50),
  
  -- Emergency Contact
  emergency_contact_name VARCHAR(255),
  emergency_contact_relationship VARCHAR(100),
  emergency_contact_phone VARCHAR(20),
  
  -- Professional References
  reference1_name VARCHAR(255),
  reference1_position VARCHAR(255),
  reference1_company VARCHAR(255),
  reference1_phone VARCHAR(20),
  
  reference2_name VARCHAR(255),
  reference2_position VARCHAR(255),
  reference2_company VARCHAR(255),
  reference2_phone VARCHAR(20),
  
  -- Additional Information
  how_did_you_hear VARCHAR(100),
  available_start_date DATE,
  willing_to_relocate ENUM('Yes', 'No', 'Maybe'),
  additional_info TEXT,
  
  -- File Paths
  resume_path VARCHAR(500),
  cover_letter_path VARCHAR(500),
  certificates_path VARCHAR(500),
  
  -- Application Status
  status ENUM('pending', 'shortlisted', 'interview-scheduled', 'offered', 'rejected', 'hired') DEFAULT 'pending',
  
  -- Timestamps
  submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  
  -- Foreign Key
  FOREIGN KEY (job_id) REFERENCES career_postings(id) ON DELETE CASCADE,
  
  -- Indexes for performance
  INDEX idx_job_id (job_id),
  INDEX idx_status (status),
  INDEX idx_email (email),
  INDEX idx_application_no (application_no),
  INDEX idx_submitted_at (submitted_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create uploads directory structure note
-- Ensure the following directory exists: /public/uploads/applications/
-- This will store: resumes, cover_letters, and certificates

