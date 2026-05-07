-- Add video_url to social_posts
USE sea_intranet;

ALTER TABLE social_posts
  ADD COLUMN video_url VARCHAR(500) NULL AFTER image_url;
