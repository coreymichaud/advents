-- THE CHALLENGE: The nose and the name of every reindeer, sorted by nose and then by name.

SELECT
    nose,
    name
FROM
    reindeer
ORDER BY
    nose, name;


-- THE CHALLENGE: How many presents of each kind are wrapped, and how many are not? Sorted by all three columns.

SELECT
    kind,
    SUM(CASE WHEN wrapped = 'true' THEN 1 ELSE 0 END) AS wrapped_count,
    SUM(CASE WHEN wrapped = 'false' THEN 1 ELSE 0 END) AS not_wrapped_count
FROM
    presents
GROUP BY
    kind
ORDER BY
    ALL;