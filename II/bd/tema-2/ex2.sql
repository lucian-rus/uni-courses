INSERT INTO seasons (year, name) VALUES
(2021, '2021 Formula 1 World Championship'),
(2022, '2022 Formula 1 World Championship'),
(2023, '2023 Formula 1 World Championship'),
(2024, '2024 Formula 1 World Championship'),
(2025, '2025 Formula 1 World Championship'),
(2026, '2026 Formula 1 World Championship');

INSERT INTO circuits (name, city, length_km) VALUES
('Albert Park Circuit', 'Melbourne', 5.28),
('Shanghai International Circuit', 'Shanghai', 5.45),
('Suzuka Circuit', 'Suzuka', 5.81),
('Circuit de Monaco', 'Monaco', 3.34),
('Silverstone Circuit', 'Silverstone', 5.89),
('Autodromo Nazionale Monza', 'Monza', 5.79),
('Yas Marina Circuit', 'Abu Dhabi', 5.28);

INSERT INTO teams (name, principal_name, budget_eur) VALUES
('Mercedes', 'Toto Wolff', 215.00),
('Ferrari', 'Frederic Vasseur', 215.00),
('McLaren', 'Andrea Stella', 215.00),
('Red Bull Racing', 'Laurent Mekies', 215.00),
('Aston Martin', 'Adrian Newey', 215.00),
('Williams', 'James Vowles', 180.00);

INSERT INTO cars (team_id, season_id, car_name, engine_supplier) VALUES
(1, 6, 'W17', 'Mercedes'),
(2, 6, 'SF-26', 'Ferrari'),
(3, 6, 'MCL40', 'Mercedes'),
(4, 6, 'RB22', 'Red Bull Ford'),
(5, 6, 'AMR26', 'Honda'),
(6, 6, 'FW48', 'Mercedes');

INSERT INTO drivers (team_id, name, country, car_number) VALUES
(1, 'ANT', 'Italy', 12),
(2, 'LEC', 'Monaco', 16),
(3, 'PIA', 'Australia', 81),
(3, 'NOR', 'UK', 1),
(4, 'VER', 'Netherlands', 3),
(5, 'ALO', 'Spain', 14),
-- nu are echipa in lista
(NULL, 'LAW', 'New Zealand', 30),
-- rezerva
(NULL, 'TSU', 'Japan', 22);

INSERT INTO sponsors (name, industry) VALUES
('Petronas', 'Energy'),
('HP', 'Technology'),
('Mastercard', 'Finance'),
('Oracle', 'Cloud Computing'),
('Aramco', 'Energy'),
('Atlassian', 'Software');

-- valorile sunt in milioane de euro
INSERT INTO team_sponsors (team_id, sponsor_id, season_id, deal_value_eur) VALUES
(1, 1, 6, 70.00),
(2, 2, 6, 90.00),
(3, 3, 6, 55.00),
(4, 4, 6, 100.00),
(5, 5, 6, 65.00),
(6, 6, 6, NULL);

INSERT INTO races (season_id, circuit_id, race_name, race_date, status) VALUES
(6, 1, 'Australian Grand Prix', '2026-03-08', 'FINISHED'),
(6, 2, 'Chinese Grand Prix', '2026-03-15', 'FINISHED'),
(6, 3, 'Japanese Grand Prix', '2026-03-29', 'FINISHED'),
(6, 4, 'Monaco Grand Prix', '2026-06-07', 'FINISHED'),
(6, 5, 'British Grand Prix', '2026-07-05', 'FINISHED'),
-- testam default value (trebuie sa fie SCHEDULED)
(6, 1, 'Melbourne Sprint Exhibition', '2026-12-10', DEFAULT);

INSERT INTO race_results (race_id, driver_id, grid_position, finish_position, points_awarded, status) VALUES
(1, 1, 1, 1, 25, 'FINISHED'),
(1, 2, 2, 2, 18, 'FINISHED'),
(1, 3, 4, 3, 15, 'FINISHED'),
(1, 4, 7, 4, 12, 'FINISHED'),
(1, 5, 6, 5, 10, 'FINISHED'),
(1, 7, 10, NULL, 0, 'DNF'),
(2, 2, 1, 1, 25, 'FINISHED'),
(2, 1, 2, 2, 18, 'FINISHED');

INSERT INTO pit_stops (race_id, driver_id, lap_number, duration_sec, tire_compound) VALUES
(1, 1, 18, 2.340, 'C3'),
(1, 2, 19, 2.410, 'C3'),
(1, 3, 21, 2.520, 'C4'),
(1, 4, 22, 11.480, 'C2'),
(2, 2, 16, 2.290, 'C3'),
(2, 1, 17, 2.380, 'C3');