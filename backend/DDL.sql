-- Drop old tables first (order matters due to foreign keys)
-- DROP TABLE IF EXISTS quiz_answers;
-- DROP TABLE IF EXISTS quiz;
-- DROP TABLE IF EXISTS users;
-- DROP TABLE IF EXISTS question_bank;
 
-- Fresh create
CREATE TABLE IF NOT EXISTS question_bank (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    question    TEXT NOT NULL,
    options     VARCHAR(1000) NOT NULL,
    answer      VARCHAR(255) NOT NULL,
    language    VARCHAR(100) NOT NULL,
    INDEX idx_language (language)
);
 
CREATE TABLE IF NOT EXISTS quiz (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    language    VARCHAR(100) NOT NULL,
    score       INT DEFAULT 0,
    total       INT DEFAULT 0
);
 
CREATE TABLE IF NOT EXISTS quiz_answers (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    quiz_id      INT NOT NULL,
    question_id  INT NOT NULL,
    user_answer  VARCHAR(255) NOT NULL,
    is_correct   BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (quiz_id)     REFERENCES quiz(id),
    FOREIGN KEY (question_id) REFERENCES question_bank(id)
);
 
 
-- Questions
INSERT INTO question_bank (question, options, answer, language) VALUES
('What is the output of print(type([]))?',           '["<class list>","<class tuple>","<class array>","<class dict>"]',  '<class list>',               'python'),
('Which keyword defines a function in Python?',      '["func","def","function","lambda"]',                               'def',                        'python'),
('What does len([1, 2, 3]) return?',                 '["2","3","4","1"]',                                                '3',                          'python'),
('What is the result of 2 ** 3 in Python?',          '["6","8","9","16"]',                                               '8',                          'python'),
('Which method adds an item to a list?',             '["add()","push()","append()","insert()"]',                         'append()',                   'python'),
('Which mode is used to open a file for writing in Python?', '["r","w","a","x"]', 'w', 'python'),
('Which keyword is used to create a class in Python?', '["class","object","def","self"]', 'class', 'python'),
('Which function is used to display output in Python?', '["echo()","display()","print()","show()"]', 'print()', 'python'),
('Which data type is immutable in Python?', '["list","set","dictionary","tuple"]', 'tuple', 'python'),
('What is the output of: print(type(lambda x: x))?', '["<class function>","<class lambda>","<class method>","<class object>"]', '<class function>', 'python'),
('Who developed the Python programming language?', '["Wick van Rossum","Rasmus Lerdorf","Guido van Rossum","Niene Stom"]', 'Guido van Rossum', 'python'),
('How can you access a global variable from within a function in Python?', '["Use the access keyword","Use the global keyword","Use the outer keyword","Use the variable name directly"]', 'Use the global keyword', 'python'),
('How can you handle exceptions in Python?', '["Using if-else statements","Using try-except blocks","Using switch-case statements","Using for loops"]', 'Using try-except blocks', 'python'),
('Which of the following is used to create an anonymous function in Python?', '["func","lambda","anonymous","def"]', 'lambda', 'python'),
('What will be the output of: print(bool([]))?', '["True","False","None","Error"]', 'False', 'python'),


('Which company developed JavaScript?',              '["Microsoft","Google","Netscape","Mozilla"]',                      'Netscape',                   'javascript'),
('What is the result of typeof null?',               '["null","undefined","object","string"]',                           'object',                     'javascript'),
('Which method removes the last array element?',     '["shift()","pop()","splice()","slice()"]',                         'pop()',                      'javascript'),
('How do you declare a variable in modern JS?',      '["var x","let x","const x","All of the above"]',                  'All of the above',           'javascript'),
('What does === check in JavaScript?',               '["Value only","Type only","Value and type","Neither"]',            'Value and type',             'javascript'),
('Which keyword is used to declare a variable in JavaScript?', '["var","int","string","define"]', 'var', 'javascript'),
('Which symbol is used for single-line comments in JavaScript?', '["<!-- -->","//","##","/* */"]', '//', 'javascript'),
('Which function is used to print output in the browser console?', '["console.log()","print()","document.write()","log.console()"]', 'console.log()', 'javascript'),
('What will typeof null return in JavaScript?', '["null","object","undefined","string"]', 'object', 'javascript'),
('Which method converts a JSON string into a JavaScript object?', '["JSON.parse()","JSON.stringify()","JSON.convert()","JSON.object()"]', 'JSON.parse()', 'javascript'),
('Which operator checks both value and data type in JavaScript?', '["=","==","===","!="]', '===', 'javascript'),
('Which keyword is used to define a constant in JavaScript?', '["constant","const","final","static"]', 'const', 'javascript'),
('Which event occurs when a user clicks on an HTML element?', '["onhover","onmouse","onclick","onchange"]', 'onclick', 'javascript'),
('Which array method adds an element to the end of an array?', '["push()","pop()","shift()","concat()"]', 'push()', 'javascript'),
('Which company developed JavaScript?', '["Microsoft","Sun Microsystems","Netscape","Oracle"]', 'Netscape', 'javascript'),

 
('Which SQL clause filters after grouping?',         '["WHERE","HAVING","FILTER","GROUP BY"]',                           'HAVING',                     'sql'),
('Which keyword retrieves unique rows?',             '["UNIQUE","DISTINCT","DIFFERENT","ONLY"]',                         'DISTINCT',                   'sql'),
('What does PRIMARY KEY enforce?',                   '["Uniqueness only","Not null only","Both uniqueness and not null","Foreign ref"]', 'Both uniqueness and not null', 'sql'),
('Which JOIN returns all rows from both tables?',    '["INNER JOIN","LEFT JOIN","RIGHT JOIN","FULL OUTER JOIN"]',        'FULL OUTER JOIN',            'sql'),
('What does NULL mean in SQL?',                      '["Zero","Empty string","Unknown or missing value","False"]',       'Unknown or missing value',   'sql'),
('Which SQL statement is used to retrieve data from a database?', '["GET","SELECT","OPEN","FETCH"]', 'SELECT', 'sql'),
('Which clause is used to filter records in SQL?', '["ORDER BY","GROUP BY","WHERE","HAVING"]', 'WHERE', 'sql'),
('Which SQL command is used to remove all records from a table without deleting the table?', '["DROP","DELETE","REMOVE","TRUNCATE"]', 'TRUNCATE', 'sql'),
('Which function is used to count the number of rows in SQL?', '["SUM()","COUNT()","TOTAL()","ROWS()"]', 'COUNT()', 'sql'),
('Which SQL keyword is used to sort the result set?', '["GROUP BY","ORDER BY","SORT BY","ARRANGE BY"]', 'ORDER BY', 'sql'),
('Which join returns matching rows from both tables?', '["LEFT JOIN","RIGHT JOIN","INNER JOIN","FULL JOIN"]', 'INNER JOIN', 'sql'),
('Which SQL statement is used to update existing records?', '["MODIFY","CHANGE","UPDATE","EDIT"]', 'UPDATE', 'sql'),
('Which constraint ensures that a column cannot have NULL values?', '["UNIQUE","PRIMARY KEY","NOT NULL","CHECK"]', 'NOT NULL', 'sql'),
('Which operator is used to search for a pattern in SQL?', '["MATCH","SEARCH","LIKE","IN"]', 'LIKE', 'sql'),
('Which command is used to delete a table permanently from a database?', '["REMOVE TABLE","DELETE TABLE","DROP TABLE","TRUNCATE TABLE"]', 'DROP TABLE', 'sql'),


