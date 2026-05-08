USE church_db;

-- Add marital_status to member_registrations
ALTER TABLE member_registrations
    ADD COLUMN IF NOT EXISTS marital_status ENUM('Single','Married','Widowed','Divorced') DEFAULT NULL AFTER gender;

-- Expand department options
ALTER TABLE member_registrations
    MODIFY COLUMN department ENUM('Women','Men','Youth','Children','Choir','Ushering','General') DEFAULT NULL;

-- Expand gender to match form values (capitalised)
ALTER TABLE member_registrations
    MODIFY COLUMN gender ENUM('Male','Female') NOT NULL;
