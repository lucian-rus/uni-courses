-- un view este un "tabel virtual"
-- functioneaza ca un tabel, dar este compus din date din alte tabele deja existente

-- facem un view pentru clasamentul soferilor
-- pentru compunerea lui avem nevoie de date despre rezultatele soferilor la curse si date generale despre sofer
CREATE OR REPLACE VIEW v_driver_standings AS
SELECT
    drv.car_number,
    drv.name AS driver,
    drv.country,
    COALESCE(team.name, '-') AS team_name,
    COUNT(result.result_id) AS races_entered,
    COALESCE(SUM(result.points_awarded), 0) AS total_points,
    MIN(result.finish_position) AS best_finish
FROM drivers drv
LEFT JOIN teams team ON drv.team_id = team.team_id
LEFT JOIN race_results result ON drv.driver_id = result.driver_id
GROUP BY drv.driver_id, drv.car_number, drv.name, drv.country, team.name
ORDER BY total_points DESC, best_finish ASC NULLS LAST;

-- facem un view pentru clasamentul echipelor
-- pentru compunerea lui, putem refolosi majoritatea query-ului pentru clasamentul soferilor dar, daca avem acelasi
-- team id, atunci cumulam punctele
CREATE OR REPLACE VIEW v_team_standings AS
SELECT
    team.name AS team_name,
    team.principal_name,
    COUNT(DISTINCT drv.driver_id) AS active_drivers,
    COUNT(DISTINCT result.race_id) AS races_entered,
    COALESCE(SUM(result.points_awarded), 0) AS total_points,
    MIN(result.finish_position) AS best_finish
FROM teams team
LEFT JOIN drivers drv ON team.team_id = drv.team_id
LEFT JOIN race_results result ON drv.driver_id = result.driver_id
GROUP BY team.team_id, team.name, team.principal_name
ORDER BY total_points DESC, best_finish ASC NULLS LAST, team.name ASC;
