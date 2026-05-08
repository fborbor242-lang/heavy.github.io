-- ============================================
-- CHILDREN DEPARTMENT TABLES
-- Import this file into phpMyAdmin
-- Database: church_db
-- ============================================

USE church_db;

-- 1. CHILDREN (extends youth table with age_group='children')
-- This table stores children-specific details
CREATE TABLE IF NOT EXISTS children (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    parent_name VARCHAR(200),
    parent_phone VARCHAR(20),
    parent_email VARCHAR(100),
    school VARCHAR(200),
    grade VARCHAR(50),
    date_of_birth DATE,
    gender ENUM('male','female'),
    joined_at DATE,
    status ENUM('active','inactive') DEFAULT 'active',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 2. CHILDREN ATTENDANCE
CREATE TABLE IF NOT EXISTS children_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    child_id INT NOT NULL,
    service_date DATE NOT NULL,
    service_type ENUM('sunday','midweek','special') DEFAULT 'sunday',
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_by INT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (child_id) REFERENCES children(id) ON DELETE CASCADE,
    FOREIGN KEY (recorded_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 3. CHILDREN EVENTS
CREATE TABLE IF NOT EXISTS children_events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    event_date DATE NOT NULL,
    event_time TIME,
    location VARCHAR(200),
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 4. CHILDREN ANNOUNCEMENTS
CREATE TABLE IF NOT EXISTS children_announcements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    posted_by INT,
    expires_at DATE,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (posted_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 5. CHILDREN CONTRIBUTIONS
CREATE TABLE IF NOT EXISTS children_contributions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    child_id INT NOT NULL,
    contribution_type ENUM('offering','donation','special') NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('cash','bank','mobile_money','cheque') DEFAULT 'cash',
    date DATE NOT NULL,
    received_by INT,
    status ENUM('confirmed','pending') DEFAULT 'pending',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (child_id) REFERENCES children(id) ON DELETE CASCADE,
    FOREIGN KEY (received_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Also add department column to shared events and announcements tables
ALTER TABLE events ADD COLUMN IF NOT EXISTS department VARCHAR(50) DEFAULT NULL;
ALTER TABLE announcements ADD COLUMN IF NOT EXISTS department VARCHAR(50) DEFAULT NULL;
