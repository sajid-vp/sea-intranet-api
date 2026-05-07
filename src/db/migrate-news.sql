-- News table + seed data
-- Run: Get-Content "...\migrate-news.sql" | & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root --password="root"

USE `sea_intranet`;

CREATE TABLE IF NOT EXISTS `news` (
  `id`               INT AUTO_INCREMENT PRIMARY KEY,
  `title`            VARCHAR(255)  NOT NULL,
  `excerpt`          VARCHAR(500),
  `content`          TEXT          NOT NULL,
  `cover_image_url`  VARCHAR(500),
  `author_name`      VARCHAR(255)  NOT NULL DEFAULT 'SEA Editorial Team',
  `author_avatar_url` VARCHAR(500),
  `category`         VARCHAR(100)  NOT NULL DEFAULT 'General',
  `published_at`     DATE          NOT NULL,
  `is_pinned`        BOOLEAN       NOT NULL DEFAULT FALSE,
  `status`           ENUM('draft','published') NOT NULL DEFAULT 'published',
  `created_at`       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at`       TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO `news` (title, excerpt, content, cover_image_url, author_name, category, published_at, is_pinned, status) VALUES
(
  '90 Students Begin Early Childhood Education Certification Program',
  'A new cohort of 90 educators has enrolled in SEA''s flagship Early Childhood Education certification, marking a record intake for the program.',
  'Sharjah Education Academy welcomed its largest ever cohort of 90 students into the Early Childhood Education Certification Program this month. The program, now in its fifth year, equips educators with the skills and knowledge needed to support children aged 0–8 in nursery and primary settings across the UAE.\n\nParticipants come from a wide range of professional backgrounds, including active nursery practitioners, primary school teachers, and career changers seeking to enter the early childhood sector. The intensive curriculum covers child development theory, play-based learning methodologies, curriculum design, and assessment strategies aligned with the UAE Early Learning Standards.\n\n"This record enrolment reflects the growing recognition of early childhood education as a critical foundation for lifelong learning," said the Program Director. "We are proud to be at the forefront of building this professional capacity across the Emirate."\n\nGraduates of the program are eligible for licensing as certified early childhood educators and are in high demand across licensed nurseries and international schools in Sharjah and the wider UAE.',
  'https://images.unsplash.com/photo-1509062522246-3755977927d7?w=800&h=450&fit=crop',
  'SEA Editorial Team', 'Programs', '2025-08-05', TRUE, 'published'
),
(
  'Sharjah''s Nurseries: Expanding Early Childhood Education Across the Emirate',
  'SEA''s nurseries division has opened three new licensed facilities in 2025, bringing quality early childhood education to more families across Sharjah.',
  'The Nurseries Division of Sharjah Education Academy has continued its ambitious expansion plan in 2025, opening three new licensed nursery facilities across different districts of the emirate. This brings the total number of SEA-affiliated nurseries to eighteen, serving more than 2,400 children aged six weeks to four years.\n\nEach new facility has been designed to align with the latest international standards for early childhood learning environments, featuring dedicated sensory rooms, outdoor discovery areas, and digital learning centres. All staff hold or are working towards the SEA Early Childhood Education Certification.\n\nParents interested in enrolling their children can visit the SEA Nurseries portal or contact the Nurseries Division directly for information on availability and registration.',
  'https://images.unsplash.com/photo-1587654780291-39c9404d746b?w=800&h=450&fit=crop',
  'Nurseries Division', 'Nurseries', '2025-07-21', FALSE, 'published'
),
(
  'SEA Launches Leadership Lab Initiative for School Principals',
  'The new Leadership Lab programme offers intensive professional development for school leaders, combining mentorship, research, and practical leadership challenges.',
  'Sharjah Education Academy has launched the Leadership Lab, a groundbreaking professional development initiative designed specifically for current and aspiring school principals across the UAE. The programme draws on the latest research in educational leadership and combines intensive workshops, peer mentoring, and real-world leadership challenges.\n\nThe inaugural cohort of 24 participants was selected through a competitive application process, with candidates assessed on their leadership potential, academic background, and commitment to ongoing professional growth.\n\n"We designed the Leadership Lab to address a clear gap in the professional development landscape," explained the Head of Leadership Programmes. "School principals are one of the most significant influences on student outcomes, yet targeted, high-quality leadership development remains scarce."',
  'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800&h=450&fit=crop',
  'Leadership Team', 'Initiatives', '2025-06-26', FALSE, 'published'
),
(
  'SEA Joins World Education Research Association as Institutional Member',
  'SEA has been accepted as an institutional member of WERA, opening new doors for collaborative research and international knowledge exchange.',
  'Sharjah Education Academy has been formally accepted as an Institutional Member of the World Education Research Association (WERA), one of the most prestigious international bodies for education research.\n\nAs an institutional member, SEA will have access to WERA''s global network of researchers, collaborative research initiatives, and its annual flagship congress, which brings together thousands of education researchers from more than 90 countries.\n\nSEA''s Vice Chancellor for Research commented: "WERA membership positions us as a credible partner in global education research. It opens doors for collaborative studies, joint publications, and access to cutting-edge methodologies that will strengthen our research agenda."',
  'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?w=800&h=450&fit=crop',
  'Research Division', 'Partnerships', '2025-06-11', FALSE, 'published'
),
(
  'Salem Al Qasimi Attends SEA''s 3rd Annual Graduation Ceremony',
  'The 3rd graduation ceremony celebrated 340 graduates across SEA''s certification and degree programmes.',
  'Sharjah Education Academy held its Third Annual Graduation Ceremony at the Sharjah Expo Centre, celebrating 340 graduates across its portfolio of certification, diploma, and degree programmes. The ceremony was presided over by His Excellency Salem Al Qasimi, Chairman of the Sharjah Department of Education and Knowledge.\n\nHis Excellency delivered a keynote address emphasising the critical role of professionally qualified educators in realising the vision of Sharjah as a knowledge hub. "Every graduate in this room represents an investment in the future of our children and our community," he said.',
  'https://images.unsplash.com/photo-1627556592933-b0a7ca21bdb0?w=800&h=450&fit=crop',
  'SEA Editorial Team', 'Events', '2025-05-25', FALSE, 'published'
),
(
  '4th Sharjah International Education Summit Publishes Key Recommendations',
  'The Summit''s official recommendations report calls for greater investment in teacher professional development, inclusive education, and EdTech integration.',
  'The fourth edition of the Sharjah International Education Summit, hosted by Sharjah Education Academy, has published its official recommendations report. The report outlines 27 actionable recommendations across five thematic areas: teacher professional development, inclusive education, early childhood policy, educational technology, and assessment reform.\n\nMore than 400 delegates from 35 countries participated in the summit over two days. Among the headline recommendations is a call for governments across the region to establish dedicated funding streams for teacher professional development.\n\nThe full recommendations report is available for download on the SEA website.',
  'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800&h=450&fit=crop',
  'Summit Secretariat', 'Summit', '2025-02-25', FALSE, 'published'
);
