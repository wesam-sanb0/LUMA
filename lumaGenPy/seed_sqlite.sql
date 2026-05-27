PRAGMA foreign_keys = OFF;

DROP TABLE IF EXISTS external_resources;
DROP TABLE IF EXISTS world_connection;
DROP TABLE IF EXISTS manages;
DROP TABLE IF EXISTS saves;
DROP TABLE IF EXISTS likes;
DROP TABLE IF EXISTS notes;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS topics;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Admins;

PRAGMA foreign_keys = ON;

CREATE TABLE Admins (
    admin_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username VARCHAR(100) UNIQUE NOT NULL,
    admin_password TEXT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Students (
    student_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username VARCHAR(100) UNIQUE NOT NULL,
    student_password TEXT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE topics (
    topic_id INTEGER PRIMARY KEY AUTOINCREMENT,
    title VARCHAR(255) NOT NULL,
    summary TEXT,
    purpose TEXT,
    text TEXT
);

CREATE TABLE comments (
    comment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    comment_content TEXT NOT NULL,
    std_id INT REFERENCES Students(student_id) ON DELETE CASCADE,
    creation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    topic_id INT REFERENCES topics(topic_id) ON DELETE CASCADE
);

CREATE TABLE notes (
    note_id INTEGER PRIMARY KEY AUTOINCREMENT,
    note_content TEXT,
    topic_title TEXT,
    creation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    std_id INT REFERENCES Students(student_id) ON DELETE CASCADE
);

CREATE TABLE likes (
    std_id INT REFERENCES Students(student_id) ON DELETE CASCADE,
    topic_id INT REFERENCES topics(topic_id) ON DELETE CASCADE,
    PRIMARY KEY (std_id, topic_id)
);

CREATE TABLE saves (
    std_id INT REFERENCES Students(student_id) ON DELETE CASCADE,
    topic_id INT REFERENCES topics(topic_id) ON DELETE CASCADE,
    PRIMARY KEY (std_id, topic_id)
);

CREATE TABLE manages (
    admin_id INT REFERENCES Admins(admin_id) ON DELETE CASCADE,
    topic_id INT REFERENCES topics(topic_id) ON DELETE CASCADE,
    PRIMARY KEY (admin_id, topic_id)
);

CREATE TABLE world_connection (
    topic_id INT REFERENCES topics(topic_id) ON DELETE CASCADE,
    w_connection TEXT,
    description TEXT,
    PRIMARY KEY (topic_id, w_connection)
);

CREATE TABLE external_resources (
    topic_id INT REFERENCES topics(topic_id) ON DELETE CASCADE,
    resource TEXT,
    PRIMARY KEY (topic_id, resource)
);

ALTER TABLE external_resources
ADD COLUMN title VARCHAR(50);

ALTER TABLE topics
RENAME COLUMN text TO topic_text;

INSERT INTO Admins (admin_id, username, admin_password, first_name, last_name, email) VALUES
(15, 'haya', 'pbkdf2_sha256$1000000$STLtyg7IRcg1EPSyjzcttf$WMUnGXdPj3kplpjkYwSiLMaKOHOfLw9aCD/iY2NxmRI=', 'Haya', 'Abusaq', 'haya@luma.com'),
(16, 'imtinan', 'pbkdf2_sha256$1000000$HbD67jv2uJqj0TGubR7G45$cIj3NO91SDIqgmjY83SaDMhMfGfE1ogYkXOs56r611s=', 'Imtinan', 'Alhajri', 'imtinan@luma.com'),
(17, 'kholod', 'pbkdf2_sha256$1000000$YsvfQTc5riZ39Qab4oJVBJ$QZC/qC3QtuvRzT5vCx4Z6DC5upocdYo/onX7reaa16Y=', 'Kholod', 'Al-Attas', 'kholod@luma.com'),
(18, 'mariam', 'pbkdf2_sha256$1000000$zB6loXSgJUJSXBg5TQCRwB$+IPdTYsPuudNo13LeUSZ0YyBb11LjJXceWLXuRzwQyQ=', 'Mariam', 'Barakat', 'mariam@luma.com'),
(19, 'ruaa', 'pbkdf2_sha256$1000000$Hx506rZzurWzUsPqAcbYQV$1xFvHmKAe6rhq7DulLm7jsFZ1pVvvHgYw9dyld5m1x0=', 'Ruaa', 'Al-Ghamdi', 'ruaa@luma.com'),
(20, 'wesam', 'pbkdf2_sha256$1000000$LOZOkUM7LkulWtHJisPaGE$W/5ViZFIp0JFbbv+QAmJwM1qjU9a9g8/NXyIBLLFGW4=', 'Wesam', 'Kamal', 'wesam@luma.com'),
(21, 'zahra', 'pbkdf2_sha256$1000000$RizE3gwcealV9euUT7Vf39$/9ywHwhlbIBRgqN0n280UqonotSZz/zWkxz8AJRiXWY=', 'Zahra', 'Al Thunayan', 'zahra@luma.com');

INSERT INTO Students (student_id, username, student_password, first_name, last_name, email) VALUES
(9, 'student1', 'pbkdf2_sha256$1000000$8TwPhEDWZmRpUFiGRpBSzH$FiLpFSxITZKWP9t6i987so/f/Kp3s3g06gs2RuYvX4E=', 'Noor', 'Hassan', 'noor@email.com'),
(10, 'student2', 'pbkdf2_sha256$1000000$Cb9HgFCQxrZJtsDPRcBB7d$FWKa/AgpU8SV739v70r2/18JLYzcHSZVaCRXoUkMYsQ=', 'Ahmad', 'Saleh', 'ahmad@email.com'),
(11, 'student3', 'pbkdf2_sha256$1000000$tn9kxZDnaAB11cJ51Fhwny$sGaDMO3h4rNp8fA98vjcmPnt9l5ZZuQGGvo8zNM9Cqg=', 'Lina', 'Khalid', 'lina@email.com'),
(12, 'student4', 'pbkdf2_sha256$1000000$tnTCStgzwg9sTVoHu5OXOB$8ff7SLCoanProIyEgAF6bp1WJ3DGyFBcc2QFrbcTfvQ=', 'Omar', 'Fahad', 'omar@email.com');

INSERT INTO topics (topic_id, title, summary, purpose, topic_text) VALUES
(
    6,
    'Algorithm Analysis and Design',
    'Introduction to analyzing and designing efficient algorithms.',
    'Teach students how to evaluate algorithm efficiency and create optimal solutions.',
    'This topic introduces the foundations of algorithm design and performance analysis. Students learn how to measure running time, compare algorithm efficiency, and apply different design techniques such as divide-and-conquer, greedy algorithms, and dynamic programming. The focus is on understanding how algorithmic choices impact scalability, performance, and problem-solving quality.'
),
(
    7,
    'Computer Organization',
    'Study of computer hardware components and how they work together.',
    'Help students understand how computers execute instructions and manage data.',
    'This topic explains the internal structure of computers and how hardware and low-level operations work. Students explore number systems, CPU architecture, memory hierarchy, instruction execution, and input/output operations. The goal is to understand how hardware components cooperate to run programs efficiently and reliably.'
),
(
    8,
    'Logic and Proof Techniques',
    'Basics of mathematical logic and formal proof methods.',
    'Build strong reasoning and problem-solving foundations.',
    'This topic covers the principles of mathematical logic, reasoning, and proof construction. Students learn propositional and predicate logic, rules of inference, and methods such as direct proof, contradiction, induction, and equivalence. The emphasis is on building logical thinking skills needed for advanced computer science topics and algorithm design.'
),
(
    9,
    'Operating System',
    'Understanding operating system structure, processes, and memory management.',
    'Explain how the OS manages resources, multitasking, and system communication.',
    'This topic provides an overview of operating system concepts including process management, CPU scheduling, threads, synchronization, memory allocation, file systems, and device management. Students learn how the OS acts as an intermediary between hardware and applications, ensuring security, efficiency, and controlled resource usage.'
),
(
    10,
    'Software Engineering',
    'Introduction to software development life cycle and engineering principles.',
    'Teach structured design, requirements, testing, and project management.',
    'This topic introduces the practices and methodologies used in professional software development. Students learn about requirements gathering, system design, modeling, software architecture, testing strategies, and maintenance. The goal is to understand how to build reliable, scalable, and maintainable software systems using engineering principles and teamwork.'
);

INSERT INTO comments (comment_content, std_id, topic_id) VALUES
('This algorithm analysis section is very helpful!', 9, 6),
('I liked the part about CPU architecture.', 10, 7),
('Logic proofs are tricky but interesting.', 11, 8),
('OS memory management examples clarified a lot.', 12, 9),
('Software engineering life cycle is well explained.', 9, 10);

INSERT INTO notes (note_content, topic_title, std_id) VALUES
('Remember to review dynamic programming examples.', 'Algorithm Analysis and Design', 9),
('CPU scheduling is important for performance.', 'Computer Organization', 10),
('Induction proofs need careful attention.', 'Logic and Proof Techniques', 11),
('Check thread synchronization examples.', 'Operating System', 12),
('Focus on software testing strategies.', 'Software Engineering', 9);

INSERT INTO likes (std_id, topic_id) VALUES
(9, 6),
(10, 7),
(11, 8),
(12, 9),
(9, 10);

INSERT INTO saves (std_id, topic_id) VALUES
(9, 6),
(9, 7),
(10, 8),
(11, 9),
(12, 8);

INSERT INTO manages (admin_id, topic_id) VALUES
(15, 6),
(16, 7),
(17, 8),
(18, 9),
(21, 10);

INSERT INTO world_connection (topic_id, w_connection, description) VALUES
(6, 'Algorithm Efficiency in AI', 'Analyzing algorithms helps AI systems run faster.'),
(7, 'Embedded Systems', 'Understanding computer organization is key in microcontrollers.'),
(8, 'Formal Verification', 'Logic proofs ensure software correctness.'),
(9, 'Cloud Computing', 'OS knowledge is crucial for managing cloud resources.'),
(10, 'Agile Development', 'Software engineering practices are applied in real projects.');

INSERT INTO external_resources (topic_id, resource, title) VALUES
(6, 'https://www.geeksforgeeks.org/analysis-of-algorithms/', 'Analysis of Algorithms'),
(7, 'https://youtube.com/playlist?list=PLl-uVfglu1SNsmlcrxGPQvdEbVhiJ9e8F&si=-PausDb-A8AkBlMb', 'Main Concepts Explanation'),
(8, 'https://www.geeksforgeeks.org/maths/mathematics-introduction-to-proofs/', 'Introduction to Proofs'),
(9, 'https://joselluis7.medium.com/why-you-should-start-learning-linux-1958bdb64fde', 'Why you should start learning Linux?'),
(10, 'https://medium.com/@ankitsingh1583/the-future-of-software-engineering-jobs-by-2030-boom-bust-or-a-total-reboot-1d5808ccce63', 'The Future of Software Engineering Jobs by 2030');

-- Compatibility bridge for current Django models.
-- Keep your original SQL seed shape while adding model-expected columns/tables.
ALTER TABLE topics ADD COLUMN subtitle TEXT;
ALTER TABLE topics ADD COLUMN why_it_matters TEXT;
ALTER TABLE topics ADD COLUMN mini_story TEXT;
ALTER TABLE topics ADD COLUMN icon TEXT;
ALTER TABLE topics ADD COLUMN status VARCHAR(20);
ALTER TABLE topics ADD COLUMN last_modified DATETIME;
ALTER TABLE topics ADD COLUMN admin_id INTEGER;

UPDATE topics SET subtitle = summary;
UPDATE topics SET why_it_matters = purpose;
UPDATE topics SET mini_story = topic_text;
UPDATE topics SET icon = 'menu_book';
UPDATE topics SET status = 'Published';
UPDATE topics SET last_modified = CURRENT_TIMESTAMP;
UPDATE topics SET admin_id = 15;

ALTER TABLE external_resources ADD COLUMN resource_id INTEGER;
ALTER TABLE external_resources ADD COLUMN icon VARCHAR(50);
ALTER TABLE external_resources ADD COLUMN link_title VARCHAR(255);
ALTER TABLE external_resources ADD COLUMN url TEXT;

UPDATE external_resources SET link_title = title;
UPDATE external_resources SET url = resource;
UPDATE external_resources SET icon = 'link';

UPDATE external_resources SET resource_id = (
    SELECT COUNT(*)
    FROM external_resources AS e2
    WHERE e2.rowid <= external_resources.rowid
);

CREATE TABLE IF NOT EXISTS real_world_magic (
    magic_id INTEGER PRIMARY KEY AUTOINCREMENT,
    topic_id INTEGER,
    icon VARCHAR(50),
    card_title VARCHAR(255),
    card_description TEXT
);

INSERT INTO real_world_magic(topic_id, icon, card_title, card_description)
SELECT topic_id, 'auto_awesome', w_connection, description
FROM world_connection;

CREATE TABLE IF NOT EXISTS learning_unlocks (
    unlock_id INTEGER PRIMARY KEY AUTOINCREMENT,
    topic_id INTEGER,
    list_item TEXT
);

INSERT INTO learning_unlocks(topic_id, list_item)
SELECT topic_id, 'Key concepts and practical understanding'
FROM topics;