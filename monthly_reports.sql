-- Monthly Reports Table
USE church_db;

CREATE TABLE IF NOT EXISTS dept_monthly_reports (
    id INT AUTO_INCREMENT PRIMARY KEY,
    department ENUM('men','women','youth','children') NOT NULL,
    report_month INT NOT NULL,
    report_year INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    summary TEXT NOT NULL,
    activities TEXT,
    attendance_count INT DEFAULT 0,
    total_contributions DECIMAL(10,2) DEFAULT 0,
    challenges TEXT,
    prayer_points TEXT,
    submitted_by INT,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('pending','approved','rejected') DEFAULT 'pending',
    reviewed_by INT,
    reviewed_at TIMESTAMP NULL,
    rejection_reason TEXT,
    FOREIGN KEY (submitted_by) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL
);
