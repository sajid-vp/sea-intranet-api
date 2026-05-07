-- SEA Intranet Seed Data
-- Run after schema.sql:  mysql -u root -p sea_intranet < src/db/seed.sql

USE sea_intranet;

-- ─────────────────────────────────────────────
-- Announcements (from Announcements.tsx hardcoded data)
-- ─────────────────────────────────────────────
INSERT INTO announcements (title, description, date, priority) VALUES
  ('Registration Open for Spring Programs',
   'Enroll now for our upcoming professional development courses starting February 2025.',
   '2025-01-08', 'high'),
  ('Campus Closure Notice - January 15',
   'SEA campus will be closed for scheduled maintenance and upgrades.',
   '2025-01-05', 'medium'),
  ('New Partnership Announcement',
   'SEA welcomes new institutional partners for the 2025 academic year.',
   '2025-01-03', 'normal');

-- ─────────────────────────────────────────────
-- Quick Links (from mockExternalLinks in mockData.ts)
-- ─────────────────────────────────────────────
INSERT INTO quick_links (title, description, icon_name, href, color, external, order_index) VALUES
  ('SharePoint',      'Document management',   'FolderOpen',  'https://yourorg.sharepoint.com',                        'from-[hsl(var(--teal))] to-[hsl(var(--turquoise))]',       TRUE,  1),
  ('Teams',           'Collaboration platform','MessageSquare','https://teams.microsoft.com',                           'from-primary to-[hsl(var(--light-blue))]',                  TRUE,  2),
  ('ERP System',      'Enterprise resource',   'Database',    'https://erp.yourorg.com',                               'from-[hsl(var(--turquoise))] to-[hsl(var(--green))]',       TRUE,  3),
  ('LMS',             'Learning management',   'BookOpen',    'https://lms.yourorg.com',                               'from-[hsl(var(--indigo))] to-[hsl(var(--lavender))]',       TRUE,  4),
  ('LinkedIn Learning','Online courses',       'Play',        'https://linkedin.com/learning',                         'from-[hsl(var(--cyan))] to-[hsl(var(--teal))]',             TRUE,  5),
  ('SIS',             'Student information',   'Users',       'https://sis.yourorg.com',                               'from-[hsl(var(--light-blue))] to-[hsl(var(--indigo))]',     TRUE,  6),
  ('E-Library',       'Digital resources',     'Library',     'https://elibrary.yourorg.com',                          'from-[hsl(var(--green))] to-[hsl(var(--teal))]',            TRUE,  7),
  ('SEA Policies',    'Policy documents',      'FileText',    'https://policies.yourorg.com',                          'from-[hsl(var(--lavender))] to-primary',                    TRUE,  8),
  ('Ethics Hotline',  'Report concerns',       'Phone',       'https://ethics.yourorg.com',                            'from-[hsl(var(--teal))] to-[hsl(var(--turquoise))]',        TRUE,  9),
  ('Adobe Sign',      'E-signatures',          'PenTool',     'https://acrobat.adobe.com',                             'from-primary to-[hsl(var(--light-blue))]',                  TRUE, 10);

-- ─────────────────────────────────────────────
-- Leadership Message (from LeadershipMessage.tsx)
-- ─────────────────────────────────────────────
INSERT INTO leadership_message (leader_name, leader_title, avatar_url, message_title, message_content) VALUES
  ('Prof. Dr. Mohammed Al Qasimi',
   'Chancellor, Sharjah Education Academy',
   'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=100&h=100&fit=crop&crop=face',
   'Welcome to the New Academic Year',
   'As we embark on another exciting academic year, I am delighted to welcome our dedicated educators and partners to the Sharjah Education Academy community. Together, we continue our mission to shape the future of education in the UAE, fostering innovation and excellence in teaching practices. This year brings new opportunities for growth, collaboration, and impact. I look forward to witnessing the remarkable achievements of our staff, students, and partners as we work together toward a brighter future for education in our region. Let us embrace the challenges and opportunities ahead with enthusiasm and commitment to excellence.'),
  ('Dr. Aisha Al Mansoori',
   'Vice Chancellor for Academic Affairs',
   'https://images.unsplash.com/photo-1580489944761-15a19d654956?w=100&h=100&fit=crop&crop=face',
   'Investing in Our People',
   'Our greatest asset at SEA is our people. This academic year, we are doubling our investment in professional development, mentoring programmes, and research opportunities. I encourage every member of staff to take full advantage of the learning resources available through our LMS, attend our speaker series, and connect with colleagues across departments. When we grow individually, we grow as an institution. I am proud of the culture of excellence and care that defines our community, and I look forward to building on it together.');
