-- ============================================================
-- SEA Intranet: Employee Spotlight permissions
-- Target DB : sea-platform-db
-- Run AFTER register-intranet-app.sql
-- Run       : Get-Content "...\migrate-spotlight-permissions.sql" | mysql -u root --password=""
-- ============================================================

USE `sea-platform-db`;

-- Resolve the Intranet Admin role id
SET @role_id = (
  SELECT r.id FROM `roles` r
  JOIN `applications` a ON a.id = r.applicationId
  WHERE a.key = 'Intranet-Application' AND r.name = 'Intranet Admin'
  LIMIT 1
);

-- Add Spotlight permissions (keys 246-250) to Intranet Admin role
INSERT IGNORE INTO `role-permissions` (`id`, `roleId`, `permissionKey`, `createdAt`, `updatedAt`) VALUES
  (UUID(), @role_id, 246, NOW(), NOW()),  -- ManageSpotlight
  (UUID(), @role_id, 247, NOW(), NOW()),  -- ManageSpotlightCreate
  (UUID(), @role_id, 248, NOW(), NOW()),  -- ManageSpotlightRead
  (UUID(), @role_id, 249, NOW(), NOW()),  -- ManageSpotlightUpdateDetails
  (UUID(), @role_id, 250, NOW(), NOW());  -- ManageSpotlightDelete
