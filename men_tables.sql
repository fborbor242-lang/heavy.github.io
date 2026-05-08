-- ============================================
-- MEN'S DEPARTMENT TABLES
-- Run in phpMyAdmin on church_db
-- ============================================

USE church_db;

CREATE TABLE IF NOT EXISTS men_members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    age_group ENUM('young_men','middle_aged','elderly') NOT NULL,
    occupation VARCHAR(100),
    joined_at DATE,
    status ENUM('active','inactive') DEFAULT 'active',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS men_leadership (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    position ENUM('chairman','vice_chairman','secretary','treasurer','welfare_officer','organizer') NOT NULL,
    start_date DATE,
    end_date DATE,
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS men_meetings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    meeting_date DATE NOT NULL,
    meeting_time TIME,
    venue VARCHAR(200),
    agenda TEXT,
    minutes TEXT,
    meeting_type ENUM('weekly','monthly','special') DEFAULT 'monthly',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS men_meeting_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    meeting_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (meeting_id) REFERENCES men_meetings(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS men_dues (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    payment_method ENUM('cash','bank','mobile_money') DEFAULT 'cash',
    date DATE NOT NULL,
    status ENUM('paid','unpaid') DEFAULT 'paid',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS men_welfare (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    welfare_type ENUM('sickness','bereavement','new_baby','in_need','other') NOT NULL,
    description TEXT,
    amount_given DECIMAL(10,2) DEFAULT 0,
    date_of_support DATE,
    status ENUM('pending','done') DEFAULT 'pending',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS men_events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    event_type ENUM('conference','outreach','retreat','mens_day','fundraising','other') DEFAULT 'other',
    event_date DATE NOT NULL,
    event_time TIME,
    venue VARCHAR(200),
    budget DECIMAL(10,2) DEFAULT 0,
    amount_raised DECIMAL(10,2) DEFAULT 0,
    status ENUM('upcoming','ongoing','completed') DEFAULT 'upcoming',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS men_event_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (event_id) REFERENCES men_events(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS men_fundraising (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT,
    member_id INT,
    donor_name VARCHAR(200),
    amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('cash','bank','mobile_money') DEFAULT 'cash',
    date DATE NOT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (event_id) REFERENCES men_events(id) ON DELETE SET NULL,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS men_training (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    training_type ENUM('bible_study','skills','mentorship','guest_speaker') NOT NULL,
    trainer VARCHAR(200),
    training_date DATE NOT NULL,
    training_time TIME,
    venue VARCHAR(200),
    description TEXT,
    status ENUM('upcoming','completed') DEFAULT 'upcoming',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS men_training_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    training_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (training_id) REFERENCES men_training(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS men_announcements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    posted_by INT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at DATE,
    FOREIGN KEY (posted_by) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS men_prayer_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    request TEXT NOT NULL,
    status ENUM('pending','answered') DEFAULT 'pending',
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS men_birthdays (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    birth_date DATE NOT NULL,
    last_celebrated YEAR,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS men_expenses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    category ENUM('welfare','event','training','office','other') DEFAULT 'other',
    payment_method ENUM('cash','bank','mobile_money') DEFAULT 'cash',
    date DATE NOT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS men_donations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT DEFAULT NULL,
    donor_name VARCHAR(200) DEFAULT NULL,
    donor_phone VARCHAR(20) DEFAULT NULL,
    amount DECIMAL(10,2) NOT NULL,
    donation_type ENUM('general','building_fund','mission','charity','equipment','other') DEFAULT 'general',
    payment_method ENUM('cash','bank','mobile_money','cheque') DEFAULT 'cash',
    date DATE NOT NULL,
    received_by VARCHAR(200),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL
);
