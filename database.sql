-- ============================================
-- CHURCH MANAGEMENT SYSTEM DATABASE
-- Import this file into phpMyAdmin or MySQL
-- ============================================

CREATE DATABASE IF NOT EXISTS church_db;
USE church_db;

-- 1. MEMBERS
CREATE TABLE members (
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
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin','pastor','secretary') DEFAULT 'secretary',
    member_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL
);

-- 3. PASTORS
CREATE TABLE pastors (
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
CREATE TABLE departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    leader_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (leader_id) REFERENCES members(id) ON DELETE SET NULL
);

-- 5. DEPARTMENT MEMBERS
CREATE TABLE department_members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    department_id INT NOT NULL,
    member_id INT NOT NULL,
    role VARCHAR(100),
    joined_at DATE,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 6. ATTENDANCE
CREATE TABLE attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    service_date DATE NOT NULL,
    service_type ENUM('sunday','midweek','special') DEFAULT 'sunday',
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 7. TITHES
CREATE TABLE tithes (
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
CREATE TABLE offerings (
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
CREATE TABLE donations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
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
CREATE TABLE contributions (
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
CREATE TABLE financials (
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
CREATE TABLE expenses (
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
CREATE TABLE events (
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
CREATE TABLE youth (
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

-- 16. CHOIR
CREATE TABLE choir (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    voice_type ENUM('soprano','alto','tenor','bass') NOT NULL,
    instrument VARCHAR(100) DEFAULT 'none',
    joined_at DATE,
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 17. CHOIR REHEARSALS
CREATE TABLE choir_rehearsals (
    id INT AUTO_INCREMENT PRIMARY KEY,
    rehearsal_date DATE NOT NULL,
    rehearsal_time TIME,
    location VARCHAR(200),
    song_title VARCHAR(200),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 18. CHOIR ATTENDANCE
CREATE TABLE choir_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    rehearsal_id INT NOT NULL,
    member_id INT NOT NULL,
    present ENUM('yes','no') DEFAULT 'yes',
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (rehearsal_id) REFERENCES choir_rehearsals(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);

-- 19. PRAYER REQUESTS
CREATE TABLE prayer_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    request TEXT NOT NULL,
    status ENUM('pending','answered') DEFAULT 'pending',
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE SET NULL
);

-- 20. SERMONS
CREATE TABLE sermons (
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

-- 21. ANNOUNCEMENTS
CREATE TABLE announcements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    posted_by INT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at DATE,
    FOREIGN KEY (posted_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 22. PROJECTS
CREATE TABLE projects (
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

-- 23. PROJECT CONTRIBUTIONS
CREATE TABLE project_contributions (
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

-- DEFAULT ADMIN USER (password: admin123)
INSERT INTO users (username, password, role) VALUES
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin');
