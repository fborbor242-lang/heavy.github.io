USE church_db;
ALTER TABLE announcements ADD COLUMN IF NOT EXISTS status ENUM('pending','approved','expired') DEFAULT 'pending';
