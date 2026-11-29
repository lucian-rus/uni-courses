-- afisam pilotii care au acumulat peste 15 puncte in total si numarul total de piloti care indeplinesc conditia data
SELECT
    drv.name AS driver,
    COALESCE(team.name, '-') AS team_name,
    SUM(result.points_awarded) AS total_points,
    COUNT(*) OVER() AS qualifying_drivers_count
FROM race_results result
INNER JOIN drivers drv ON result.driver_id = drv.driver_id
LEFT JOIN teams team ON drv.team_id = team.team_id
GROUP BY drv.driver_id, drv.name, team.name
-- daca avem suma mai mare de 15 puncte, afisam
HAVING SUM(result.points_awarded) >= 15
ORDER BY total_points DESC;

-- afisam pitstop-urile care sunt mai rapide decat media generala a tutoror pitstop-urilor
SELECT
    race.race_name,
    drv.name AS driver,
    ps.lap_number,
    ps.duration_sec,
    ps.tire_compound
FROM pit_stops ps
INNER JOIN races race ON ps.race_id = race.race_id
INNER JOIN drivers drv ON ps.driver_id = drv.driver_id
-- facem subquerry in care calculam media
WHERE ps.duration_sec < (
    SELECT AVG(duration_sec)
    FROM pit_stops
)
ORDER BY ps.duration_sec ASC;

-- afisam echipele a caror sume sponsorizate depasesc media tuturor sponsorizalor din campionat
SELECT
    team.name AS team_name,
    team.principal_name,
    COUNT(ts.sponsor_id) AS sponsors_count,
    SUM(ts.deal_value_eur) AS total_sponsorship_mil_eur
FROM teams team
INNER JOIN team_sponsors ts ON team.team_id = ts.team_id
GROUP BY team.team_id, team.name, team.principal_name
HAVING SUM(ts.deal_value_eur) > (
    SELECT AVG(deal_value_eur)
    FROM team_sponsors
    WHERE deal_value_eur IS NOT NULL
)
-- ordonam descrescator
ORDER BY total_sponsorship_mil_eur DESC;