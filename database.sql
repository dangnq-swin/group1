-- =====================================================================
-- Core Technology (COS10026 Group 1) - combined database
-- Import:  mysql -u root < database.sql      (or phpMyAdmin > Import)
-- Creates the database and the jobs, eoi, user and about tables,
-- with seed data. Safe to re-import: it drops and recreates the tables.
-- =====================================================================

CREATE DATABASE IF NOT EXISTS core_technology
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE core_technology;

DROP TABLE IF EXISTS eoi;
DROP TABLE IF EXISTS jobs;
DROP TABLE IF EXISTS user;
DROP TABLE IF EXISTS about;

-- ---------------------------------------------------------------------
-- jobs: one row per open position (content from the Part 1 Jobs page)
-- job_ref: 5 characters, 3 letters + 2 digits (matches apply form pattern)
-- List fields hold one item per line; split on "\n" when displaying.
-- ---------------------------------------------------------------------
CREATE TABLE jobs (
    job_ref          CHAR(5)      NOT NULL PRIMARY KEY,
    title            VARCHAR(100) NOT NULL,
    salary_min       INT UNSIGNED NOT NULL,   -- AUD per annum
    salary_max       INT UNSIGNED NOT NULL,   -- AUD per annum
    reports_to       VARCHAR(100) NOT NULL,
    description      TEXT         NOT NULL,
    responsibilities TEXT         NOT NULL,
    essential_reqs   TEXT         NOT NULL,
    preferable_reqs  TEXT         NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO jobs VALUES
('FED01', 'Front-end Developer', 80000, 95000, 'Lead Engineer',
 'We are looking for a talented Front-end Developer to create intuitive, accessible, and responsive web experiences. You will work closely with designers and engineers to build high-quality digital products that deliver seamless user experiences across devices.',
 'Build accessible, responsive interfaces for learning products.\nCollaborate on design system components and documentation.\nReview pull requests and contribute to the shared component library.',
 'Proficiency in HTML5, CSS3, and JavaScript.\nExperience building responsive, accessible, and cross-browser compatible web interfaces.\nStrong problem-solving skills and the ability to collaborate effectively within a development team.',
 'Familiarity with modern JavaScript frameworks such as React or Vue.js.\nExperience with Git, REST APIs, and agile software development practices.'),

('BED02', 'Back-end Developer', 85000, 100000, 'Lead Engineer',
 'We are seeking a skilled Back-end Developer to build and maintain reliable, secure, and scalable server-side applications. You will collaborate with front-end developers and other team members to develop efficient systems, manage databases, and deliver high-quality digital products.',
 'Develop and maintain server-side applications, APIs, and business logic.\nDesign, optimise, and manage databases to ensure data integrity and performance.\nIdentify and resolve technical issues while maintaining application security and reliability.',
 'Proficiency in at least one back-end programming language, such as Python, Java, PHP, or Node.js.\nUnderstanding of database management, RESTful APIs, and server-side development principles.\nStrong problem-solving skills and the ability to write clean, maintainable, and secure code.',
 'Experience with cloud platforms such as AWS, Microsoft Azure, or Google Cloud.\nFamiliarity with Docker, CI/CD pipelines, and version control systems such as Git.'),

('DSC03', 'Data Scientist', 90000, 110000, 'Head of Data Science',
 'We are looking for a skilled Data Scientist to analyse complex datasets, uncover meaningful insights, and develop data-driven solutions. You will work closely with cross-functional teams to build predictive models, support strategic decisions, and help the organisation turn data into measurable business value.',
 'Analyse large datasets to identify trends, patterns, and actionable insights.\nDevelop and evaluate statistical models and machine learning algorithms to solve business problems.\nCollaborate with data engineers and business stakeholders to communicate findings and support data-driven decisions.',
 'Proficiency in Python or R, with a solid understanding of statistics and data analysis techniques.\nExperience with data manipulation, visualisation, and tools such as SQL, Pandas, or Tableau.\nStrong analytical thinking, problem-solving skills, and the ability to communicate technical findings clearly.',
 'Experience developing machine learning models using frameworks such as Scikit-learn, TensorFlow, or PyTorch.\nFamiliarity with cloud-based data platforms, big data technologies, or MLOps practices.'),

('CSE04', 'Cybersecurity Engineer', 90000, 115000, 'Head of Cybersecurity',
 'We are seeking a skilled Cybersecurity Engineer to protect our systems, networks, and digital assets from security threats. You will work with IT and engineering teams to identify vulnerabilities, implement security measures, and ensure the confidentiality, integrity, and availability of company data.',
 'Monitor systems and networks to detect, investigate, and respond to potential security threats.\nImplement and maintain security controls, firewalls, and access management systems.\nConduct vulnerability assessments and collaborate with technical teams to resolve security risks.',
 'Understanding of network security, operating systems, and common cybersecurity threats.\nExperience with security monitoring tools, vulnerability assessment, and incident response procedures.\nStrong analytical and problem-solving skills, with attention to detail and a commitment to protecting sensitive information.',
 'Familiarity with security frameworks and standards such as ISO 27001 or the NIST Cybersecurity Framework.\nRelevant certifications such as CompTIA Security+, CEH, or CISSP.'),

('CLE05', 'Cloud Engineer', 90000, 115000, 'Cloud Infrastructure Manager',
 'We are looking for a skilled Cloud Engineer to design, deploy, and maintain reliable, scalable, and secure cloud infrastructure. You will collaborate with development and operations teams to optimise cloud environments, improve system performance, and support the delivery of modern digital services.',
 'Design, deploy, and manage cloud infrastructure across development, testing, and production environments.\nMonitor cloud performance, optimise resource usage, and maintain system availability and security.\nAutomate infrastructure provisioning and deployment processes to improve operational efficiency.',
 'Understanding of cloud computing concepts, networking, and infrastructure management.\nExperience with at least one major cloud platform, such as AWS, Microsoft Azure, or Google Cloud.\nProficiency in scripting or automation using tools such as Python, Bash, or PowerShell.',
 'Familiarity with Infrastructure as Code tools such as Terraform or AWS CloudFormation.\nExperience with Docker, Kubernetes, CI/CD pipelines, or cloud monitoring tools.'),

('AIE06', 'AI Engineer', 95000, 120000, 'Head of Artificial Intelligence',
 'We are seeking a talented AI Engineer to develop and deploy intelligent systems that solve real-world problems. You will collaborate with data scientists and software engineers to build AI-powered applications, integrate machine learning models, and deliver scalable solutions that improve products and business processes.',
 'Develop, test, and deploy AI models and intelligent applications for practical use cases.\nIntegrate machine learning models into existing software systems and optimise their performance.\nCollaborate with cross-functional teams to evaluate AI solutions and ensure their reliability, scalability, and efficiency.',
 'Proficiency in Python and a solid understanding of machine learning, algorithms, and data structures.\nExperience with machine learning frameworks such as TensorFlow, PyTorch, or Scikit-learn.\nStrong analytical and problem-solving skills, with the ability to develop and maintain efficient AI solutions.',
 'Familiarity with large language models (LLMs), natural language processing, or computer vision.\nExperience with cloud-based AI services, model deployment, or MLOps tools.');

-- ---------------------------------------------------------------------
-- eoi: expressions of interest submitted through apply.php
-- One column per form field; each skill checkbox is a 0/1 column.
-- process_eoi.php must also run this CREATE TABLE IF NOT EXISTS,
-- so keep the two in sync.
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS eoi (
    EOInumber          INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    job_ref            CHAR(5)      NOT NULL,
    first_name         VARCHAR(20)  NOT NULL,
    last_name          VARCHAR(20)  NOT NULL,
    dob                DATE         NOT NULL,
    gender             ENUM('female', 'male', 'non-binary', 'prefer-not-to-say') NOT NULL,
    street             VARCHAR(40)  NOT NULL,
    suburb             VARCHAR(40)  NOT NULL,
    state              ENUM('VIC', 'NSW', 'QLD', 'NT', 'WA', 'SA', 'TAS', 'ACT') NOT NULL,
    postcode           CHAR(4)      NOT NULL,
    email              VARCHAR(255) NOT NULL,
    phone              VARCHAR(12)  NOT NULL,
    skill_html5        TINYINT(1)   NOT NULL DEFAULT 0,
    skill_css3         TINYINT(1)   NOT NULL DEFAULT 0,
    skill_javascript   TINYINT(1)   NOT NULL DEFAULT 0,
    skill_figma        TINYINT(1)   NOT NULL DEFAULT 0,
    skill_accessibility TINYINT(1)  NOT NULL DEFAULT 0,
    other_skills       TEXT         NULL,
    status             ENUM('New', 'Current', 'Final') NOT NULL DEFAULT 'New',
    submitted_at       TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_eoi_job_ref (job_ref),
    INDEX idx_eoi_name (last_name, first_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- user: manager accounts for manage.php
-- Marker account: admin / admin (bcrypt hash from PHP password_hash();
-- check with password_verify()).
-- ---------------------------------------------------------------------
CREATE TABLE user (
    user_id       INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    username      VARCHAR(50)  NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role          ENUM('admin', 'manager') NOT NULL DEFAULT 'manager',
    created_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO user (username, password_hash, role) VALUES
('admin', '$2y$12$CLH.deul9iZSjcFXULvhHeLz.2CSXuA4pYttz9rv39LAbDiAjjPhK', 'admin');

-- ---------------------------------------------------------------------
-- about: group member details and contributions for about.php
-- ---------------------------------------------------------------------
CREATE TABLE about (
    member_id          TINYINT UNSIGNED NOT NULL PRIMARY KEY,  -- display order
    full_name          VARCHAR(60)  NOT NULL,
    student_id         CHAR(9)      NOT NULL UNIQUE,
    part1_contribution TEXT         NOT NULL,
    part2_contribution TEXT         NULL,
    quote              VARCHAR(255) NOT NULL,
    quote_lang         VARCHAR(5)   NOT NULL,   -- lang attribute, e.g. 'vi'
    quote_translation  VARCHAR(255) NOT NULL,
    translation_lang   VARCHAR(5)   NOT NULL,
    dream_job          VARCHAR(60)  NOT NULL,
    hometown           VARCHAR(60)  NOT NULL,
    hobbies            VARCHAR(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO about VALUES
(1, 'Phan Cong Minh', '106400525',
 'Designed and coded the about.html page.', 'Built the jobs table and the database-driven jobs page with search.',
 'Khong co viec gi kho, chi so khong co ChatGPT.', 'vi', 'Nothing is difficult, I am only afraid of not having ChatGPT.', 'en',
 'Software Engineer', 'Ha Tinh', 'Eat, sleep, drink'),
(2, 'Nguyen Quang Dang', '106409399',
 'Designed and coded the index.html page, including the background graphics using CSS and homepage effects.', 'Led the project and built the manager login and manage.php.',
 'Das ist mir Wurst.', 'de', 'That is only sausage for me.', 'en',
 'Front-end architect', 'Di An', 'Play guitar and be sad'),
(3, 'Pham Trong Quang', '104699004',
 'Designed and coded the apply.html page.', 'Built the application form and its server-side processing in process_eoi.php.',
 'Money buys everything, but you can still have money without having it all.', 'en', 'Tiền mua được mọi thứ, nhưng bạn vẫn có thể có tiền mà không có tất cả.', 'vi',
 'IoT Engineering', 'Nghe An', 'Playing sports, travelling'),
(4, 'Le Man Doanh', '106424907',
 'Designed and coded the jobs.html page.', 'Converted the site to shared PHP includes and loaded the About page from the database.',
 'Set yourself apart from the old condition.', 'en', 'Hãy tách mình ra khỏi những khuôn khổ cũ.', 'vi',
 'Game developer', 'Da Nang', 'Play piano and be sad');
