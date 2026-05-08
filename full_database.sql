-- ============================================
-- CHURCH MANAGEMENT SYSTEM - FULL DATABASE
-- Run this file once to create everything
-- ============================================

CREATE DATABASE IF NOT EXISTS church_db;
USE church_db;

-- 1. MEMBERS
CREATE TABLE IF NOT EXISTS members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    address TEXT,
    date_of_birth DATE,
    gender ENUM('male','female') NOT NULL,
    marital_status ENUM('single','married','divorced','widowed'),
    join_date DATE,
    photo VARCHAR(255),
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. USERS
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin','pastor','secretary') DEFAULT 'secretary',
    member_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL
);

-- 3. PASTORS
CREATE TABLE IF NOT EXISTS pastors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    title ENUM('pastor','reverend','bishop','deacon','elder') NOT NULL,
    ordination_date DATE,
    department VARCHAR(100),
    qualification TEXT,
    specialization VARCHAR(100),
    office_phone VARCHAR(20),
    office_address TEXT,
    bio TEXT,
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 4. DEPARTMENTS
CREATE TABLE IF NOT EXISTS departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    leader_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (leader_id) REFERENCES members(id) ON DELETE SET NULL
);

-- 5. DEPARTMENT MEMBERS
CREATE TABLE IF NOT EXISTS department_members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    department_id INT NOT NULL,
    member_id INT NOT NULL,
    role VARCHAR(100),
    joined_at DATE,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 6. ATTENDANCE
