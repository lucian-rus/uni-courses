-- afisam toti pilotii si echipa lor curenta cu LEFT JOIN
-- folosim functia COALESCE ca, in caz ca nu avem echipa valida, sa punem `-` in coloana de echipe
-- https://www.geeksforgeeks.org/postgresql/postgresql-coalesce/
SELECT
    drv.name AS driver,
    COALESCE(team.name, '-') AS team_name,
    drv.car_number,
    drv.country
FROM drivers drv
LEFT JOIN teams team ON drv.team_id = team.team_id
ORDER BY team.name NULLS FIRST, drv.car_number;

-- afisam circuitele si cursele programate pe ele cu RIGHT JOIN
-- daca nu avem o cursa programata/terminata sau anulata, punem `-`
SELECT
    circuit.name AS circuit_name,
    circuit.city,
    COALESCE(race.race_name, '-') AS race_name,
    COALESCE(race.race_date::TEXT, '-') AS race_date,
    COALESCE(race.status::TEXT, '-') AS status
FROM races race
RIGHT JOIN circuits circuit ON race.circuit_id = circuit.circuit_id
ORDER BY race.race_date NULLS FIRST;

-- afisam toti pilotii si toate echipele, chiar daca nu avem legaturi intre ele cu OUTER JOIN
-- de exemplu, williams nu are piloti iar LAW si TSU nu au echipe, dar tot vor fi afisati
SELECT
    -- cu ::TEXT facem conversie din int in text pentru ca functia COALESCE sa poata functiona corect
    COALESCE(drv.car_number::TEXT, '-') AS car_number,
    COALESCE(drv.name, '-') AS driver,
    COALESCE(team.name, '-') AS team_name
FROM drivers drv
FULL OUTER JOIN teams team ON drv.team_id = team.team_id
-- ordonam prima data in functie de echipa apoi in functie de pilot
ORDER BY team.name NULLS LAST, drv.car_number NULLS LAST;

-- afisam pitstop-urile cu INNER JOIN
-- returnam doar inregistrarile care se gasesc in toate tabelele
SELECT
    race.race_name,
    drv.name AS driver,
    team.name AS team_name,
    ps.lap_number,
    ps.duration_sec,
    ps.tire_compound
FROM pit_stops ps
INNER JOIN races race ON ps.race_id = race.race_id
INNER JOIN drivers drv ON ps.driver_id = drv.driver_id
INNER JOIN teams team ON drv.team_id = team.team_id
-- ordonam in functie de data cursei si apoi de durata pitstop-ului
ORDER BY race.race_date, ps.duration_sec;