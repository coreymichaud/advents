-- THE CHALLENGE: For every kind of present: how many there are, and how many of them weigh more than 2 kg. (kind, presents, heavy)

SELECT
    kind,
    COUNT(kind) AS presents,
    SUM(CASE WHEN kg > 2 THEN 1 ELSE 0 END) AS heavy
FROM
    presents
GROUP BY
    kind;