-- ============================================
-- WOMEN'S DEPARTMENT TABLES
-- Run this in phpMyAdmin SQL tab
-- ============================================

USE church_db;

-- 1. WOMEN MEMBERS
CREATE TABLE women_members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    age_group ENUM('young_women','mothers','elderly') NOT NULL,
    occupation VARCHAR(100),
    joined_at DATE,
    status ENUM('active','inactive') DEFAULT 'active',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 2. WOMEN LEADERSHIP
CREATE TABLE women_leadership (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    position ENUM('chairlady','vice_chairlady','secretary','treasurer','welfare_officer','organizer') NOT NULL,
    start_date DATE,
    end_date DATE,
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 3. WOMEN MEETINGS
CREATE TABLE women_meetings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    meeting_date DATE NOT NULL,
    meeting_time TIME,
    venue VARCHAR(200),
    agenda TEXT,
    minutes TEXT,
    meeting_type ENUM('weekly','monthly','special') DEFAULT 'monthly',
    conducted_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (conducted_by) REFERENCES members(id) ON DELETE SET NULL
);

-- 4. WOMEN MEETING ATTENDANCE
CREATE TABLE women_meeting_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    meeting_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (meeting_id) REFERENCES women_meetings(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 5. WOMEN DUES
CREATE TABLE women_dues (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    payment_method ENUM('cash','bank','mobile_money') DEFAULT 'cash',
    date DATE NOT NULL,
    received_by INT,
    status ENUM('paid','unpaid') DEFAULT 'paid',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE,
    FOREIGN KEY (received_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 6. WOMEN WELFARE
CREATE TABLE women_welfare (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    welfare_type ENUM('sickness','bereavement','new_baby','in_need','other') NOT NULL,
    description TEXT,
    amount_given DECIMAL(10,2) DEFAULT 0,
    date_of_support DATE,
    supported_by INT,
    status ENUM('pending','done') DEFAULT 'pending',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE,
    FOREIGN KEY (supported_by) REFERENCES members(id) ON DELETE SET NULL
);

-- 7. WOMEN EVENTS
CREATE TABLE women_events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    event_type ENUM('conference','outreach','cooking','womens_day','retreat','fundraising','other') DEFAULT 'other',
    event_date DATE NOT NULL,
    event_time TIME,
    venue VARCHAR(200),
    budget DECIMAL(10,2) DEFAULT 0,
    amount_raised DECIMAL(10,2) DEFAULT 0,
    organizer INT,
    status ENUM('upcoming','ongoing','completed') DEFAULT 'upcoming',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (organizer) REFERENCES members(id) ON DELETE SET NULL
);

-- 8. WOMEN EVENT ATTENDANCE
CREATE TABLE women_event_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (event_id) REFERENCES women_events(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 9. WOMEN FUNDRAISING
CREATE TABLE women_fundraising (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT,
    member_id INT,
    donor_name VARCHAR(200),
    amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('cash','bank','mobile_money') DEFAULT 'cash',
    date DATE NOT NULL,
    received_by INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (event_id) REFERENCES women_events(id) ON DELETE SET NULL,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL,
    FOREIGN KEY (received_by) REFERENCES members(id) ON DELETE SET NULL
);

-- 10. WOMEN TRAINING
CREATE TABLE women_training (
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

-- 11. WOMEN TRAINING ATTENDANCE
CREATE TABLE women_training_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    training_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (training_id) REFERENCES women_training(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 12. WOMEN ANNOUNCEMENTS
CREATE TABLE women_announcements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    posted_by INT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at DATE,
    FOREIGN KEY (posted_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 13. WOMEN PRAYER REQUESTS
CREATE TABLE women_prayer_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    request TEXT NOT NULL,
    status ENUM('pending','answered') DEFAULT 'pending',
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL
);

-- 14. WOMEN BIRTHDAYS
CREATE TABLE women_birthdays (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    birth_date DATE NOT NULL,
    last_celebrated YEAR,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 15. WOMEN EXPENSES
CREATE TABLE women_expenses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    category ENUM('welfare','event','training','office','other') DEFAULT 'other',
    payment_method ENUM('cash','bank','mobile_money') DEFAULT 'cash',
    date DATE NOT NULL,
    paid_by INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (paid_by) REFERENCES members(id) ON DELETE SET NULL
);
