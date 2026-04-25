-- Drop old tables first (order matters due to foreign keys)
DROP TABLE IF EXISTS quiz_answers;
DROP TABLE IF EXISTS quiz;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS question_bank;
 
-- Fresh create
CREATE TABLE question_bank (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    question    TEXT NOT NULL,
    options     VARCHAR(1000) NOT NULL,
    answer      VARCHAR(255) NOT NULL,
    language    VARCHAR(100) NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_language (language)
);
 
CREATE TABLE users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
 
CREATE TABLE quiz (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT NOT NULL,
    language    VARCHAR(100) NOT NULL,
    score       INT DEFAULT 0,
    total       INT DEFAULT 0,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
 
CREATE TABLE quiz_answers (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    quiz_id      INT NOT NULL,
    question_id  INT NOT NULL,
    user_answer  VARCHAR(255) NOT NULL,
    is_correct   BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (quiz_id)     REFERENCES quiz(id),
    FOREIGN KEY (question_id) REFERENCES question_bank(id)
);
 
-- Guest user (id=1, required by frontend)
INSERT INTO users (id, name) VALUES (1, 'guest');
 
-- Sample questions
INSERT INTO question_bank (question, options, answer, language) VALUES
('What is the output of print(type([]))?',           '["<class list>","<class tuple>","<class array>","<class dict>"]',  '<class list>',               'python'),
('Which keyword defines a function in Python?',      '["func","def","function","lambda"]',                               'def',                        'python'),
('What does len([1, 2, 3]) return?',                 '["2","3","4","1"]',                                                '3',                          'python'),
('What is the result of 2 ** 3 in Python?',          '["6","8","9","16"]',                                               '8',                          'python'),
('Which method adds an item to a list?',             '["add()","push()","append()","insert()"]',                         'append()',                   'python'),
 
('Which company developed JavaScript?',              '["Microsoft","Google","Netscape","Mozilla"]',                      'Netscape',                   'javascript'),
('What is the result of typeof null?',               '["null","undefined","object","string"]',                           'object',                     'javascript'),
('Which method removes the last array element?',     '["shift()","pop()","splice()","slice()"]',                         'pop()',                      'javascript'),
('How do you declare a variable in modern JS?',      '["var x","let x","const x","All of the above"]',                  'All of the above',           'javascript'),
('What does === check in JavaScript?',               '["Value only","Type only","Value and type","Neither"]',            'Value and type',             'javascript'),
 
('Which SQL clause filters after grouping?',         '["WHERE","HAVING","FILTER","GROUP BY"]',                           'HAVING',                     'sql'),
('Which keyword retrieves unique rows?',             '["UNIQUE","DISTINCT","DIFFERENT","ONLY"]',                         'DISTINCT',                   'sql'),
('What does PRIMARY KEY enforce?',                   '["Uniqueness only","Not null only","Both uniqueness and not null","Foreign ref"]', 'Both uniqueness and not null', 'sql'),
('Which JOIN returns all rows from both tables?',    '["INNER JOIN","LEFT JOIN","RIGHT JOIN","FULL OUTER JOIN"]',        'FULL OUTER JOIN',            'sql'),
('What does NULL mean in SQL?',                      '["Zero","Empty string","Unknown or missing value","False"]',       'Unknown or missing value',   'sql');