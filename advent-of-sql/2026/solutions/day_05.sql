-- THE CHALLENGE: Every child's name, and how many wishes they have. (The names of your columns are not checked, but give them some with a colon.)

SELECT
    name,
    len(wishes) AS num_wishes
FROM
    children
GROUP BY
    name, wishes;