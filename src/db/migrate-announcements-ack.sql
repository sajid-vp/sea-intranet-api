-- Add type label + acknowledgment columns to announcements
-- Also fix Research / Nurseries quick-link icons
-- Run: Get-Content "...\migrate-announcements-ack.sql" | & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root --password="root"

USE `sea_intranet`;

-- ── Announcements: add type + requires_acknowledgment ──────────────────────────
ALTER TABLE `announcements`
  ADD COLUMN `type` ENUM('Important','Notice','Update','General') NOT NULL DEFAULT 'Update'
    AFTER `category`,
  ADD COLUMN `requires_acknowledgment` BOOLEAN NOT NULL DEFAULT FALSE
    AFTER `type`;

-- Back-fill type from existing priority values
UPDATE `announcements` SET `type` = 'Important' WHERE priority = 'high';
UPDATE `announcements` SET `type` = 'Notice'    WHERE priority = 'medium';
UPDATE `announcements` SET `type` = 'Update'    WHERE priority = 'normal';

-- ── Quick Links: fix Research & Nurseries icons ────────────────────────────────
UPDATE `quick_links` SET `icon_name` = 'Microscope' WHERE title = 'Research';
UPDATE `quick_links` SET `icon_name` = 'Baby'       WHERE title = 'Nurseries';
