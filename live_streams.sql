USE church_db;

CREATE TABLE IF NOT EXISTS live_streams (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    platform ENUM('youtube','facebook','zoom') NOT NULL,
    stream_url TEXT NOT NULL,
    description TEXT,
    status ENUM('upcoming','live','ended') DEFAULT 'upcoming',
    scheduled_at DATETIME,
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
);