CREATE TABLE IF NOT EXISTS attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    service_date DATE NOT NULL,
    service_type ENUM('sunday','midweek','special') DEFAULT 'sunday',
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 7. TITHES
CREATE TABLE IF NOT EXISTS tithes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    payment_method ENUM('cash','bank','mobile_money','cheque') DEFAULT 'cash',
    date DATE NOT NULL,
    received_by INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE,
    FOREIGN KEY (received_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 8. OFFERINGS (service-based, total collected per service)
CREATE TABLE IF NOT EXISTS offerings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    amount DECIMAL(10,2) NOT NULL,
    service_date DATE NOT NULL,
    service_type ENUM('sunday','midweek','special') DEFAULT 'sunday',
    payment_method ENUM('cash','bank','mobile_money','cheque') DEFAULT 'cash',
    recorded_by INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (recorded_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 9. DONATIONS
CREATE TABLE IF NOT EXISTS donations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    donor_name VARCHAR(200),
    donor_phone VARCHAR(20),
    amount DECIMAL(10,2) NOT NULL,
    donation_type ENUM('building_fund','mission','charity','equipment','other') DEFAULT 'other',
    payment_method ENUM('cash','bank','mobile_money','cheque') DEFAULT 'cash',
    date DATE NOT NULL,
    received_by INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL,
    FOREIGN KEY (received_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 10. CONTRIBUTIONS
CREATE TABLE IF NOT EXISTS contributions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    contribution_type ENUM('tithe','offering','donation','pledge','special') NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('cash','bank','mobile_money','cheque') DEFAULT 'cash',
    reference_number VARCHAR(100),
    date DATE NOT NULL,
    received_by INT,
    status ENUM('confirmed','pending') DEFAULT 'pending',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL,
    FOREIGN KEY (received_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 11. FINANCIALS
CREATE TABLE IF NOT EXISTS financials (
    id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_type ENUM('tithe','offering','donation','expense','contribution') NOT NULL,
    member_id INT,
    amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('cash','bank','mobile_money','cheque') DEFAULT 'cash',
    category VARCHAR(100),
    date DATE NOT NULL,
    recorded_by INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL,
    FOREIGN KEY (recorded_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 12. EXPENSES
CREATE TABLE IF NOT EXISTS expenses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    category ENUM('utilities','salary','equipment','maintenance','outreach','other') DEFAULT 'other',
    payment_method ENUM('cash','bank','mobile_money','cheque') DEFAULT 'cash',
    paid_by INT,
    date DATE NOT NULL,
    receipt_file VARCHAR(255),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (paid_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 13. EVENTS
CREATE TABLE IF NOT EXISTS events (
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

-- 14. YOUTH
CREATE TABLE IF NOT EXISTS youth (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    age_group ENUM('children','teens','young_adult') NOT NULL,
    parent_name VARCHAR(200),
    parent_phone VARCHAR(20),
    school VARCHAR(200),
    grade VARCHAR(50),
    joined_at DATE,
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 15. CHOIR
CREATE TABLE IF NOT EXISTS choir (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    voice_type ENUM('soprano','alto','tenor','bass') NOT NULL,
    instrument VARCHAR(100) DEFAULT 'none',
    joined_at DATE,
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 16. CHOIR REHEARSALS
CREATE TABLE IF NOT EXISTS choir_rehearsals (
    id INT AUTO_INCREMENT PRIMARY KEY,
    rehearsal_date DATE NOT NULL,
    rehearsal_time TIME,
    location VARCHAR(200),
    song_title VARCHAR(200),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 17. CHOIR ATTENDANCE
CREATE TABLE IF NOT EXISTS choir_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    rehearsal_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (rehearsal_id) REFERENCES choir_rehearsals(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 18. PRAYER REQUESTS
CREATE TABLE IF NOT EXISTS prayer_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    request TEXT NOT NULL,
    status ENUM('pending','answered') DEFAULT 'pending',
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL
);

-- 19. SERMONS
CREATE TABLE IF NOT EXISTS sermons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    preacher INT,
    sermon_date DATE NOT NULL,
    audio_file VARCHAR(255),
    video_file VARCHAR(255),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (preacher) REFERENCES members(id) ON DELETE SET NULL
);

-- 20. ANNOUNCEMENTS
CREATE TABLE IF NOT EXISTS announcements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    posted_by INT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at DATE,
    FOREIGN KEY (posted_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 21. PROJECTS
CREATE TABLE IF NOT EXISTS projects (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    category ENUM('building','outreach','mission','equipment','renovation','community') DEFAULT 'community',
    status ENUM('planning','ongoing','completed','suspended') DEFAULT 'planning',
    budget DECIMAL(10,2),
    amount_raised DECIMAL(10,2) DEFAULT 0,
    start_date DATE,
    end_date DATE,
    project_leader INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_leader) REFERENCES members(id) ON DELETE SET NULL
);

-- 22. PROJECT CONTRIBUTIONS
CREATE TABLE IF NOT EXISTS project_contributions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT NOT NULL,
    member_id INT,
    amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('cash','bank','mobile_money','cheque') DEFAULT 'cash',
    date DATE NOT NULL,
    received_by INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL,
    FOREIGN KEY (received_by) REFERENCES users(id) ON DELETE SET NULL
);

-- ============================================
-- WOMEN'S DEPARTMENT TABLES
-- ============================================

-- 23. WOMEN MEMBERS
CREATE TABLE IF NOT EXISTS women_members (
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

-- 24. WOMEN LEADERSHIP
CREATE TABLE IF NOT EXISTS women_leadership (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    position ENUM('chairlady','vice_chairlady','secretary','treasurer','welfare_officer','organizer') NOT NULL,
    start_date DATE,
    end_date DATE,
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 25. WOMEN MEETINGS
CREATE TABLE IF NOT EXISTS women_meetings (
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

-- 26. WOMEN MEETING ATTENDANCE
CREATE TABLE IF NOT EXISTS women_meeting_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    meeting_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (meeting_id) REFERENCES women_meetings(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 27. WOMEN DUES
CREATE TABLE IF NOT EXISTS women_dues (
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

-- 28. WOMEN WELFARE
CREATE TABLE IF NOT EXISTS women_welfare (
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

-- 29. WOMEN EVENTS
CREATE TABLE IF NOT EXISTS women_events (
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

-- 30. WOMEN EVENT ATTENDANCE
CREATE TABLE IF NOT EXISTS women_event_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (event_id) REFERENCES women_events(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 31. WOMEN FUNDRAISING
CREATE TABLE IF NOT EXISTS women_fundraising (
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

-- 32. WOMEN TRAINING
CREATE TABLE IF NOT EXISTS women_training (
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

-- 33. WOMEN TRAINING ATTENDANCE
CREATE TABLE IF NOT EXISTS women_training_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    training_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (training_id) REFERENCES women_training(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 34. WOMEN ANNOUNCEMENTS
CREATE TABLE IF NOT EXISTS women_announcements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    posted_by INT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at DATE,
    FOREIGN KEY (posted_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 35. WOMEN PRAYER REQUESTS
CREATE TABLE IF NOT EXISTS women_prayer_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    request TEXT NOT NULL,
    status ENUM('pending','answered') DEFAULT 'pending',
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL
);

-- 36. WOMEN BIRTHDAYS
CREATE TABLE IF NOT EXISTS women_birthdays (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    birth_date DATE NOT NULL,
    last_celebrated YEAR,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 37. WOMEN EXPENSES
CREATE TABLE IF NOT EXISTS women_expenses (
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

-- ============================================
-- DEFAULT ADMIN USER
-- Username: admin | Password: admin123
-- ============================================
INSERT IGNORE INTO users (username, password, role) VALUES
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin');
