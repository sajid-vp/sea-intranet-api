-- Persistent acknowledgment tracking (server-side, survives browser/device changes)
-- Run: Get-Content "...\migrate-announcements-acknowledgments.sql" | & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root --password="root"

USE `sea_intranet`;

CREATE TABLE IF NOT EXISTS `announcement_acknowledgments` (
  `id`              INT AUTO_INCREMENT PRIMARY KEY,
  `announcement_id` INT          NOT NULL,
  `user_email`      VARCHAR(255) NOT NULL,
  `acknowledged_at` TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `uq_ack` (`announcement_id`, `user_email`),
  CONSTRAINT `fk_ack_announcement`
    FOREIGN KEY (`announcement_id`) REFERENCES `announcements`(`id`) ON DELETE CASCADE
);
