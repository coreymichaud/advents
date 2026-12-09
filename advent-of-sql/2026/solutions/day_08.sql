-- THE CHALLENGE: The average speed and the average weight of the reindeer, with one avg().

SELECT
    avg(COLUMNS('speed|kg')) AS 'avg_\0'
FROM
    reindeer;


-- THE CHALLENGE: For every colour of nose: the lowest speed and weight and the highest speed and weight, with one min() and one max(). (nose, lowest speed, lowest kg, highest speed, highest kg)

SELECT
    nose,
    min(COLUMNS('speed|kg')) AS 'lowest_\0',
    max(COLUMNS('speed|kg')) AS 'highest_\0'
FROM
    reindeer
GROUP BY
    ALL;