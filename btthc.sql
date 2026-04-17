-- Cau1;
CREATE DATABASE CourseManager;
USE CourseManager;

CREATE TABLE sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    session_title VARCHAR(150) NOT NULL,
    session_description VARCHAR(255),
    session_status INT NOT NULL
);

CREATE TABLE lessons (
    lesson_id INT AUTO_INCREMENT PRIMARY KEY,
    lesson_title VARCHAR(150) NOT NULL,
    lesson_content TEXT NOT NULL,
    lesson_status INT NOT NULL,
    session_id INT NOT NULL,
    FOREIGN KEY (session_id) REFERENCES sessions(session_id)
);

ALTER TABLE lessons
ADD duration INT;

-- cau2:
INSERT INTO sessions (session_title, session_description, session_status) VALUES
('SQL Co ban', 'Hoc SQL co ban', 1),
('SQL nang cao', 'Hoc SQL nang cao', 1);

-- cau3:
SELECT lesson_id, lesson_title, lesson_content, session_id, duration
FROM lessons;

SELECT lesson_id, lesson_title
FROM lessons
WHERE session_id = 1;

SELECT lesson_title
FROM lessons;

-- cau4:
UPDATE lessons
SET lesson_title = 'SELECT nang cao'
WHERE lesson_id = 1;

UPDATE lessons
SET lesson_title = 'Bai mai'
WHERE session_id = 2;

-- cau5:
DELETE FROM lessons
WHERE lesson_id = 1;

DELETE FROM sessions
WHERE session_id = 1;