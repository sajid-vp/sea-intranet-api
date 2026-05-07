-- ============================================================
-- SEA Intranet: Employee Spotlight table
-- Target DB : sea_intranet
-- Run       : Get-Content "...\migrate-spotlight.sql" | mysql -u root --password=""
-- ============================================================

USE `sea_intranet`;

CREATE TABLE IF NOT EXISTS employee_spotlights (
  id              INT AUTO_INCREMENT PRIMARY KEY,
  employee_name   VARCHAR(255)  NOT NULL,
  employee_title  VARCHAR(255)  NOT NULL,
  employee_dept   VARCHAR(255),
  employee_email  VARCHAR(255),
  avatar_url      VARCHAR(1000),
  achievement     TEXT          NOT NULL,
  quote           TEXT,
  is_active       BOOLEAN       NOT NULL DEFAULT TRUE,
  spotlight_month VARCHAR(7),
  order_index     INT           NOT NULL DEFAULT 0,
  created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_active (is_active),
  INDEX idx_order  (order_index)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed: current spotlights from employeeData.ts
INSERT INTO employee_spotlights
  (employee_name, employee_title, employee_dept, employee_email, avatar_url, achievement, quote, spotlight_month, order_index)
VALUES
  ('Ahmed Hassan',
   'Head of Research', 'Research', 'ahmed.hassan@sea.ae',
   'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face',
   'Led the successful WERA membership application and established 3 new international research partnerships this quarter.',
   'Education research is not just about gathering data—it''s about transforming lives through evidence-based practices.',
   '2025-01', 1),
  ('Sarah Al Maktoum',
   'Director of Early Childhood', 'Early Childhood', 'sarah.maktoum@sea.ae',
   'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&h=100&fit=crop&crop=face',
   'Launched the new Early Childhood Excellence Framework adopted by 15 nurseries across Sharjah.',
   'Every child deserves a foundation built on curiosity, creativity, and compassion.',
   '2025-01', 2),
  ('Layla Ahmed',
   'Communications Director', 'Communications', 'layla.ahmed@sea.ae',
   'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100&h=100&fit=crop&crop=face',
   'Orchestrated SEA''s rebrand campaign reaching 2M+ audience and increased engagement by 180%.',
   'Great communication transforms complex ideas into shared understanding.',
   '2025-01', 3);
