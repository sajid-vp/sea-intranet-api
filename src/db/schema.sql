-- SEA Intranet Database Schema
-- Run: mysql -u root -p sea_intranet < src/db/schema.sql

CREATE DATABASE IF NOT EXISTS sea_intranet
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE sea_intranet;

-- ─────────────────────────────────────────────
-- Announcements
-- ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS announcements (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  title       VARCHAR(255) NOT NULL,
  description TEXT         NOT NULL,
  date        DATE         NOT NULL,
  priority    ENUM('high', 'medium', 'normal') NOT NULL DEFAULT 'normal',
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ─────────────────────────────────────────────
-- Quick Links
-- ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS quick_links (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  title       VARCHAR(100) NOT NULL,
  description VARCHAR(255),
  icon_name   VARCHAR(50)  NOT NULL DEFAULT 'Link',
  href        VARCHAR(500) NOT NULL,
  color       VARCHAR(150) NOT NULL DEFAULT 'from-primary to-[hsl(var(--light-blue))]',
  external    BOOLEAN      NOT NULL DEFAULT TRUE,
  order_index INT          NOT NULL DEFAULT 0,
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ─────────────────────────────────────────────
-- Leadership Message (single active row)
-- ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS leadership_message (
  id              INT AUTO_INCREMENT PRIMARY KEY,
  leader_name     VARCHAR(255) NOT NULL,
  leader_title    VARCHAR(255) NOT NULL,
  avatar_url      VARCHAR(500),
  message_title   VARCHAR(255) NOT NULL,
  message_content TEXT         NOT NULL,
  updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
