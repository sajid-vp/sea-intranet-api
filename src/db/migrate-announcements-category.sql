-- Add category column to announcements
-- Run: Get-Content "...\migrate-announcements-category.sql" | mysql -u root --password="root"

USE `sea_intranet`;

ALTER TABLE `announcements`
  ADD COLUMN `category` VARCHAR(100) NOT NULL DEFAULT 'General'
  AFTER `priority`;

-- Back-fill seed rows with sensible categories
UPDATE `announcements` SET `category` = 'Programs'    WHERE title LIKE '%Spring Programs%';
UPDATE `announcements` SET `category` = 'Operations'  WHERE title LIKE '%Campus Closure%';
UPDATE `announcements` SET `category` = 'Partnerships' WHERE title LIKE '%Partnership%';
