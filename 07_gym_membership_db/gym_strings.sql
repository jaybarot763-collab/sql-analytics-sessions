-- Session 16: String Functions (CONCAT, LOWER, UPPER, SUBSTR, LEFT, RIGHT, REPLACE, TRIM)
-- Database: gym_membership_db

USE gym_membership_db;

-- Task 1: Create member_contacts and insert 12 messy rows (mixed case, extra spaces, _ vs -)
DROP TABLE IF EXISTS member_contacts;
CREATE TABLE member_contacts (
    member_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    member_code VARCHAR(40) NOT NULL
);

INSERT INTO member_contacts (member_id, full_name, member_code) VALUES
    (1,  '  rEKHA patel  ',    ' gym-ahd-0007'),
    (2,  ' aARAV shah ',       'GYM_srt_0012 '),
    (3,  'BHAVNA desai   ',    '  gym_vad_0019 '),
    (4,  '   cHIRAG MEHTA',    'gym-raj-0024'),
    (5,  '  dIVYA joshi  ',    ' GYM-ahd_0031  '),
    (6,  ' eSHAN trivedi',     'gym_srt-0045 '),
    (7,  'FORUM nair   ',      '  GYM_VAD_0052'),
    (8,  ' gAURAV parmar ',    ' gym-raj_0063 '),
    (9,  '  hETAL verma  ',    'GYM-ahd-0074  '),
    (10, ' iSHAAN solanki  ',  '  gym_srt_0081'),
    (11, 'jINAL kulkarni ',    ' GYM_vad-0096 '),
    (12, '  kARAN bhatt   ',   'gym-raj-0105  ');

-- Task 2: Clean names (first letter uppercase, rest lowercase, no leading/trailing spaces)
SELECT
    member_id,
    CONCAT(
        UPPER(LEFT(TRIM(full_name), 1)),
        LOWER(SUBSTR(TRIM(full_name), 2))
    ) AS clean_name
FROM member_contacts
ORDER BY member_id;

-- Task 3: Standardize member_code to GYM-XXX-0000 and extract branch_code + serial_no
SELECT
    member_id,
    REPLACE(UPPER(TRIM(member_code)), '_', '-') AS clean_code,
    SUBSTR(REPLACE(UPPER(TRIM(member_code)), '_', '-'), 5, 3) AS branch_code,
    RIGHT(REPLACE(UPPER(TRIM(member_code)), '_', '-'), 4) AS serial_no
FROM member_contacts
ORDER BY member_id;

-- Task 4: Combined clean_name, clean_code, and label ('Clean name (BRANCH)')
SELECT
    member_id,
    CONCAT(
        UPPER(LEFT(TRIM(full_name), 1)),
        LOWER(SUBSTR(TRIM(full_name), 2))
    ) AS clean_name,
    REPLACE(UPPER(TRIM(member_code)), '_', '-') AS clean_code,
    CONCAT(
        UPPER(LEFT(TRIM(full_name), 1)),
        LOWER(SUBSTR(TRIM(full_name), 2)),
        ' (',
        SUBSTR(REPLACE(UPPER(TRIM(member_code)), '_', '-'), 5, 3),
        ')'
    ) AS label
FROM member_contacts
ORDER BY member_id;
