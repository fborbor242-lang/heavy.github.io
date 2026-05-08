-- Run this in phpMyAdmin to update attendance status values
USE church_db;
ALTER TABLE attendance MODIFY COLUMN present ENUM('P','A','E') DEFAULT 'P';
