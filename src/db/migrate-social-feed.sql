-- ============================================================
-- SEA Intranet: Social Feed tables
-- Target DB : sea_intranet
-- Run       : Get-Content "...\migrate-social-feed.sql" | mysql -u root --password=""
-- ============================================================

USE `sea_intranet`;

-- Posts
CREATE TABLE IF NOT EXISTS social_posts (
  id                          INT AUTO_INCREMENT PRIMARY KEY,
  author_email                VARCHAR(255) NOT NULL,
  author_name                 VARCHAR(255) NOT NULL,
  author_department           VARCHAR(255),
  author_avatar_url           VARCHAR(1000),
  content                     TEXT         NOT NULL,
  image_url                   VARCHAR(1000),
  type                        ENUM('post','kudos') NOT NULL DEFAULT 'post',
  kudos_recipient_email       VARCHAR(255),
  kudos_recipient_name        VARCHAR(255),
  kudos_recipient_department  VARCHAR(255),
  kudos_recipient_avatar_url  VARCHAR(1000),
  created_at                  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at                  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_created_at (created_at),
  INDEX idx_author    (author_email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Per-user per-post reactions  (toggle: INSERT or DELETE)
CREATE TABLE IF NOT EXISTS post_reactions (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  post_id       INT         NOT NULL,
  user_email    VARCHAR(255) NOT NULL,
  reaction_type ENUM('like','heart','celebrate') NOT NULL,
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uniq_user_post_reaction (post_id, user_email, reaction_type),
  FOREIGN KEY (post_id) REFERENCES social_posts(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Comments
CREATE TABLE IF NOT EXISTS post_comments (
  id               INT AUTO_INCREMENT PRIMARY KEY,
  post_id          INT          NOT NULL,
  author_email     VARCHAR(255) NOT NULL,
  author_name      VARCHAR(255) NOT NULL,
  author_avatar_url VARCHAR(1000),
  content          TEXT         NOT NULL,
  created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_post_id (post_id),
  FOREIGN KEY (post_id) REFERENCES social_posts(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
