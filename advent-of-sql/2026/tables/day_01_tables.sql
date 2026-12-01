-- DuckDB setup for the day_01_2026 dataset

CREATE SCHEMA IF NOT EXISTS day_01_2026;

CREATE TABLE day_01_2026.reindeer (
    name   VARCHAR,
    joined INTEGER,
    speed  INTEGER,
    kg     INTEGER,
    nose   VARCHAR
);

INSERT INTO day_01_2026.reindeer (name, joined, speed, kg, nose) VALUES
    ('Dasher',  1823, 82, 118, 'black'),
    ('Dancer',  1823, 76, 104, 'black'),
    ('Prancer', 1823, 79, 111, 'black'),
    ('Vixen',   1823, 85,  98, 'black'),
    ('Comet',   1823, 90, 125, 'black'),
    ('Cupid',   1823, 74, 101, 'pink'),
    ('Donner',  1823, 80, 132, 'black'),
    ('Blitzen', 1823, 88, 127, 'black'),
    ('Rudolph', 1939, 84,  93, 'red');

CREATE TABLE day_01_2026.children (
    name   VARCHAR,
    age    INTEGER,
    town   VARCHAR,
    wishes VARCHAR[]
);

INSERT INTO day_01_2026.children (name, age, town, wishes) VALUES
    ('Ada',   9, 'Oslo',      ['telescope', 'chemistry set', 'rubber duck']),
    ('Bram',  7, 'Amsterdam',['sled', 'ice skates']),
    ('Chidi', 5, 'Lagos',    ['rubber duck', 'train set', 'kite']),
    ('Dora',  8, 'Lisbon',   ['storybook', 'atlas', 'rubber duck']),
    ('Emil',  6, 'Reykjavik',['kite', 'sled']),
    ('Freya',10, 'Toronto',  ['microscope', 'puzzle', 'telescope']);

CREATE TABLE day_01_2026.gifts (
    child    VARCHAR,
    gift     VARCHAR,
    kind     VARCHAR,
    kg       DECIMAL(2,1),
    wrapped  BOOLEAN,
    elf      VARCHAR
);

INSERT INTO day_01_2026.gifts (child, gift, kind, kg, wrapped, elf) VALUES
    ('Ada',   'telescope',    'science', 3.2, TRUE,  'Bushy'),
    ('Ada',   'chemistry set','science', 1.8, FALSE, 'Pepper'),
    ('Bram',  'sled',         'outdoor', 4.5, TRUE,  'Alabaster'),
    ('Bram',  'ice skates',   'outdoor', 1.9, TRUE,  'Bushy'),
    ('Chidi', 'rubber duck',  'toy',     0.1, TRUE,  'Pepper'),
    ('Chidi', 'train set',    'toy',     2.7, FALSE, 'Alabaster'),
    ('Dora',  'storybook',    'book',    0.6, TRUE,  'Pepper'),
    ('Dora',  'atlas',        'book',    2.1, TRUE,  'Bushy'),
    ('Emil',  'kite',         'outdoor', 0.4, FALSE, 'Alabaster'),
    ('Emil',  'sled',         'outdoor', 4.5, TRUE,  'Pepper'),
    ('Freya', 'microscope',   'science', 2.4, TRUE,  'Bushy'),
    ('Freya', 'puzzle',       'toy',     0.8, FALSE, 'Alabaster');

CREATE TABLE day_01_2026.town_arrivals (
    town    VARCHAR,
    arrived TIMESTAMP
);

INSERT INTO day_01_2026.town_arrivals (town, arrived) VALUES
    ('Oslo',       TIMESTAMP '2026-12-24 21:40:00'),
    ('Amsterdam', TIMESTAMP '2026-12-24 22:55:00'),
    ('Lisbon',    TIMESTAMP '2026-12-25 00:20:00'),
    ('Lagos',     TIMESTAMP '2026-12-25 01:45:00'),
    ('Reykjavik', TIMESTAMP '2026-12-25 03:30:00'),
    ('Toronto',   TIMESTAMP '2026-12-25 05:10:00');

CREATE TABLE day_01_2026.measurements (
    measured TIMESTAMP,
    cm       INTEGER
);

INSERT INTO day_01_2026.measurements (measured, cm) VALUES
    (TIMESTAMP '2026-12-24 18:00:00',  4),
    (TIMESTAMP '2026-12-24 21:00:00',  9),
    (TIMESTAMP '2026-12-25 00:00:00', 15),
    (TIMESTAMP '2026-12-25 03:00:00', 22),
    (TIMESTAMP '2026-12-25 06:00:00', 26);