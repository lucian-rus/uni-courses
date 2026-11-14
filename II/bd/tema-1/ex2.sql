--luam numarul de fisiere adaugate (ne bazam pe numarul de id-uri teoretic unice)
SELECT COUNT(file_id) FROM files;

-- calculam vechimea medie a conturilor utilizatoril
SELECT AVG(account_age) FROM users;

-- calculam spatiul ocupat de toate fisierele 
SELECT SUM(file_size_kb) FROM files;

-- gasim fisierul cu dimensiunea maxima
SELECT MAX(file_size_kb) FROM files;

-- luam primele 4 fisiere ordonate descrescator
SELECT file_name, file_extension, file_size_kb, user_id
FROM files 
ORDER BY file_size_kb DESC 
LIMIT 4;