('Which of the following is not a Java feature?', '["Object-Oriented","Platform Independent","Use of pointers","Secure"]', 'Use of pointers', 'java'),
('Which method is the entry point of a Java program?', '["start()","run()","main()","init()"]', 'main()', 'java'),
('Which keyword is used to inherit a class in Java?', '["implements","extends","inherits","super"]', 'extends', 'java'),
('Which of the following is a valid data type in Java?', '["real","integer","float","number"]', 'float', 'java'),
('Which package is automatically imported in every Java program?', '["java.util","java.io","java.lang","java.net"]', 'java.lang', 'java'),
('What is the size of an int data type in Java?', '["2 bytes","4 bytes","8 bytes","1 byte"]', '4 bytes', 'java'),
('Which loop executes at least once in Java?', '["for loop","while loop","do-while loop","enhanced for loop"]', 'do-while loop', 'java'),
('Which operator is used for comparison in Java?', '["="," :=","==","equals"]', '==', 'java'),
('Which concept allows multiple methods with the same name but different parameters?', '["Inheritance","Encapsulation","Overloading","Overriding"]', 'Overloading', 'java'),
('Which exception occurs when a number is divided by zero in Java?', '["NullPointerException","ArithmeticException","IOException","ArrayIndexOutOfBoundsException"]', 'ArithmeticException', 'java'),
('Which component is responsible for compiling, debugging, and executing Java programs?', '["JRE","JDK","JIT","JVM"]', 'JDK', 'java'),
('Which of the following is NOT a Java primitive data type?', '["int","boolean","String","char"]', 'String', 'java'),
('What is the default initial capacity of a HashMap in Java?', '["8","16","32","128"]', '16', 'java'),
('Which class is the superclass of all exceptions and errors in Java?', '["Object","Exception","RuntimeException","Throwable"]', 'Throwable', 'java'),
('Which operator is used to concatenate two or more String objects?', '["&","+","|","concat()"]', '+', 'java'),


('Who developed the C programming language?', '["Dennis Ritchie","Bjarne Stroustrup","James Gosling","Guido van Rossum"]', 'Dennis Ritchie', 'c'),
('Which symbol is used to end a statement in C?', '[".",":",";","!"]', ';', 'c'),
('Which header file is required for printf() and scanf()?', '["math.h","conio.h","stdio.h","string.h"]', 'stdio.h', 'c'),
('Which data type is used to store a single character in C?', '["char","string","character","text"]', 'char', 'c'),
('Which loop is guaranteed to execute at least once?', '["for","while","do-while","nested for"]', 'do-while', 'c'),
('Which operator is used to get the address of a variable?', '["*","&","%","#"]', '&', 'c'),
('What is the default return type of main() in C?', '["void","char","float","int"]', 'int', 'c'),
('Which keyword is used to define a constant in C?', '["constant","final","const","static"]', 'const', 'c'),
('Which function is used to allocate memory dynamically in C?', '["alloc()","malloc()","create()","callocmem()"]', 'malloc()', 'c'),
('Which function is used to compare two strings in C?', '["compare()","strcmp()","strcompare()","checkstr()"]', 'strcmp()', 'c'),
('Which storage class retains the value of a variable between function calls?', '["auto","register","static","extern"]', 'static', 'c'),
('Which preprocessor directive is used to include header files?', '["#define","#include","#ifdef","#pragma"]', '#include', 'c'),
('What is the output type of sizeof operator?', '["int","float","unsigned int","size_t"]', 'size_t', 'c'),
('Which function is used to read a string from the user in C?', '["scanf()","gets()","read()","input()"]', 'gets()', 'c'),
('Which operator is used for logical AND in C?', '["&","&&","AND","||"]', '&&', 'c');