-- THE CHALLENGE: A reindeer pulls twice its own weight. Show each name, that load in kg, and how many whole presents of 3 kg make up the load. (name, load, presents)

SELECT
    name,
    (kg * 2) AS load,
    FLOOR((kg * 2) / 3) AS presents
FROM
    reindeer;


-- THE CHALLNEGE: A reindeer pulls twice its own weight, and 1000 kg of presents are waiting. Show each name, its load, how many trips it needs for the 1000 kg... 
-- ...(a trip that was started counts), and the kilometres of those trips at 12 km each: but only the reindeer that need more than 4 trips. (name, load, trips, km)

SELECT 
    name,
    kg * 2 AS load,
    ceil(1000 / load)::INT AS trips,
    trips * 12 AS km
FROM 
    reindeer
WHERE 
    trips > 4;