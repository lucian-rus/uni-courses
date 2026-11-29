-- folosim SERIAL pentru o generare mai usoara a id-urilor unice (feature specific postgreSQL)
-- https://www.geeksforgeeks.org/postgresql/postgresql-serial/
-- practic, ne permite sa nu adaugam noi id-urile unice si ne garanteaza si ca nu vor fi niciodata nule

-- schema sezoane
CREATE TABLE seasons (
    season_id SERIAL PRIMARY KEY,
    year INT NOT NULL, 
    name VARCHAR(100) NOT NULL
);

-- schema circuite
CREATE TABLE circuits (
    circuit_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    -- un circuit are de obicei <10km, deci ne ajung doua si doua cifre
    -- numeric are prima cifra (4) ca numarul total de difre si a doua cifra (2) ca numarul de cifre dupa virgula
    -- NUMERIC(4, 2) inseamna un numar de forma AB.xy
    -- NUMERIC(6, 2) inseamna un numar de forma ABCD.xy
    -- NUMERIC(6, 3) inseamna un numar de forma ABC.xyz
    length_km NUMERIC(4, 2) NOT NULL
);

-- schema echipe
CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    principal_name VARCHAR(100) NOT NULL,
    -- avem cost-cap incepand cu 2021, max ~215mil euro
    -- inainte de asta, puteam merge pana la ordinul miliardelor, asa ca folosim patru si doua cifre
    budget_eur NUMERIC(6, 2) NOT NULL
);

-- schema piloti
CREATE TABLE drivers (
    driver_id SERIAL PRIMARY KEY,
    -- team id poate fi null pentru ca avem piloti care nu au echipa
    team_id INT REFERENCES teams(team_id),
    name VARCHAR(3) NOT NULL,
    country VARCHAR(100) NOT NULL,
    car_number INT NOT NULL
);

-- schema masini
CREATE TABLE cars (
    car_id SERIAL PRIMARY KEY,
    team_id INT NOT NULL REFERENCES teams(team_id),
    season_id INT NOT NULL REFERENCES seasons(season_id),
    car_name VARCHAR(100) NOT NULL,
    engine_supplier VARCHAR(100) NOT NULL
);

-- schema sposori
CREATE TABLE sponsors (
    sponsor_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    industry VARCHAR(100) NOT NULL
);

-- schema sponsori-echipe sponsorizate 
CREATE TABLE team_sponsors (
    team_id INT NOT NULL REFERENCES teams(team_id),
    sponsor_id INT NOT NULL REFERENCES sponsors(sponsor_id),
    season_id INT NOT NULL REFERENCES seasons(season_id),
    -- la fel, max miliarde euro
    -- poate fi null pentru ca unii sponsori nu spun cati bani aduc echipei
    deal_value_eur NUMERIC(6, 2),
    PRIMARY KEY (team_id, sponsor_id, season_id)
);

-- o cursa poate fi SCHEDULED, FINISHED, CANCELED 
-- creem un tip de date de tip enum
CREATE TYPE race_status AS ENUM ('SCHEDULED', 'FINISHED', 'CANCELED');

-- schema curse
CREATE TABLE races (
    race_id SERIAL PRIMARY KEY,
    season_id INT NOT NULL REFERENCES seasons(season_id),
    circuit_id INT NOT NULL REFERENCES circuits(circuit_id),
    race_name VARCHAR(100) NOT NULL,
    race_date DATE NOT NULL,
    -- by default, setam statusul ca fiind SCHEDULED
    -- daca nu avem input cand populam datele, o sa asumam ca acea cursa e programata
    status race_status DEFAULT 'SCHEDULED'
);

-- un pilot poate sa termine cursa, sa nu o inceapa (DID NOT START), sa nu o terminte (DID NOT FINISH) sau sa fie descalificat (DISQUALIFIED)
-- clasificarea se face prin terminologia enumerata in tipul de date nou definit mai jos
CREATE TYPE race_result_status AS ENUM ('FINISHED', 'DNS', 'DNF', 'DSQ');

-- schema rezultat curse
CREATE TABLE race_results (
    result_id SERIAL PRIMARY KEY,
    race_id INT NOT NULL REFERENCES races(race_id),
    driver_id INT NOT NULL REFERENCES drivers(driver_id),
    grid_position INT NOT NULL,
    finish_position INT,
    points_awarded INT DEFAULT 0,
    status race_result_status DEFAULT 'FINISHED',
    -- creem un compozit unic 
    UNIQUE (race_id, driver_id)
);

-- in momentul de fata sunt 5 tipuri de cauciuc, notate de la c1 la c5
-- c1 e cel mai rezistent, c5 e cel mai rapid
CREATE TYPE tire_compound_class AS ENUM ('C1', 'C2', 'C3', 'C4', 'C5');

-- schema opriri
CREATE TABLE pit_stops (
    pit_stop_id SERIAL PRIMARY KEY,
    race_id INT NOT NULL REFERENCES races(race_id),
    driver_id INT NOT NULL REFERENCES drivers(driver_id),
    lap_number INT NOT NULL,
    -- avem situatii de pitstops foarte lungi, dar ne ajung 99 de secunde
    duration_sec NUMERIC(5, 3) NOT NULL,
    tire_compound tire_compound_class NOT NULL
);