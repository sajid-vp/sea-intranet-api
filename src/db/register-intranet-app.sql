-- =============================================================
-- SEA Intranet: Register Application, Role, Permissions & User
-- Target DB   : sea-platform-db
-- User        : svpeedikayil@sea.ac.ae
-- Run         : Get-Content "...\register-intranet-app.sql" | mysql -u root --password=""
-- =============================================================

USE `sea-platform-db`;

-- ─────────────────────────────────────────────────────────────
-- 1. Extend the ENUM to include Intranet-Application
-- ─────────────────────────────────────────────────────────────
ALTER TABLE `applications`
  MODIFY COLUMN `key` ENUM(
    'Platform-Administration-Application',
    'Public-Calendar-Application',
    'Strategy-Application',
    'Faculty-Operation-Application',
    'Student-Attendance-Application',
    'Intranet-Application'
  ) NOT NULL;

-- ─────────────────────────────────────────────────────────────
-- 2. Insert the Intranet Application row
-- ─────────────────────────────────────────────────────────────
SET @app_id = UUID();

INSERT INTO `applications`
  (`id`, `name`, `description`, `URL`, `key`, `status`, `createdAt`, `updatedAt`)
VALUES (
  @app_id,
  'Intranet Application',
  'The SEA Intranet portal for announcements, quick links, news, social feed, and internal communications.',
  'http://localhost:8080',
  'Intranet-Application',
  'Available',
  NOW(),
  NOW()
);

-- ─────────────────────────────────────────────────────────────
-- 3. Create the Intranet Admin role linked to that application
-- ─────────────────────────────────────────────────────────────
SET @role_id = UUID();

INSERT INTO `roles`
  (`id`, `applicationId`, `name`, `description`, `color`,
   `isDeletable`, `isStudentDefault`, `isFacultyDefault`, `isEmployeeDefault`,
   `createdAt`, `updatedAt`)
VALUES (
  @role_id,
  @app_id,
  'Intranet Admin',
  'Full access to all Intranet features including announcements, quick links, news, social feed, and directory.',
  'from-[hsl(var(--teal))] to-[hsl(var(--turquoise))]',
  FALSE,
  FALSE,
  FALSE,
  FALSE,
  NOW(),
  NOW()
);

-- ─────────────────────────────────────────────────────────────
-- 4. Assign all Intranet permission keys (219–245) to the role
-- ─────────────────────────────────────────────────────────────
INSERT INTO `role-permissions` (`id`, `roleId`, `permissionKey`, `createdAt`, `updatedAt`) VALUES
  -- Root
  (UUID(), @role_id, 219, NOW(), NOW()),  -- IntranetApp
  (UUID(), @role_id, 220, NOW(), NOW()),  -- IntranetEndUser
  -- Announcements
  (UUID(), @role_id, 221, NOW(), NOW()),  -- ManageAnnouncements
  (UUID(), @role_id, 222, NOW(), NOW()),  -- ManageAnnouncementsCreate
  (UUID(), @role_id, 223, NOW(), NOW()),  -- ManageAnnouncementsRead
  (UUID(), @role_id, 224, NOW(), NOW()),  -- ManageAnnouncementsUpdateDetails
  (UUID(), @role_id, 225, NOW(), NOW()),  -- ManageAnnouncementsDelete
  -- Quick Links
  (UUID(), @role_id, 226, NOW(), NOW()),  -- ManageQuickLinks
  (UUID(), @role_id, 227, NOW(), NOW()),  -- ManageQuickLinksCreate
  (UUID(), @role_id, 228, NOW(), NOW()),  -- ManageQuickLinksRead
  (UUID(), @role_id, 229, NOW(), NOW()),  -- ManageQuickLinksUpdateDetails
  (UUID(), @role_id, 230, NOW(), NOW()),  -- ManageQuickLinksDelete
  -- Leadership Message
  (UUID(), @role_id, 231, NOW(), NOW()),  -- ManageLeadershipMessage
  (UUID(), @role_id, 232, NOW(), NOW()),  -- ManageLeadershipMessageRead
  (UUID(), @role_id, 233, NOW(), NOW()),  -- ManageLeadershipMessageUpdateDetails
  -- News
  (UUID(), @role_id, 234, NOW(), NOW()),  -- ManageNews
  (UUID(), @role_id, 235, NOW(), NOW()),  -- ManageNewsCreate
  (UUID(), @role_id, 236, NOW(), NOW()),  -- ManageNewsRead
  (UUID(), @role_id, 237, NOW(), NOW()),  -- ManageNewsUpdateDetails
  (UUID(), @role_id, 238, NOW(), NOW()),  -- ManageNewsDelete
  -- Social Feed
  (UUID(), @role_id, 239, NOW(), NOW()),  -- ManageSocialFeed
  (UUID(), @role_id, 240, NOW(), NOW()),  -- ManageSocialFeedCreate
  (UUID(), @role_id, 241, NOW(), NOW()),  -- ManageSocialFeedRead
  (UUID(), @role_id, 242, NOW(), NOW()),  -- ManageSocialFeedDelete
  -- Directory
  (UUID(), @role_id, 243, NOW(), NOW()),  -- ManageDirectory
  (UUID(), @role_id, 244, NOW(), NOW()),  -- ManageDirectoryRead
  -- Admin
  (UUID(), @role_id, 245, NOW(), NOW());  -- IntranetAdmin

-- ─────────────────────────────────────────────────────────────
-- 5. Assign the role to svpeedikayil@sea.ac.ae
-- ─────────────────────────────────────────────────────────────
INSERT INTO `account-roles` (`accountId`, `roleId`, `createdAt`, `updatedAt`)
SELECT `id`, @role_id, NOW(), NOW()
FROM `accounts`
WHERE `email` = 'svpeedikayil@sea.ac.ae'
LIMIT 1;

-- ─────────────────────────────────────────────────────────────
-- Verify
-- ─────────────────────────────────────────────────────────────
SELECT
  a.email,
  r.name  AS role_name,
  app.key AS application_key,
  app.URL AS application_url
FROM `accounts` a
JOIN `account-roles` ar ON ar.accountId = a.id
JOIN `roles`         r  ON r.id = ar.roleId
JOIN `applications`  app ON app.id = r.applicationId
WHERE a.email = 'svpeedikayil@sea.ac.ae'
  AND app.key = 'Intranet-Application';
