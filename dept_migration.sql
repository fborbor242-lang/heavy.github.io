-- Run this in phpMyAdmin to add department support
ALTER TABLE events ADD COLUMN IF NOT EXISTS department VARCHAR(50) DEFAULT NULL;
ALTER TABLE announcements ADD COLUMN IF NOT EXISTS department VARCHAR(50) DEFAULT NULL;
