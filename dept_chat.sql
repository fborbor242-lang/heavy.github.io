USE church_db;

CREATE TABLE IF NOT EXISTS dept_chats (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    department ENUM('men','women','youth','children') NOT NULL,
    sender ENUM('member','dept') NOT NULL,
    message TEXT NOT NULL,
    is_read TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);
