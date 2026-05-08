USE church_db;

-- Member to Admin/Pastor Messages
CREATE TABLE IF NOT EXISTS member_messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    subject VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    reply TEXT,
    replied_by INT,
    replied_at TIMESTAMP NULL,
    is_read TINYINT(1) DEFAULT 0,
    member_read TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE,
    FOREIGN KEY (replied_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Member Birthday Submissions
CREATE TABLE IF NOT EXISTS member_birthdays (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    birth_date DATE NOT NULL,
    message TEXT,
    status ENUM('pending','approved','rejected') DEFAULT 'pending',
    reviewed_by INT,
    reviewed_at TIMESTAMP NULL,
    rejection_reason TEXT,
    notified TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE,
    FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL
);
