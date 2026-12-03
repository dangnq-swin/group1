<?php
require_once 'functions.inc';

// Must match the eoi table in database.sql.
const EOI_TABLE_SQL = <<<'SQL'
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
    INDEX idx_eoi_name (last_name, first_name),
    CONSTRAINT fk_eoi_job FOREIGN KEY (job_ref) REFERENCES jobs (job_ref)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL;

const EOI_GENDERS = [
    'female'            => 'Female',
    'male'              => 'Male',
    'non-binary'        => 'Non-binary',
    'prefer-not-to-say' => 'Prefer not to say',
];

// Allowed first digits of the postcode for each state.
const EOI_STATES = [
    'VIC' => '38',
    'NSW' => '12',
    'QLD' => '49',
    'NT'  => '0',
    'WA'  => '6',
    'SA'  => '5',
    'TAS' => '7',
    'ACT' => '0',
];

// Form checkbox value => eoi column.
const EOI_SKILLS = [
    'HTML5'         => 'skill_html5',
    'CSS3'          => 'skill_css3',
    'JavaScript'    => 'skill_javascript',
    'Figma'         => 'skill_figma',
    'Accessibility' => 'skill_accessibility',
];

const EOI_STATUSES = ['New', 'Current', 'Final'];

function ensure_eoi_table(mysqli $conn): void
{
    mysqli_query($conn, EOI_TABLE_SQL);
}
