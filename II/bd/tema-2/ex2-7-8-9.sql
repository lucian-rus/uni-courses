
-- cream 2 useri noi care vor primi acces diferit fata de `student`
-- `f1_insider` va avea si parola
CREATE USER f1_outsider;
CREATE USER f1_insider WITH PASSWORD 'pass';

-- dam acces ambilor useri baza de date si la tot ce e public din baza de date
GRANT CONNECT ON DATABASE formula1 TO f1_outsider, f1_insider;
GRANT USAGE ON SCHEMA public TO f1_outsider, f1_insider;

-- dam drepturi full lui `f1_insider`
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO f1_insider;
-- daca nu dam acces la secvente, din cauza ca folosim `SERIAL` in majoritatea tabelelor
-- f1_insider nu ar fi avut acces la acestea 
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO f1_insider;

-- dam drepturi limitate lui `f1_outsider`
-- va avea acces doar la:
--      view-uri
--      piloti
--      echipe
--      rezultate curse
GRANT SELECT ON v_driver_standings, v_team_standings, drivers, teams, race_results TO f1_outsider;

-- restrictionam explicit accesul la restul tabelelor
REVOKE INSERT, UPDATE, DELETE ON drivers, teams, race_results FROM f1_outsider;
REVOKE ALL ON seasons, circuits, cars, sponsors, team_sponsors, races, pit_stops FROM f1_outsider;

-- pentru testare, putem sa setam diverse roluri in functie de user-ii creati anteriori
-- setam rolul de outsider
-- https://www.postgresql.org/docs/current/sql-set-role.html
SET ROLE f1_outsider;
SELECT * FROM v_driver_standings;
SELECT * FROM drivers;

-- arunca eroare de permisiune
SELECT * FROM team_sponsors;
DELETE FROM drivers WHERE driver_id = 1;

-- setam rolul de insider
RESET ROLE;
SET ROLE f1_insider;

-- selectam un tabel la care outsider-ul nu are acces
SELECT * FROM team_sponsors;
RESET ROLE;