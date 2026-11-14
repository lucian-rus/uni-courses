-- baza de date pentru tracking de fisiere incarcate de useri

-- facem tabelul de useri
CREATE TABLE users (
    user_id INT NOT NULL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    account_age INT NOT NULL
);

-- facem tabelul de fisiere
CREATE TABLE files (
    file_id INT NOT NULL PRIMARY KEY,
    file_name VARCHAR(255) NOT NULL,
    file_extension VARCHAR(255) NOT NULL, 
    file_size_kb INT NOT NULL,
    user_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users (user_id)
);

-- populam tabelele
INSERT INTO users (user_id, username, account_age) VALUES (1, 'ion', 10);
INSERT INTO users (user_id, username, account_age) VALUES (2, 'ana', 31);
INSERT INTO users (user_id, username, account_age) VALUES (3, 'matei', 4);
INSERT INTO users (user_id, username, account_age) VALUES (4, 'vali', 27);
INSERT INTO users (user_id, username, account_age) VALUES (5, 'alina', 141);
INSERT INTO users (user_id, username, account_age) VALUES (6, 'ioana', 142);

-- pastram id-urile unice incepand de la 10.000. practica buna e sa avem chei unice, probabil uuid
-- https://medium.com/@nishith.explorer/best-practices-for-unique-id-generation-in-postgresql-across-multiple-nodes-c9fbb14e7211
INSERT INTO files (file_id, file_name, file_extension, file_size_kb, user_id) VALUES (10001, 'prezentare-tema1', 'pdf', 2000, 1);
INSERT INTO files (file_id, file_name, file_extension, file_size_kb, user_id) VALUES (10002, 'prezentare-tema2', 'pdf', 500, 2);
INSERT INTO files (file_id, file_name, file_extension, file_size_kb, user_id) VALUES (10003, 'buget', 'xlsx', 1000, 3);
INSERT INTO files (file_id, file_name, file_extension, file_size_kb, user_id) VALUES (10004, 'readme', 'md', 32, 4);
INSERT INTO files (file_id, file_name, file_extension, file_size_kb, user_id) VALUES (10005, 'tema1', 'tex', 32, 5);
INSERT INTO files (file_id, file_name, file_extension, file_size_kb, user_id) VALUES (10006, 'tema2', 'tex', 200, 5);
INSERT INTO files (file_id, file_name, file_extension, file_size_kb, user_id) VALUES (10007, 'orar', 'xslx', 400, 6);
