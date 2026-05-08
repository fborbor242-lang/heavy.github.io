-- ============================================
-- OFFERINGS TABLE MIGRATION
-- Run this in phpMyAdmin or MySQL
-- Changes offerings from per-member to per-service
-- ============================================

USE church_db;

-- Step 1: Remove member_id foreign key and column
ALTER TABLE offerings DROP FOREIGN KEY offerings_ibfk_1;
ALTER TABLE offerings DROP COLUMN member_id;

-- Step 2: Rename received_by to recorded_by for clarity
ALTER TABLE offerings CHANGE received_by recorded_by INT;

-- Step 3: Rename amount to reflect total collected (optional, keeps same column name)
-- No rename needed, amount stays as is

-- Done. New offerings table structure:
-- id, amount, service_date, service_type, payment_method, recorded_by, notes, created_at
