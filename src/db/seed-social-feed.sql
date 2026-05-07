-- ============================================================
-- SEA Intranet: Social Feed seed data
-- Target DB : sea_intranet
-- Run after migrate-social-feed.sql
-- Run       : Get-Content "...\seed-social-feed.sql" | mysql -u root --password=""
-- ============================================================

USE `sea_intranet`;

INSERT INTO social_posts
  (author_email, author_name, author_department, author_avatar_url, content, image_url, type,
   kudos_recipient_email, kudos_recipient_name, kudos_recipient_department, kudos_recipient_avatar_url,
   created_at)
VALUES

-- Regular posts
('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'Excited to share that our new Intranet portal is live! Built with React, TanStack Query, and a full Express backend. A big thank-you to everyone who contributed ideas and testing. 🚀',
 NULL, 'post', NULL, NULL, NULL, NULL,
 DATE_SUB(NOW(), INTERVAL 2 DAY)),

('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'Reminder: The quarterly IT security awareness training is now available on the LMS. Please complete it before the end of the month. It only takes about 20 minutes.',
 NULL, 'post', NULL, NULL, NULL, NULL,
 DATE_SUB(NOW(), INTERVAL 5 DAY)),

('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'We have upgraded the SharePoint storage quota from 1 TB to 5 TB across all department sites. Feel free to migrate larger project files over from local drives.',
 NULL, 'post', NULL, NULL, NULL, NULL,
 DATE_SUB(NOW(), INTERVAL 8 DAY)),

('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'Quick tip: Did you know you can use the new @Tag feature in the Social Feed to notify colleagues directly? Try it in your next post!',
 NULL, 'post', NULL, NULL, NULL, NULL,
 DATE_SUB(NOW(), INTERVAL 12 DAY)),

('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'The file manager microservice is now running at port 4002 and supports image uploads up to 20 MB. All uploaded assets are stored locally for now — AWS S3 migration is planned for Q3.',
 NULL, 'post', NULL, NULL, NULL, NULL,
 DATE_SUB(NOW(), INTERVAL 15 DAY)),

-- Kudos posts
('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'Huge shoutout to Ahmed for the incredible work on the WERA research partnership! Your dedication and expertise are making SEA shine on the global stage. Well deserved recognition!',
 NULL, 'kudos',
 'ahmed.hassan@sea.ae', 'Ahmed Hassan', 'Research',
 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face',
 DATE_SUB(NOW(), INTERVAL 3 DAY)),

('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'Congratulations to Layla and the entire Communications team for the outstanding rebrand campaign! 2M+ reach is phenomenal — you truly captured the spirit of SEA.',
 NULL, 'kudos',
 'layla.ahmed@sea.ae', 'Layla Ahmed', 'Communications',
 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100&h=100&fit=crop&crop=face',
 DATE_SUB(NOW(), INTERVAL 6 DAY)),

('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'Sarah Al Maktoum deserves a massive round of applause for launching the Early Childhood Excellence Framework. 15 nurseries across Sharjah will directly benefit from your brilliant work!',
 NULL, 'kudos',
 'sarah.maktoum@sea.ae', 'Sarah Al Maktoum', 'Early Childhood',
 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&h=100&fit=crop&crop=face',
 DATE_SUB(NOW(), INTERVAL 10 DAY)),

('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'Recognising Fatima Al Qasimi for leading another outstanding professional development cohort. The feedback from participants has been overwhelmingly positive — truly inspiring leadership!',
 NULL, 'kudos',
 'fatima.qasimi@sea.ae', 'Fatima Al Qasimi', 'Programs',
 NULL,
 DATE_SUB(NOW(), INTERVAL 18 DAY)),

-- A few reactions on the first post (for demo purposes)
-- (reactions are handled via the API, not seeded directly here)

-- Additional posts to fill the feed
('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'Happy to announce that dark mode is now fully supported across the SEA Intranet! Toggle it from your profile settings in the top right. Let us know how it looks on your screen.',
 NULL, 'post', NULL, NULL, NULL, NULL,
 DATE_SUB(NOW(), INTERVAL 20 DAY)),

('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'The Leadership Messages section on the dashboard now supports multiple leaders in a carousel. Department heads: please reach out if you would like to add your message for the community.',
 NULL, 'post', NULL, NULL, NULL, NULL,
 DATE_SUB(NOW(), INTERVAL 22 DAY)),

('svpeedikayil@sea.ac.ae', 'Sajid V Peedikayil', 'IT',
 NULL,
 'Planned maintenance this Saturday from 2:00–4:00 AM GST. The Intranet portal, ERP, and LMS integrations will be briefly unavailable. Apologies for any inconvenience.',
 NULL, 'post', NULL, NULL, NULL, NULL,
 DATE_SUB(NOW(), INTERVAL 25 DAY));
